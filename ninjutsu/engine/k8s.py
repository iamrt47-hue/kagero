"""Kubernetes attack surface."""
import subprocess
import json
from pathlib import Path
from ..output import status

def kube_hunter(target="10.10.0.10"):
    status(f"K8s: kube-hunter against {target}", "stealth")
    cmd = ["kube-hunter", "--ip", target, "--report", "json", "-o", "/tmp/ninjutsu_k8s.json"]
    try:
        subprocess.run(cmd, capture_output=True, text=True, timeout=120)
        results = []
        if Path("/tmp/ninjutsu_k8s.json").exists():
            data = json.loads(Path("/tmp/ninjutsu_k8s.json").read_text())
            findings = data if isinstance(data, list) else data.get("findings", [])
            for f in findings:
                results.append({"target": f.get("id", "unknown"), "detail": f.get("evidence", ""), "level": "high"})
        return results
    except Exception as e:
        status(f"kube-hunter failed: {e}", "fail")
        return []

def misconfig_check(kubeconfig="~/.kube/config"):
    status("K8s: misconfiguration audit", "stealth")
    results = []
    kc = Path(kubeconfig).expanduser()
    if not kc.exists():
        results.append({"target": "kubeconfig", "detail": f"Not found at {kc}", "level": "low"})
        return results
    checks = [
        (["kubectl", "get", "pods", "-A", "-o", "jsonpath={range .items[?(@.spec.containers[0].securityContext.privileged==true)]}{.metadata.namespace}/{.metadata.name}{end}"], "privileged pods"),
        (["kubectl", "get", "secrets", "-A", "-o", "name"], "exposed secrets"),
    ]
    for cmd, label in checks:
        try:
            proc = subprocess.run(cmd, capture_output=True, text=True, timeout=30)
            if proc.stdout.strip():
                for item in proc.stdout.strip().split("\n")[:5]:
                    results.append({"target": label, "detail": item, "level": "high"})
        except Exception:
            pass
    return results

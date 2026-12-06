"""Recon engine."""
import subprocess
from ..output import status

def run_nmap_recon(target):
    status(f"Recon: scanning {target} (nmap -sV)", "stealth")
    cmd = ["nmap", "-sV", "-T4", "--top-ports", "100", target]
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
        return _parse_nmap(proc.stdout)
    except (subprocess.TimeoutExpired, FileNotFoundError) as e:
        status(f"nmap failed: {e}", "fail")
        return []

def _parse_nmap(output):
    results = []
    for line in output.splitlines():
        if "open" in line and "/" in line:
            parts = line.strip().split()
            if len(parts) >= 3:
                results.append({
                    "target": parts[0],
                    "detail": parts[3] if len(parts) > 3 else "unknown",
                    "level": "info",
                })
    return results

def dns_recon(domain):
    status(f"Recon: DNS enumeration on {domain}", "stealth")
    results = []
    for sub in ["www", "mail", "ftp", "dev", "staging", "api", "admin"]:
        try:
            proc = subprocess.run(
                ["dig", "+short", f"{sub}.{domain}"],
                capture_output=True, text=True, timeout=10
            )
            if proc.stdout.strip():
                results.append({
                    "target": f"{sub}.{domain}",
                    "detail": proc.stdout.strip().split("\n")[0],
                    "level": "info",
                })
        except Exception:
            pass
    return results

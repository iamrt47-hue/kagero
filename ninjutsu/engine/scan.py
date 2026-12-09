"""Stealth scanning engine."""
import subprocess
from ..output import status

def stealth_scan(target, ports=None):
    status(f"Stealth scan: {target} (low-rate, randomized)", "stealth")
    port_arg = ",".join(map(str, ports)) if ports else "1-1024"
    cmd = ["nmap", "-sS", "-Pn", "--max-rate", "50", "--scan-delay", "1s", "-p", port_arg, target]
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=300)
        return _parse(proc.stdout)
    except (subprocess.TimeoutExpired, FileNotFoundError) as e:
        status(f"Scan failed: {e}", "fail")
        return []

def _parse(output):
    results = []
    for line in output.splitlines():
        if "open" in line:
            parts = line.strip().split()
            if parts:
                results.append({"target": parts[0], "detail": "open", "level": "success"})
        elif "filtered" in line:
            parts = line.strip().split()
            if parts:
                results.append({"target": parts[0], "detail": "filtered", "level": "low"})
    return results

def service_enum(target, ports):
    status(f"Service enum: {target} ports {ports}", "stealth")
    port_arg = ",".join(map(str, ports))
    cmd = ["nmap", "-sV", "-sC", "-p", port_arg, target]
    try:
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
        return _parse(proc.stdout)
    except Exception as e:
        status(f"Enum failed: {e}", "fail")
        return []

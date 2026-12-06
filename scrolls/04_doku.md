# 📜 毒 (Doku) — Poison

> *"One strike. No second chance. Precision over volume."*

## Principle
Exploitation is the moment of truth. You've scouted, you've walked silently,
you've disguised yourself. Now: **one clean strike.**
- Web: SQLi, XSS, SSRF, IDOR
- K8s: privileged pod escape, secret theft, API server misconfig
- AD: Kerberoasting, pass-the-hash, lateral movement
- Docker: socket mount, /proc escape, privileged container

## Lab Exercise
1. `ninjutsu nikto http://10.10.0.10:8080` (DVWA)
2. `ninjutsu k8s_hunt 10.10.0.10`
3. Exploit one finding end-to-end (recon → exploit → proof)
4. Document the full chain

## Ninja Test
You achieve **root on the K8s node** or **admin on the web app** in under 30 minutes
from a clean start.

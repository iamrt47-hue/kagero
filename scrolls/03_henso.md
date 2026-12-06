# 📜 変装 (Henso) — Disguise

> *"The enemy sees only what you allow them to see."*

## Principle
Evasion is not about hiding — it's about looking like noise.
- Custom tool banners (not "Nmap Scripting Engine")
- Traffic shaping (mimic legitimate app traffic)
- Domain fronting / CDN abuse for C2
- Memory-only implants (no disk writes)
- K8s: use legitimate API tokens, not stolen ones

## Lab Exercise
1. Run your K8s attacks using a **legitimate** service account token
2. Compare: what does the audit log show for "normal" vs "attacker" actions?
3. Modify your nmap user-agent / source port to look like a health check
4. On ASUS, verify: can you distinguish your traffic from real monitoring?

## Ninja Test
The blue team reviews 1 hour of logs and **cannot identify** your session.

# 📜 影 (Kage) — Shadow

> *"The shinobi does not attack. The shinobi observes."*

## Principle
Before any action, know everything. IP ranges, DNS records, open ports,
tech stack, employee names, cloud footprints. The more you know before
you touch, the less noise you make.

## Tools
- `nmap -sV` — service version detection
- `dig`, `dnsrecon` — DNS enumeration
- `theHarvester` — email/asset OSINT
- Shodan / Censys — internet-facing exposure

## Lab Exercise
1. From Kali, run `ninjutsu recon 10.10.0.10`
2. Record every open port and service
3. Cross-reference with `dig` for DNS records
4. Write down: "What would an attacker learn before touching this box?"

## Ninja Test
Can you identify the target's full attack surface without triggering a single alert?

# kagero (陽炎)

**陽炎** — *Kagero* — "Heat Mirage"

A gamified offensive security CLI with rank progression, built as a personal learning framework while transitioning from federal systems administration to offensive security.

> 「月在水面、不留痕跡」
> *The moon on water leaves no trace.*

## About the Author

6+ years federal infrastructure (US Department of Veterans Affairs, remote systems administration). Currently pursuing OSCP+ and CompTIA Pentest+ certifications. Building kagero as both a learning tool and a professional portfolio.

## Features / 機能

- **Rank progression** (下忍 → 中忍 → 上忍 → 忍頭) mapped to real pentest phases
- **Bilingual output** (EN/JP) with kaomoji status indicators
- **Modular engine**: recon, stealth scan, web exploit, K8s attack surface, report generation
- **Engagement tracking** with persistent state
- **Kaomoji report generator** — pentest reports styled as ninja scrolls

## Architecture / 構成

   kagero/
├── cli.py # Main entry (click-based)
├── output.py # Rich terminal formatting (kaomoji, tables, panels)
├── ranks.py # Rank state machine
├── config.yaml # Lab targets, network, thresholds
└── engine/
├── recon.py # nmap, DNS, OSINT wrappers
├── scan.py # Stealth scanning (low-rate, randomized)
├── exploit.py # Nikto, SQLMap, Kerberoast wrappers
├── k8s.py # kube-hunter, misconfig audit, secret check
└── report.py # Engagement report generator

## Quick Start / クイックスタート

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -e .

kagero status
kagero recon 192.168.1.168
kagero stealth 192.168.1.168 --ports 22,80,443,3306,6443
kagero k8s_hunt 192.168.1.168
kagero scroll 192.168.1.168   

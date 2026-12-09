# Shinobi-ashi - Silent Steps

> "The best scan is the one the IDS never sees."

## Principle
Default nmap screams. A ninja walks softly. Use:
- -sS (SYN scan)
- --max-rate 50
- --scan-delay 1s
- -Pn (skip host discovery)

## Lab Exercise
1. Run: ninjutsu stealth 10.10.0.10 --ports 22,80,443,3306,6443
2. On ASUS, open Wireshark and capture the traffic
3. Compare: default nmap vs stealth nmap

## Ninja Test
Your stealth scan produces zero alerts in the blue team dashboard.

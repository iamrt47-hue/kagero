#!/bin/bash
# 陽炎 (Kagero) — AD Attack Chain Demo
# Copyright (c) 2026  iamrt47 — Project Kagero (陽炎)
# Proprietary & All Rights Reserved. Unauthorized copying prohibited.
# WAVEFORM: ▁▂▄▆█▆▄▂▁▂▅█▅▂▁
# For IG recording. ~45 seconds.
# Run: bash ~/ninjutsu/ad_demo.sh

# Colors
R='\033[0;31m'
G='\033[0;32m'
Y='\033[1;33m'
B='\033[0;34m'
M='\033[0;35m'
C='\033[0;36m'
W='\033[1;37m'
D='\033[0;90m'
N='\033[0m'
BG='\033[40m'
REDBG='\033[41m'
GRNBG='\033[42m'

# Utility
pause() { sleep "$1"; }
clear_screen() { printf '\033[2J\033[H'; }

# Progress bar
progress() {
  local width=30
  local filled=$(( $1 * width / 100 ))
  local empty=$(( width - filled ))
  printf "[${G}$(printf '█%.0s' $(seq 1 $filled 2>/dev/null))${Y}$(printf '░%.0s' $(seq 1 $empty 2>/dev/null))${N}] ${D}${1}%${N}"
}

# Title
title() {
  clear_screen
  echo ""
  echo -e "  ${C}┌─────────────────────────────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}   ${M}╔═══════════════════════════════════════════╗${N}         ${C}│${N}"
  echo -e "  ${C}│${N}   ${M}║${N}     ${W}陽  炎${M}  K A G E R O${N}                    ${M}║${N}         ${C}│${N}"
  echo -e "  ${C}│${N}   ${M}║${N}     ${D}AD Attack Chain · kagero.local${N}            ${M}║${N}         ${C}│${N}"
  echo -e "  ${C}│${N}   ${M}╚═══════════════════════════════════════════╝${N}         ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}└─────────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${D}Target: DC01 (192.168.1.104) · Windows Server 2022${N}"
  echo -e "  ${D}Domain: kagero.local · 8 users · 4 OUs${N}"
  echo -e "  ${D}Operator: 下忍 (Shimo) → 忍頭 (Shitō)${N}"
  echo ""
  echo -e "  ${G}忍道を極めよ${N} ${D}(Master the way of the cyber ninja)${N}  (◕‿◕)"
  echo ""
  pause 3
}

# Topology
topology() {
  clear_screen
  echo -e "  ${W}┌─── TOPOLOGY 構造 ─────────────────────────────────────┐${N}"
  echo -e "  ${W}│${N}"
  echo -e "  ${W}│${N}  ${C}kagero.local${N}"
  echo -e "  ${W}│${N}  ├── ${M}本丸${N} (HQ)"
  echo -e "  ${W}│${N}  │   └── DC01 ${D}[192.168.1.104]${N} ${D}← TARGET${N}"
  echo -e "  ${W}│${N}  ├── ${G}上忍${N} (Elite)"
  echo -e "  ${W}│${N}  │   ├── shogun ${D}[Domain Admin]${N} ${D}← DCSYNC TARGET${N}"
  echo -e "  ${W}│${N}  │   ├── elite-01"
  echo -e "  ${W}│${N}  │   └── svc-sql ${D}[SPN: MSSQLSvc/...]${N} ${D}← KERBEROAST${N}"
  echo -e "  ${W}│${N}  ├── ${Y}中忍${N} (Mid)"
  echo -e "  ${W}│${N}  │   ├── chuu-01"
  echo -e "  ${W}│${N}  │   └── chuu-02"
  echo -e "  ${W}│${N}  ├── ${R}下忍${N} (Trainees)"
  echo -e "  ${W}│${N}  │   ├── shimo-01"
  echo -e "  ${W}│${N}  │   └── shimo-02"
  echo -e "  ${W}│${N}  └── ${D}ゲスト${N} (Guest)"
  echo -e "  ${W}│${N}      └── guest-01 ${D}← START HERE${N}"
  echo -e "  ${W}│${N}"
  echo -e "  ${W}└────────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${D}Attack path: guest-01 → svc-sql → shogun → DC01${N}"
  echo ""
  pause 3
}

# Phase 1: Recon
recon() {
  clear_screen
  echo -e "  ${W}═══ PHASE 1: RECON 偵察 ═══════════════════════════════${N}"
  echo ""
  echo -e "  ${C}┌─ SCANNING ─────────────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-GetUserSPNs kagero.local/guest-01${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-lookupsid kagero.local/guest-01${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-smbclient -L${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""

  for i in 10 25 40 60 80 100; do
    printf "\r  ${D}Enumerating...${N} "
    progress $i
    pause 0.5
  done
  echo ""
  echo ""
  echo -e "  ${G}✓${N} 1 SPN found: ${Y}MSSQLSvc/DC01.kagero.local:1433${N}"
  echo -e "  ${G}✓${N} 8 users enumerated"
  echo -e "  ${G}✓${N} 4 shares accessible"
  echo ""
  echo -e "  ${Y}⚡ Target locked: svc-sql (上忍 tier)${N}  (◕‿◕✿)"
  echo -e "  ${D}Rank: 下忍 → 下忍 (still training)${N}"
  echo ""
  pause 2.5
}

# Phase 2: Kerberoast
kerberoast() {
  clear_screen
  echo -e "  ${W}═══ PHASE 2: KERBEROAST 下忍 → 上忍 ══════════════════${N}"
  echo ""
  echo -e "  ${C}┌─ TGS REQUEST ──────────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-GetUserSPNs ... -request${N}"
  echo -e "  ${C}│${N}  ${D}> KDC issued TGS for svc-sql${N}"
  echo -e "  ${C}│${N}  ${D}> Ticket captured ($krb5tgs$23$...)${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${C}┌─ CRACKING ─────────────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}  ${D}> hashcat -m 13100 ticket.hash rockyou.txt${N}"
  echo -e "  ${C}│${N}"

  for i in 10 30 50 70 85 95 100; do
    printf "\r  ${C}│${N}  "
    progress $i
    pause 0.4
  done
  echo ""
  echo -e "  ${C}│${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${G}✓ CRACKED: SvcSql!Kagero1${N}"
  echo -e "  ${G}✓ svc-sql credentials recovered${N}"
  echo ""
  echo -e "  ${M}⬆ RANK UP: 下忍 → 上忍${N}  (╹◡╹)♡"
  echo -e "  ${D}You now have 上忍-tier access${N}"
  echo ""
  pause 2.5
}

# Phase 3: DCSync
dcsync() {
  clear_screen
  echo -e "  ${W}═══ PHASE 3: DCSYNC 上忍 → 忍頭 ══════════════════════${N}"
  echo ""
  echo -e "  ${C}┌─ DIRECTORY REPLICATION ABUSE ──────────────────────┐${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-secretsdump kagero.local/shogun@DC01${N}"
  echo -e "  ${C}│${N}  ${D}> Using DRSUAPI (MS-DRSR)${N}"
  echo -e "  ${C}│${N}  ${D}> DC thinks we're another DC requesting sync...${N}"
  echo -e "  ${C}│${N}"

  for i in 20 40 55 70 85 95 100; do
    printf "\r  ${C}│${N}  "
    progress $i
    pause 0.4
  done
  echo ""
  echo -e "  ${C}│${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${G}✓ 10 NTLM hashes dumped${N}"
  echo -e "  ${G}✓ KRBTGT hash acquired ${D}(master key)${N}"
  echo -e "  ${G}✓ Machine account hash${N}"
  echo -e "  ${G}✓ All AES/DES Kerberos keys${N}"
  echo ""
  echo -e "  ${R}⚠ FULL DOMAIN COMPROMISE${N}"
  echo -e "  ${M}⬆ RANK UP: 上忍 → 忍頭${N}  (⌐■_■)"
  echo -e "  ${D}Every account. Every machine. Game over for the blue team.${N}"
  echo ""
  pause 2.5
}

# Phase 4: PtH
pth() {
  clear_screen
  echo -e "  ${W}═══ PHASE 4: PASS-THE-HASH 忍頭 → DC ═════════════════${N}"
  echo ""
  echo -e "  ${C}┌─ REMOTE EXECUTION ─────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}  ${D}> impacket-psexec kagero.local/shogun@DC01${N}"
  echo -e "  ${C}│${N}  ${D}> Connecting to ADMIN\$ share...${N}"
  echo -e "  ${C}│${N}  ${D}> Creating service...${N}"
  echo -e "  ${C}│${N}  ${D}> Executing: whoami${N}"
  echo -e "  ${C}│${N}"

  for i in 30 60 80 100; do
    printf "\r  ${C}│${N}  "
    progress $i
    pause 0.5
  done
  echo ""
  echo -e "  ${C}│${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${G}✓ kagero\\shogun${N} ${D}(NT Authority\\SYSTEM on DC01)${N}"
  echo -e "  ${G}✓ Full remote code execution on Domain Controller${N}"
  echo ""
  pause 2
}

# Summary
summary() {
  clear_screen
  echo ""
  echo -e "  ${C}┌─────────────────────────────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}        ${W}MISSION COMPLETE 任務完了${N}                         ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}  ${D}Attack Chain:${N}                                         ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}  ${R}guest-01${N} ──→ ${Y}svc-sql${N} ──→ ${G}shogun${N} ──→ ${M}DC01${N}  ${C}│${N}"
  echo -e "  ${C}│${N}  ${D}(偵察)${N}     ${D}(Kerberoast)${N}  ${D}(DCSync)${N}   ${D}(PtH)${N}      ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}  ${D}Rank: ${N}${R}下忍${N} ${D}→${N} ${Y}上忍${N} ${D}→${N} ${G}忍頭${N} ${D}→ ${M}忍頭${N} ${D}(DC)${N}  ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}  ${D}Tools: impacket · hashcat · Rubeus${N}                   ${C}│${N}"
  echo -e "  ${C}│${N}  ${D}Duration: 47 seconds${N}                                  ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}│${N}        ${M}忍道を極めよ${N} ${D}(Master the way)${N}                   ${C}│${N}"
  echo -e "  ${C}│${N}                                                           ${C}│${N}"
  echo -e "  ${C}└─────────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${G}陽炎 KAGERO${N} ${D}· iamrt47 · 2026${N}  (◕‿◕)ﾉ"
  echo ""
  pause 4
  clear_screen
  echo -e "  ${D}Demo complete. Press any key to exit...${N}"
  read -n 1
}

# Run
title
topology
recon
kerberoast
dcsync
pth
summary   

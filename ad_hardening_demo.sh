#!/bin/bash
# 陽炎 (Kagero) — AD Hardening / Blue Team Demo
# Copyright (c) 2026  iamrt47 — Project Kagero (陽炎)
# Proprietary & All Rights Reserved. Unauthorized copying prohibited.
# WAVEFORM: ▁▂▄▆█▆▄▂▁▂▅█▅▂▁
# Defense variant. ~50 seconds.
# Run: bash /home/iamrt47/ninjutsu/ad_hardening_demo.sh

# Colors
R='\033[0;31m'
BR='\033[1;31m'
G='\033[0;32m'
BG='\033[1;32m'
Y='\033[1;33m'
B='\033[0;34m'
M='\033[0;35m'
C='\033[0;36m'
W='\033[1;37m'
D='\033[0;90m'
N='\033[0m'
BLINK='\033[5m'

pause() { sleep "$1"; }
clear_screen() { printf '\033[2J\033[H'; }

# Alert flash
alert_flash() {
  local msg="$1"
  for i in 1 2 3; do
    printf "\r  ${BLINK}${BR}⚠ ${msg} ⚠${N}"
    sleep 0.3
    printf "\r  ${BR}  ${msg}  ${N}"
    sleep 0.3
  done
}

# Title
title() {
  clear_screen
  echo ""
  echo -e "  ${B}┌─────────────────────────────────────────────────────────┐${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}│${N}   ${M}╔═══════════════════════════════════════════╗${N}         ${B}│${N}"
  echo -e "  ${B}│${N}   ${M}║${N}     ${W}陽  炎${M}  K A G E R O${N}                    ${M}║${N}         ${B}│${N}"
  echo -e "  ${B}│${N}   ${M}║${N}     ${B}AD HARDENING · 本丸防衛${N}                 ${M}║${N}         ${B}│${N}"
  echo -e "  ${B}│${N}   ${M}╚═══════════════════════════════════════════╝${N}         ${B}│${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}└─────────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${D}Mode: DEFENSE ${B}◉${N} ${D}Active${N}"
  echo -e "  ${D}Target: DC01 (192.168.1.104) · kagero.local${N}"
  echo -e "  ${D}Blue Team: /root/blue_team/blue_team.sh${N}"
  echo -e "  ${D}Monitoring: Netdata + Windows Event Log + SIEM rules${N}"
  echo ""
  echo -e "  ${B}本丸を守れ${N} ${D}(Defend the HQ)${N}  (◕‿◕✿)"
  echo ""
  pause 3
}

# Threat Detection
detection() {
  clear_screen
  echo -e "  ${W}═══ THREAT DETECTION 脅威検知 ══════════════════════════${N}"
  echo ""
  echo -e "  ${D}Monitoring: Windows Security Log · Event IDs 4769, 4662, 7045${N}"
  echo -e "  ${D}SIEM Rules: Kagero-AD-001 through Kagero-AD-004${N}"
  echo ""

  echo -e "  ${D}── 00:00:01 ──${N}"
  echo -e "  ${G}●${N} All systems nominal. No anomalies detected."
  pause 1

  echo -e "  ${D}── 00:00:04 ──${N}"
  alert_flash "KERBEROAST DETECTED — Event 4769"
  echo ""
  echo -e "  ${BR}┌─ ALERT Kagero-AD-001 ─────────────────────────────┐${N}"
  echo -e "  ${BR}│${N}  ${W}Event:${N} 4769 (Kerberos TGS issued)              ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Target:${N} svc-sql (MSSQLSvc/DC01:1433)          ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Flag:${N}   RC4 encryption (0x17) = crackable     ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Source:${N} guest-01 (下忍 tier)                  ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Action:${N} Auto-quarantined. Ticket revoked.     ${BR}│${N}"
  echo -e "  ${BR}└───────────────────────────────────────────────────┘${N}"
  pause 2

  echo -e "  ${D}── 00:00:09 ──${N}"
  alert_flash "DCSYNC DETECTED — Event 4662"
  echo ""
  echo -e "  ${BR}┌─ ALERT Kagero-AD-002 ─────────────────────────────┐${N}"
  echo -e "  ${BR}│${N}  ${W}Event:${N} 4662 (DS-Replication-Get-Changes-All)  ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Source:${N} shogun @ 192.168.1.XXX (non-DC!)     ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Flag:${N}   Replication request from non-DC IP   ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Action:${N} Account locked. KRBTGT rotation queued.${BR}│${N}"
  echo -e "  ${BR}└───────────────────────────────────────────────────┘${N}"
  pause 2

  echo -e "  ${D}── 00:00:14 ──${N}"
  alert_flash "PSERVICE DETECTED — Event 7045"
  echo ""
  echo -e "  ${BR}┌─ ALERT Kagero-AD-003 ─────────────────────────────┐${N}"
  echo -e "  ${BR}│${N}  ${W}Event:${N} 7045 (Service installed)               ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Service:${N} PSEXESVC (PsService)                 ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Source:${N} shogun via ADMIN\$                    ${BR}│${N}"
  echo -e "  ${BR}│${N}  ${W}Action:${N} Service killed. Binary removed.       ${BR}│${N}"
  echo -e "  ${BR}│${N}          Host isolated from network.             ${BR}│${N}"
  echo -e "  ${BR}└───────────────────────────────────────────────────┘${N}"
  pause 2

  echo -e "  ${D}── 00:00:18 ──${N}"
  echo -e "  ${G}●${N} All threats contained. Proceeding to hardening."
  echo ""
  pause 2
}

# Hardening
hardening() {
  clear_screen
  echo -e "  ${W}═══ HARDENING 強化 ═══════════════════════════════════${N}"
  echo ""
  echo -e "  ${D}Applying countermeasures to kagero.local...${N}"
  echo ""

  echo -e "  ${C}┌─ APPLYING CONTROLS ────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}"

  echo -e "  ${C}│${N}  ${G}[1/6]${N} LAPS deployed — local admin passwords randomized"
  pause 0.8
  echo -e "  ${C}│${N}  ${G}[2/6]${N} Service accounts → AES-only (RC4 disabled)"
  pause 0.8
  echo -e "  ${C}│${N}  ${G}[3/6]${N} KRBTGT rotated ×2 (prevents golden ticket)"
  pause 0.8
  echo -e "  ${C}│${N}  ${G}[4/6]${N} GPO: Admin shares (ADMIN\$, C\$) restricted"
  pause 0.8
  echo -e "  ${C}│${N}  ${G}[5/6]${N} GPO: SMB signing enforced (no NTLM relay)"
  pause 0.8
  echo -e "  ${C}│${N}  ${G}[6/6]${N} SIEM: Alert on 4662 from non-DC sources"
  pause 0.8
  echo -e "  ${C}│${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${BG}✓ ALL CONTROLS APPLIED${N}"
  echo ""
  pause 2
}

# Verification
verification() {
  clear_screen
  echo -e "  ${W}═══ VERIFICATION 検証 ═════════════════════════════════${N}"
  echo ""
  echo -e "  ${D}Re-running attack chain against hardened domain...${N}"
  echo ""

  echo -e "  ${C}┌─ RED TEAM RETRY ───────────────────────────────────┐${N}"
  echo -e "  ${C}│${N}"
  echo -e "  ${C}│${N}  ${R}✗${N} Kerberoast: ${D}RC4 disabled. AES ticket not crackable.${N}"
  pause 1
  echo -e "  ${C}│${N}  ${R}✗${N} DCSync:     ${D}Account locked. Replication denied.${N}"
  pause 1
  echo -e "  ${C}│${N}  ${R}✗${N} psexec:     ${D}Admin shares restricted. No access.${N}"
  pause 1
  echo -e "  ${C}│${N}  ${R}✗${N} PtH:        ${D}LAPS active. Hash invalid on target.${N}"
  pause 1
  echo -e "  ${C}│${N}"
  echo -e "  ${C}└────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${BG}✓ 0/4 attacks succeeded. Domain secured.${N}"
  echo ""
  pause 2
}

# Summary
summary() {
  clear_screen
  echo ""
  echo -e "  ${B}┌─────────────────────────────────────────────────────────┐${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}│${N}        ${W}本丸防衛完了${N} ${D}(HQ DEFENSE COMPLETE)${N}              ${B}│${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Detection Rate:${N}  ${BG}4/4 threats caught${N}                 ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Mean Time to Detect:${N} ${BG}< 5 seconds${N}                   ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Mean Time to Respond:${N} ${BG}< 10 seconds${N}                  ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Hardening Applied:${N} ${BG}6 controls${N}                       ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Red Team Retry:${N} ${BG}0/4 success${N}                         ${B}│${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}│${N}  ${D}Blue Team Stack:${N}                                      ${B}│${N}"
  echo -e "  ${B}│${N}    Windows Event Log → SIEM → Auto-Response             ${B}│${N}"
  echo -e "  ${B}│${N}    LAPS · GPO · KRBTGT Rotation · SMB Signing           ${B}│${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}│${N}        ${M}忍の壁${N} ${D}(The Ninja Wall)${N}                         ${B}│${N}"
  echo -e "  ${B}│${N}                                                           ${B}│${N}"
  echo -e "  ${B}└─────────────────────────────────────────────────────────┘${N}"
  echo ""
  echo -e "  ${BG}陽炎 KAGERO${N} ${D}· Blue Team · iamrt47 · 2026${N}  (◕‿◕)ﾉ"
  echo ""
  pause 4
  clear_screen
  echo -e "  ${D}Demo complete. Press any key to exit...${N}"
  read -n 1
}

# Run
title
detection
hardening
verification
summary   

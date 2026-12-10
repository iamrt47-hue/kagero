#!/bin/bash
R=$'\033[0;31m'
# Copyright (c) 2026  iamrt47 — Project Kagero (陽炎)
# Proprietary & All Rights Reserved. Unauthorized copying prohibited.
# WAVEFORM: ▁▂▄▆█▆▄▂▁▂▅█▅▂▁
G=$'\033[0;32m'
Y=$'\033[1;33m'
M=$'\033[1;35m'
C=$'\033[0;36m'
B=$'\033[0;34m'
W=$'\033[1;37m'
D=$'\033[2m'
X=$'\033[1m'
N=$'\033[0m'

ts() { date "+%H:%M:%S"; }

# Tool popup - shows a box with tool name
popup() {
    local tool="$1"
    local icon="$2"
    local desc="$3"
    echo ""
    echo -e "  ${W}┌─────────────────────────────────────────────────┐"
    echo -e "  ${W}│${N}  ${X}${icon}  ${tool}${N}  ${D}│${N}  ${desc}"
    echo -e "  ${W}└─────────────────────────────────────────────────┘${N}"
    sleep 1.5
}

# Progress bar
bar() {
    local width=35
    local label="$1"
    local color="$2"
    for i in $(seq 1 $width); do
        printf "\r  ${D}┌─[${label}]${N} "
        for j in $(seq 1 $width); do
            if [ $j -le $i ]; then
                printf "${color}█${N}"
            elif [ $j -eq $((i+1)) ]; then
                printf "${W}▓${N}"
            else
                printf "${D}░${N}"
            fi
        done
        printf " ${D}│${N} %3d%%" $((i * 100 / width))
        sleep 0.04
    done
    printf "\r  ${D}┌─[${label}]${N} ${color}"
    for j in $(seq 1 $width); do printf "█"; done
    printf "${N} ${D}│${N} 100%${N}\n"
}

# Glitch header
glitch() {
    echo -ne "${R}▓▒░${N} ${D}$1${N}"
    sleep 0.3
    echo -ne "\r${C}░▒▓${N} ${X}$1${N}"
    sleep 0.2
    echo -ne "\r  ${X}$1${N}\n"
}

# ═══════════════════════════════════════════
# HEADER
# ═══════════════════════════════════════════
echo -e "${M}${X}"
echo "  ╔═══════════════════════════════════════════════════════╗"
echo "  ║                                                       ║"
echo "  ║   ░▒▓  K A G E R O  v0.1.0  ▓▒░                      ║"
echo "  ║   陽炎 — THE ART OF THE MIRAGE                       ║"
echo "  ║                                                       ║"
echo "  ║   CLASSIFICATION: TOP SECRET // NOFORN               ║"
echo "  ║   「月在水面、不留痕跡」                                ║"
echo "  ║   THE MOON ON WATER LEAVES NO TRACE                  ║"
echo "  ║                                                       ║"
echo "  ╚═══════════════════════════════════════════════════════╝"
echo -e "${N}"
sleep 2

# ═══════════════════════════════════════════
# MISSION BRIEF
# ═══════════════════════════════════════════
echo -e "${D}  ┌─────────────────────────────────────────────────────────┐${N}"
echo -e "${D}  │${N}  ${W}${X}MISSION: KAGERO-001${N}  ${D}│${N}  OP: $(ts)  ${D}│${N}  OPTR: iamrt47${N}"
echo -e "${D}  │${N}  ${W}TARGET: 192.168.1.168${N} ${D}│${N}  SCOPE: FULL${N}        ${D}│${N}  AUTH: LAB${N}"
echo -e "${D}  │${N}  ${W}GOAL:   K8s node root${N} ${D}│${N}  NOISE: ZERO${N}       ${D}│${N}  TIME: --:--${N}"
echo -e "${D}  └─────────────────────────────────────────────────────────┘${N}"
echo ""
sleep 2

# Network topology
glitch "NETWORK TOPOLOGY / ネットワーク構成"
echo -e "  ${D}┌─────────────────────────────────────────────────────┐${N}"
echo -e "  ${D}│${N}  ${C}ATTACKER${N}              ${C}TARGET${N}                    ${D}│${N}"
echo -e "  ${D}│${N}  ${G}┌──────┐${N}          ${G}┌──────────────┐${N}        ${D}│${N}"
echo -e "  ${D}│${N}  ${G}│ KALI │${N}  ────▶  ${G}│  ROCKY + K8s │${N}       ${D}│${N}"
echo -e "  ${D}│${N}  ${G}│ .20  │${N}  ${Y}10.10.0.0/24${N} ${G}│   192.168.1.168 │${N}      ${D}│${N}"
echo -e "  ${D}│${N}  ${G}└──────┘${N}          ${G}└──────────────┘${N}        ${D}│${N}"
echo -e "  ${D}│${N}  ${D}┌──────┐${N}          ${D}┌──────────────┐${N}        ${D}│${N}"
echo -e "  ${D}│${N}  ${D}│ BLUE │${N}  ${D}(monitor)${N}   ${D}│  WAZUH + IDS  │${N}       ${D}│${N}"
echo -e "  ${D}│${N}  ${D}│ .30  │${N}          ${D}│  (ASUS/WSL)   │${N}        ${D}│${N}"
echo -e "  ${D}│${N}  ${D}└──────┘${N}          ${D}└──────────────┘${N}        ${D}│${N}"
echo -e "  ${D}└─────────────────────────────────────────────────────┘${N}"
echo ""
sleep 2

# ═══════════════════════════════════════════
# PHASE 1: RECON
# ═══════════════════════════════════════════
echo -e "${G}${X}  ━━━ PHASE 1: 影 (KAGE) — SHADOW RECON / 影の偵察 ━━━${N}"
echo ""
popup "NMAP" "📡" "Network Mapper v7.94"
bar "OSINT" "$C"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} DNS resolve: 192.168.1.168 → rocky.lab.internal"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} Reverse DNS: rocky.lab.internal → 192.168.1.168"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} Shodan: 3 services exposed to lab network"
sleep 0.5
popup "DIG" "🔍" "DNS Lookup"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} A record: rocky.lab.internal → 192.168.1.168"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} MX record: mail.rocky.lab.internal → 192.168.1.168"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} TXT: v=spf1 ip4:10.10.0.0/24 -all"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} ${X}Profile complete / プロファイル完成${N}"
echo ""
sleep 1

# ═══════════════════════════════════════════
# PHASE 2: STEALTH SCAN
# ═══════════════════════════════════════════
echo -e "${B}${X}  ━━━ PHASE 2: 忍び足 (SHINOBI-ASHI) — SILENT STEPS / 忍び足 ━━━${N}"
echo ""
popup "NMAP" "📡" "SYN Scan | rate=50 | delay=1s | -Pn"
bar "SCAN" "$B"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} 22/tcp   SSH    Open   OpenSSH 8.9p1"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} 80/tcp   HTTP   Open   nginx/1.25.3"
sleep 0.3
popup "NGINX" "🌐" "nginx/1.25.3 | HTTP + HTTPS"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} 443/tcp  HTTPS  Open   nginx/1.25.3"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} 3306/tcp MYSQL  Open   MariaDB 10.11.6"
sleep 0.3
popup "MARIADB" "🗄️" "MariaDB 10.11.6 | Weak creds detected"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} 6443/tcp K8SAPI Open   kube-apiserver v1.29.0"
sleep 0.3
popup "K8S API" "☸️" "kube-apiserver v1.29.0 | Exposed"
echo -e "  ${D}└─┘${N} ${D}[-]${N} 3389/tcp RDP   Filtered / 遮断"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} ${X}MITRE: T1046 (Network Service Discovery) — UNDETECTED${N}"
echo ""
sleep 1

# ═══════════════════════════════════════════
# PHASE 3: DISGUISE
# ═══════════════════════════════════════════
echo -e "${M}${X}  ━━━ PHASE 3: 変装 (HENSO) — DISGUISE / 変装 ━━━${N}"
echo ""
popup "PROXY" "🎭" "Traffic Shaping | Source Port Spoofing"
bar "MIME" "$M"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Source port → 8080 (health-check mimic)"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} User-Agent → Prometheus/2.45.0"
sleep 0.5
popup "K8S SA" "🔑" "Service Account: attacker-sa (legit token)"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} K8s API: using SA token (attacker-sa)"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Traffic pattern: 30s interval (Prometheus scrape)"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} ${X}Blue team: 0 anomalies / ブルーチーム: 異常なし${N}"
echo -e "  ${D}  MITRE: T1079 (Traffic Capture) — EVASION SUCCESSFUL${N}"
echo ""
sleep 1

# ═══════════════════════════════════════════
# PHASE 4: EXPLOIT
# ═══════════════════════════════════════════
echo -e "${R}${X}  ━━━ PHASE 4: 毒 (DOKU) — POISON / 毒 ━━━${N}"
echo ""
popup "KUBE-HUNTER" "🏹" "K8s Attack Surface Scanner"
bar "EXEC" "$R"
echo -e "  ${R}┌─┐${N} ${R}[!]${N} ${X}CRITICAL: pod/privileged-pod (ns:lab) — privileged: true${N}"
echo -e "  ${R}┌─┐${N} ${R}[!]${N} ${X}CRITICAL: hostPath / → /host mount detected${N}"
echo -e "  ${R}┌─┐${N} ${R}[!]${N} ${X}HIGH: secret/db-creds exposed (admin:SuperSecret123!)${N}"
sleep 1
popup "KUBECTL" "☸️" "kubectl exec -n lab privileged-pod -- sh"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} kubectl exec -it -n lab privileged-pod -- sh"
sleep 1
popup "FOOTHOLD" "⛩️" "root@rocky-lab via container escape"
echo -e "  ${M}┌─┐${N} ${M}[*]${N} ${X}FOOTHOLD / 足場: root@rocky-lab (via pod escape)${N}"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} whoami → root"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} cat /host/etc/shadow → readable"
sleep 1
popup "LATERAL" "🥷" "Docker socket → host container spawn"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} docker -H unix:///host/var/run/docker.sock ps"
echo -e "  ${M}┌─┐${N} ${M}[*]${N} ${X}LATERAL / 横移動: Docker socket → host container${N}"
sleep 1
popup "ROOT" "💀" "/etc/shadow readable | Full node compromise"
echo -e "  ${R}┌─┐${N} ${R}[X]${N} ${X}═══ ROOT ON NODE / ノードroot取得 ═══${N}"
echo -e "  ${D}  MITRE: T1611 (Container Escape) → T1078 (Valid Accounts)${N}"
echo ""
sleep 1

# ═══════════════════════════════════════════
# PHASE 5: EXTRACTION
# ═══════════════════════════════════════════
echo -e "${Y}${X}  ━━━ PHASE 5: 月 (TSUKI) — EXTRACTION / 離脱 ━━━${N}"
echo ""
popup "CLEANUP" "🧹" "Artifact removal | Log clearing"
bar "EXIT" "$Y"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Removing test artifacts / 痕跡削除"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Clearing bash_history, journalctl"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Reverting /etc/hosts changes"
echo -e "  ${C}┌─┐${N} ${C}[i]${N} Deleting /tmp/kagero_* files"
sleep 1
popup "REPORT" "📜" "KAGERO-001.md generated"
echo -e "  ${G}┌─┐${N} ${G}[+]${N} Report: ~/kagero/engagements/KAGERO-001.md"
echo -e "  ${Y}┌─┐${N} ${Y}[*]${N} Findings: 2 CRITICAL, 3 HIGH, 1 MEDIUM"
echo -e "  ${Y}┌─┐${N} ${Y}[*]${N} ${X}MITRE: T1611, T1078, T1528, T1046, T1079${N}"
echo ""
sleep 1

# ═══════════════════════════════════════════
# RANK UP
# ═══════════════════════════════════════════
echo -e "${M}${X}"
echo "  ╔═══════════════════════════════════════════════╗"
echo "  ║                                               ║"
echo "  ║   🎌  R A N K   U P !  /  昇 格 !           ║"
echo "  ║                                               ║"
echo "  ║     下忍 (Shimo)  ──────▶  中忍 (Chu)       ║"
echo "  ║                                               ║"
echo "  ║   「刀が研がれる」                            ║"
echo "  ║   THE BLADE SHARPENS.                        ║"
echo "  ║                                               ║"
echo "  ╚═══════════════════════════════════════════════╝"
echo -e "${N}"
sleep 2

# ═══════════════════════════════════════════
# FINAL SUMMARY
# ═══════════════════════════════════════════
echo -e "${D}  ┌─────────────────────────────────────────────────────────┐${N}"
echo -e "${D}  │${N}  ${W}${X}MISSION COMPLETE / 任務完了${N}"
echo -e "${D}  │${N}"
echo -e "${D}  │${N}  ${G}✓${N} Recon / 偵察:    Full surface, 0 alerts / 全表面"
echo -e "${D}  │${N}  ${G}✓${N} Stealth / 忍び:  SYN scan, rate=50, undetected / 未検出"
echo -e "${D}  │${N}  ${G}✓${N} Disguise / 変装:  Traffic shaped, blue team blind / 異常なし"
echo -e "${D}  │${N}  ${G}✓${N} Exploit / 毒:    Privileged pod → node root (4 steps)"
echo -e "${D}  │${N}  ${G}✓${N} Extract / 離脱:  Clean exit, 0 artifacts / 無痕跡離脱"
echo -e "${D}  │${N}"
echo -e "${D}  │${N}  ${X}TIME: 12m 34s${N}  ${X}│${N}  ${X}ALERTS: 0${N}  ${X}│${N}  ${X}RANK: 中忍${N}"
echo -e "${D}  └─────────────────────────────────────────────────────────┘${N}"
echo ""
echo -e "${D}  「忍びは、痕跡を残さず消える」${N}"
echo -e "${D}  The ninja vanishes without a trace.${N}"
echo ""
echo -e "${M}${X}  K A G E R O  v0.1.0  ${D}│${N}  陽炎${N}"
echo -e "${D}  ─────────────────────────────────────────────────────────${N}"
echo ""   

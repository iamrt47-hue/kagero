#!/bin/bash
R=$'\033[0;31m'
G=$'\033[0;32m'
Y=$'\033[1;33m'
M=$'\033[1;35m'
C=$'\033[0;36m'
B=$'\033[0;34m'
D=$'\033[2m'
X=$'\033[1m'
N=$'\033[0m'

echo -e "${M}    =============================================="
echo "    N I N J U T S U  -  D E M O"
echo "    忍術 - The Way of the Cyber Ninja"
echo "    「月在水面、不留痕跡」"
echo "    The moon on water leaves no trace"
echo "    ==============================================${N}"
sleep 1

echo -e "${C}${X}  Mission Brief / 任務概要${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  Target / 目標:   ${X}10.10.0.10${N} (Rocky Linux + K8s)"
echo -e "  Operator / 忍:   ${X}You${N} (下忍 -> 忍頭)"
echo -e "  Rules / 規則:    Authorized lab / 許可された実験環境"
echo -e "  Goal / 目的:     Root on K8s node / K8s root取得"
echo ""
sleep 2

echo -e "${G}${X}  Phase 1: 影 (Kage) - Shadow Recon / 影の偵察${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  ${C}[i]  Initiating OSINT sweep / OSINT開始...${N}"
sleep 1
echo -e "  ${C}[i]  DNS: 10.10.0.10 -> rocky.lab.internal"
sleep 0.5
echo -e "  ${C}[i]  Shodan: 3 services / 3つのサービス発見"
sleep 0.5
echo -e "  ${G}[+]  Profile complete / プロファイル完成. 5 services."
echo ""
sleep 1

echo -e "${B}${X}  Phase 2: 忍び足 (Shinobi-ashi) - Silent Steps / 忍び足${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  ${C}[i]  Stealth scan / 忍びスキャン: SYN, rate=50, delay=1s"
sleep 1
echo -e "  ${G}[+]  Port 22   (SSH)    - Open / 開放"
sleep 0.3
echo -e "  ${G}[+]  Port 80   (HTTP)   - Open / 開放 (Nginx 1.25)"
sleep 0.3
echo -e "  ${G}[+]  Port 443  (HTTPS)  - Open / 開放 (Nginx 1.25)"
sleep 0.3
echo -e "  ${G}[+]  Port 3306 (MySQL)  - Open / 開放 (MariaDB 10.11)"
sleep 0.3
echo -e "  ${G}[+]  Port 6443 (K8s API)- Open / 開放 (kube-apiserver v1.29)"
sleep 0.3
echo -e "  ${D}[-]  Port 3389 (RDP)   - Filtered / 遮断"
echo -e "  ${G}[+]  ${X}Zero alerts / アラート0件.${N}"
echo ""
sleep 1

echo -e "${M}${X}  Phase 3: 変装 (Henso) - Disguise / 変装${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  ${C}[i]  Spoofing health-check / ヘルスチェック偽装 (port 8080)"
sleep 0.5
echo -e "  ${C}[i]  K8s: legitimate SA token / 正当なサービスアカウント"
sleep 0.5
echo -e "  ${C}[i]  Traffic shaped / トラフィック整形: Prometheus mimic"
sleep 0.5
echo -e "  ${G}[+]  ${X}Blue team: no anomalies / ブルーチーム: 異常なし${N}"
echo ""
sleep 1

echo -e "${R}${X}  Phase 4: 毒 (Doku) - Poison / 毒${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  ${C}[i]  K8s: checking privileged pods / 特権Pod確認..."
sleep 1
echo -e "  ${R}[!]  ${X}CRITICAL / 重大: Pod 'debug-helper' is privileged${N}"
sleep 0.5
echo -e "  ${C}[i]  Executing / 実行中..."
sleep 1
echo -e "  ${M}[*]  ${X}FOOTHOLD / 足場: root@k8s-worker-1${N}"
sleep 0.5
echo -e "  ${C}[i]  Reading SA token / トークン読み取り"
sleep 0.5
echo -e "  ${C}[i]  Pivoting / 横移動: /proc/1/root mount"
sleep 1
echo -e "  ${M}[*]  ${X}LATERAL / 横移動: node access confirmed${N}"
sleep 0.5
echo -e "  ${C}[i]  Docker socket / Dockerソケット -> privileged container"
sleep 1
echo -e "  ${R}[X]  ${X}ROOT ON NODE / ノードroot取得 - /etc/shadow readable${N}"
echo ""
sleep 1

echo -e "${Y}${X}  Phase 5: 月 (Tsuki) - Moon / Extraction / 離脱${N}"
echo -e "${D}  -----------------------------------------${N}"
echo -e "  ${C}[i]  Removing artifacts / 痕跡削除..."
sleep 0.5
echo -e "  ${C}[i]  Clearing logs / ログ消去"
sleep 0.5
echo -e "  ${C}[i]  Generating report / レポート生成..."
sleep 1
echo -e "  ${G}[+]  Report / レポート: ~/ninjutsu/engagements/"
echo -e "  ${Y}[*]  Severity / 重大度: 2 Critical, 3 High, 1 Medium"
echo -e "  ${Y}[*]  Summary / 要約: 3 lines. CTO will understand."
echo ""
sleep 1

echo -e "${M}${X}  ==========================================
     R A N K   U P ! / 昇格!
     下忍 (Shimo)  ->  中忍 (Chu)
     「刀が研がれる」
     The blade sharpens.
  ==========================================${N}"
sleep 1

echo -e "${D}  -----------------------------------------${N}"
echo -e "${X}  Mission Complete / 任務完了${N}"
echo ""
echo -e "  ${G}X${N} Recon / 偵察:    Full surface, 0 alerts / 全表面, アラート0"
echo -e "  ${G}X${N} Stealth / 忍び:  SYN scan, undetected / 未検出"
echo -e "  ${G}X${N} Disguise / 変装:  Traffic mimicked / トラフィック偽装"
echo -e "  ${G}X${N} Exploit / 毒:    Privileged pod -> root / 特権Podからroot"
echo -e "  ${G}X${N} Extract / 離脱:  Clean exit, report / 無痕跡離脱, レポート"
echo ""
echo -e "  ${X}Time / 時間: 12m 34s${N}"
echo -e "  ${X}Alerts / アラート: 0${N}"
echo -e "  ${X}Rank / 段位: 中忍 (Chu-shinobi)${N}"
echo ""
echo -e "${D}  「忍びは、痕跡を残さず消える」${N}"
echo -e "${D}  The ninja vanishes without a trace.${N}"
echo ""
echo -e "${M}  N I N J U T S U  v0.1.0${N}"
echo -e "${D}  忍術 - The Way of the Cyber Ninja${N}"
echo ""   

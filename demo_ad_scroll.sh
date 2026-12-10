#!/usr/bin/env bash
# ==============================================================================
#  陽炎流 (KAGERO-RYŪ) OS v0.2.0 — QUANTUM NEURAL INTELLIGENCE HUD (24-BIT)
#  術者 (Operator): iamrt47 | Aesthetic: Deep Slate-Blue Glow & Denpou Telemetry
#  電脳忍者OS — Cyber-Ninja Operating System
# ==============================================================================

# --- Deep Slate-Blue & Dark Blood-Crimson Palette (24-bit) ---
STEEL='\033[38;2;68;98;124m'
STEEL_DIM='\033[38;2;36;52;68m'
STEEL_DARK='\033[38;2;20;32;44m'
GLOW_CORE='\033[1;38;2;128;184;222m'
GLOW_HALO='\033[38;2;86;130;164m'
GLOW_PULSE='\033[1;38;2;160;210;245m'
STARK='\033[1;38;2;222;232;242m'
CRIMSON='\033[38;2;178;38;48m'
CRIMSON_DIM='\033[38;2;120;28;36m'
AMBER='\033[38;2;196;142;48m'
AMBER_DIM='\033[38;2;140;100;30m'
EMERALD='\033[38;2;64;168;118m'
EMERALD_DIM='\033[38;2;40;110;80m'
VIOLET='\033[38;2;160;100;220m'
CYAN='\033[38;2;80;220;230m'
CYAN_DIM='\033[38;2;40;120;130m'
MAGENTA='\033[38;2;220;80;180m'

# --- Hanko Seal & Sci-Fi Badges ---
HANKO_RED='\033[48;2;128;20;30;1;38;2;235;220;222m'
TAG_GLOW='\033[48;2;24;46;64;1;38;2;135;190;228m'
TAG_DARK='\033[48;2;18;28;38;38;2;96;140;174m'
TAG_ALERT='\033[48;2;60;16;20;1;38;2;240;80;80m'
TAG_OK='\033[48;2;16;48;32;1;38;2;100;230;160m'
NC='\033[0m'
BLINK='\033[5m'
REVERSE='\033[7m'

# --- Utility ---
pause() { sleep "$1"; }

# --- Glitch Effect: text corrupts then stabilizes ---
glitch_text() {
    local target="$1"
    local glyphs=('█' '▓' '▒' '░' '╳' '╳' '▓' '█' '▒' '░' '╳' '▓' '█' '▒')
    local len=${#target}
    local frames=5
    for ((f=0; f<frames; f++)); do
        local out=""
        local corrupt_count=$(( len - (len * f / frames) ))
        for ((i=0; i<len; i++)); do
            local ch="${target:$i:1}"
            if [[ "$ch" == " " ]]; then
                out+=" "
            elif (( i < corrupt_count )); then
                out+="$ch"
            else
                out+="${glyphs[$((RANDOM % ${#glyphs[@]}))]}"
            fi
        done
        echo -ne "\r  ${CRIMSON_DIM}◢◤ ${NC}${GLOW_CORE}${out}${NC}"
        sleep 0.06
    done
    echo -e "\r  ${GLOW_HALO}◢◤ ${STARK}${target}${NC}   "
}

# --- Decrypt Banner (improved with more frames) ---
decrypt_banner() {
    local target="$1"
    local glyphs=('0' '1' 'X' 'F' '9' 'Σ' 'Ω' 'Δ' 'ｱ' 'ｶ' 'ｻ' 'ﾀ' 'ﾅ' 'ﾊ' 'ﾏ' 'ﾔ' 'ﾗ' 'ﾜ' '█' '▓')
    local len=${#target}
    for step in 1 2 3 4 5 6; do
        local out=""
        for ((i=0; i<len; i++)); do
            local ch="${target:$i:1}"
            if [[ "$ch" == " " ]]; then
                out+=" "
            elif (( i < (len * step / 6) )); then
                out+="$ch"
            else
                out+="${glyphs[$((RANDOM % ${#glyphs[@]}))]}"
            fi
        done
        echo -ne "\r  ${GLOW_HALO}◢◤ ${GLOW_CORE}${out}${NC}"
        sleep 0.035
    done
    echo -e "\r  ${GLOW_HALO}◢◤ ${STARK}${target}${NC}   "
}

# --- Neural Command Input (with cursor blink) ---
type_cmd() {
    local cmd="$1"
    echo -ne "\n  ${STEEL}◢─[${GLOW_CORE}ID: iamrt47${STEEL}]─[${GLOW_HALO}NODE: KALI-01${STEEL}]─[${STEEL_DIM}0x7FFE8A${STEEL}] (⌐■_■)${NC}\n  ${STEEL}◥─▶ ${STARK}"
    for ((i=0; i<${#cmd}; i++)); do
        echo -ne "${cmd:$i:1}"
        sleep 0.018
    done
    echo -e "${NC}\n"
    sleep 0.2
}

# --- Gradient Telemetry Bar (multi-color stops) ---
telemetry_bar() {
    local label_en="$1"
    local label_jp="$2"
    local speed="$3"
    echo -e "  ${GLOW_HALO}◈ ${STARK}${label_en}${NC} ${STEEL}// 「${label_jp}」${NC}"
    echo -ne "  ${STEEL}┃ ${NC}"
    for ((i=1; i<=32; i++)); do
        if [ $i -le 12 ]; then
            echo -ne "${STEEL_DIM}▰${NC}"
        elif [ $i -le 20 ]; then
            echo -ne "${STEEL}▰${NC}"
        elif [ $i -le 26 ]; then
            echo -ne "${GLOW_HALO}▰${NC}"
        elif [ $i -le 30 ]; then
            echo -ne "${GLOW_CORE}▰${NC}"
        else
            echo -ne "${GLOW_PULSE}▰${NC}"
        fi
        sleep "$speed"
    done
    echo -e " ${STEEL}┃${NC} ${TAG_OK} 完了 ${NC} ${TAG_GLOW} 100% LOCKED ${NC} (•̀ᴗ•́)و\n"
}

# --- Glitch Transition Between Panels ---
glitch_transition() {
    local msg="$1"
    echo -e "\n  ${STEEL_DIM}  ─────────────────────────────────────────────────────────────────────────────────────────${NC}"
    for ((f=0; f<3; f++)); do
        local line=""
        for ((i=0; i<60; i++)); do
            line+="${STEEL_DIM}█${NC}"
        done
        echo -ne "\r  ${line}"
        sleep 0.04
        local line2=""
        for ((i=0; i<60; i++)); do
            if (( RANDOM % 4 == 0 )); then
                line2+="${CRIMSON_DIM}▓${NC}"
            elif (( RANDOM % 7 == 0 )); then
                line2+="${VIOLET}░${NC}"
            else
                line2+="${STEEL_DARK}─${NC}"
            fi
        done
        echo -ne "\r  ${line2}"
        sleep 0.04
    done
    echo -e "\r  ${GLOW_HALO}  ═══════ ${STARK}${msg}${NC} ${GLOW_HALO}═══════${NC}"
    echo -e "  ${STEEL_DIM}  ─────────────────────────────────────────────────────────────────────────────────────────${NC}"
    sleep 0.4
}

# --- Data Stream Divider ---
data_stream() {
    local line=""
    for ((i=0; i<50; i++)); do
        local hex=$(printf '%02X' $((RANDOM % 256)))
        if (( RANDOM % 5 == 0 )); then
            line+="${CYAN_DIM}${hex} ${NC}"
        elif (( RANDOM % 10 == 0 )); then
            line+="${VIOLET}${hex} ${NC}"
        else
            line+="${STEEL_DARK}${hex} ${NC}"
        fi
    done
    echo -e "  ${line}"
}

# --- Pulsing Status Indicator ---
pulse_status() {
    local text="$1"
    local color="$2"
    for ((i=0; i<3; i++)); do
        echo -ne "\r  ${color}${text}${NC}  "
        sleep 0.2
        echo -ne "\r  ${STEEL_DIM}${text}${NC}  "
        sleep 0.2
    done
    echo -ne "\r  ${color}${text}${NC}     "
}

# --- Counting Up Number ---
count_up() {
    local target="$1"
    local label="$2"
    for ((i=0; i<=target; i+=3)); do
        echo -ne "\r  ${GLOW_HALO}◈ ${label}: ${NC}${GLOW_PULSE}${i}%${NC}"
        sleep 0.02
    done
    echo -e "\r  ${GLOW_HALO}◈ ${label}: ${NC}${GLOW_PULSE}${target}%${NC}  ${EMERALD}✓ SYNCED${NC}  "
}

# --- Radar Sweep (small, in corner) ---
radar_sweep() {
    local frames=8
    local cx=3 cy=3
    for ((f=0; f<frames; f++)); do
        local sweep_row=$(( (f * 2) % 7 ))
        local sweep_col=$(( (f * 3) % 7 ))
        local radar=""
        for ((r=0; r<7; r++)); do
            local row=""
            for ((c=0; c<7; c++)); do
                if (( r == 0 || r == 6 || c == 0 || c == 6 )); then
                    row+="${STEEL_DIM}│${NC}"
                elif (( r == 3 && c == 3 )); then
                    row+="${CRIMSON}●${NC}"
                elif (( r == sweep_row && c == sweep_col )); then
                    row+="${GLOW_PULSE}◉${NC}"
                else
                    row+="${STEEL_DARK}·${NC}"
                fi
            done
            radar+="${row}\n"
        done
        echo -ne "\r  ${radar}"
        sleep 0.15
    done
    echo -ne "\r  "
}

# --- Targeting Bracket Lock-On ---
bracket_lock() {
    local label="$1"
    echo -e "  ${GLOW_PULSE}  ┌────────────────────────────────────────────────────────────────────────────┐${NC}"
    echo -e "  ${GLOW_PULSE}  │${NC}  ${STARK}  ${label}${NC}  ${GLOW_PULSE}│${NC}"
    echo -e "  ${GLOW_PULSE}  └────────────────────────────────────────────────────────────────────────────┘${NC}"
    sleep 0.3
}

# ==============================================================================
#  BOOT SEQUENCE // 陽炎流・量子諜報端末 起動
# ==============================================================================
clear
echo -e "${STEEL_DARK}  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐"
echo -e "${STEEL_DARK}  │${NC}  ${STEEL_DIM}[0x0001A4] KERNEL LOAD...${NC}  ${EMERALD}OK${NC}   ${STEEL_DIM}[0x0002F8] NEURAL LINK...${NC}  ${EMERALD}OK${NC}   ${STEEL_DIM}[0x0003C2] CRYPTO...${NC}  ${EMERALD}OK${NC}"
echo -e "${STEEL_DARK}  └─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘${NC}"
sleep 0.3

echo -e "\n  ${STEEL_DIM}[SYS.BOOT // 0x0001A4] INITIALIZING KAGERO NEURAL INTERFACE...${NC}"
sleep 0.3
decrypt_banner "DIRECTIVE // 陽炎流・忍法諜報局 (KAGERO INTELLIGENCE OS v0.2.0)"
sleep 0.3

# Radar + Neural Sync
echo -ne "\n  ${STEEL_DIM}  [RADAR] 電磁波スキャン中...${NC}        "
radar_sweep
count_up 100 "NEURAL SYNC 神経同期"
echo ""
sleep 0.4

# Main Title Card
echo -e "${STEEL}"
echo "  ◢──────────────────────────────────────────────────────────────────────────────────────────────────────◣"
echo -e "  ┃  ${TAG_GLOW} ◈ 陽炎流 KAGERO-RYŪ // 忍法諜報局 ${NC}${STEEL}                       ${HANKO_RED} 極秘 // OMEGA ${NC}${STEEL}     ┃"
echo -e "  ┃  ${STEEL}SYS.CORE / 量子忍法帳アーカイブ  //  UPLINK:${NC} ${EMERALD}◉ ACTIVE [192.168.1.0/24]${NC} ${STEEL}/// ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "${STEEL}       ██╗  ██╗ █████╗  ██████╗ ███████╗██████╗  ██████╗     ◢─────────────────◣"
echo -e "${GLOW_HALO}       ██║ ██╔╝██╔══██╗██╔════╝ ██╔════╝██╔══██╗██╔═══██╗    ┃   陽  炎  流   ┃"
echo -e "${GLOW_CORE}       █████╔╝ ███████║██║  ███╗█████╗  ██████╔╝██║   ██║    ┃   電 脳 秘 伝 書 ┃"
echo -e "${GLOW_HALO}       ██╔═██╗ ██╔══██║██║   ██║██╔══╝  ██╔══██╗██║   ██║    ┃   ${CRIMSON}【 忍 印 】${GLOW_HALO}     ┃"
echo -e "${STEEL}       ██║  ██╗██║  ██║╚██████╔╝███████╗██║  ██║╚██████╔╝    ┃   隠 密 諜 報   ┃"
echo -e "${STEEL_DIM}       ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝ ╚═════╝    ◥─────────────────◤"
echo -e "${STEEL_DIM}                                                            令和8年 // 2026.12.09"
echo -e "${STEEL}"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${GLOW_HALO}術者 / OPERATIVE :${NC} ${STARK}iamrt47${NC} ${STEEL}     ┃  ${GLOW_HALO}階級 / CLEARANCE :${NC} ${GLOW_CORE}中忍 (CHŪNIN-02)${NC} ${STEEL}(•̀ᴗ•́)و ┃"
echo -e "  ┃  ${GLOW_HALO}網域 / SUBNET    :${NC} ${STARK}192.168.1.0/24${NC} ${STEEL}┃  ${GLOW_HALO}流派 / PROTOCOL  :${NC} ${STARK}余白・隠密 (YOHAKU)${NC}     ┃"
echo -e "  ┃  ${GLOW_HALO}電脳 / CYBER     :${NC} ${CYAN}KALI-ROLLING // x86_64${NC} ${STEEL}┃  ${GLOW_HALO}量子 / QUANTUM :${NC} ${VIOLET}SHINOBI-KEY v2.1${NC}     ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
sleep 1.0

# ==============================================================================
#  PANEL 01: MISSION TELEMETRY // 任務完了記録
# ==============================================================================
glitch_transition "SECTOR 01 // 任務識別データ"
type_cmd "kagero scroll add \"ad-attack-chain\" --domain CORP.LOCAL --verify"
telemetry_bar "DECRYPTING KERBEROS & DCSYNC TELEMETRY" "極秘認証情報・攻撃痕跡を復号解析中" 0.012

bracket_lock "SECTOR 01 // 任務識別データ (MISSION TELEMETRY)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}標的任務 / TARGET :${NC} ${GLOW_CORE}ACTIVE DIRECTORY ATTACK CHAIN${NC} ${STEEL}          (ﾉ◕ヮ◕)ﾉ*:･ﾟ✧  ┃"
echo -e "  ┃  ${GLOW_HALO}奥義経路 / VECTOR :${NC} ${STARK}AS-REP Roast ➔ Kerberoast ➔ PtH ➔ DCSync${NC} ${STEEL}          ┃"
echo -e "  ┃  ${GLOW_HALO}巻物保管 / SCROLL :${NC} ${TAG_DARK} ~/ninjutsu/scrolls/01_kage.md ${NC}${STEEL}                    ┃"
echo -e "  ┃  ${GLOW_HALO}試験対応 / EXAM   :${NC} ${STARK}OSCP+ AD Domain (40 PTS // 26% 検証済)${NC} ${STEEL}              ┃"
echo -e "  ┃  ${GLOW_HALO}脅威評価 / IMPACT :${NC} ${HANKO_RED} 制圧完了 // CRITICAL ${NC} ${CRIMSON}▰▰▰▰▰▰▰▰▰▰${STEEL_DIM}▱▱${NC} ${STEEL}     ┃"
echo -e "  ┣────────────────────────────────────────────────────────────────────────────────────────────────────┫"
echo -e "  ┃  ${STEEL_DIM}HASH // SHA256: 9f84c2e1...a703b9d4   WAVEFORM: ▁▂▄▆█▆▄▂▁▂▅█▅▂▁   [VERIFIED]${NC} ${STEEL}  ┃"
echo -e "  ┃  ${STEEL_DIM}TRACE // Kerberos TGS: svc-sql (etype 23) ➔ hashcat -m 13100 ➔ CRACKED${NC} ${STEEL}        ┃"
echo -e "  ┃  ${STEEL_DIM}TRACE // DRSUAPI: shogun ➔ MS-DRSR ➔ KRBTGT + 10 NTLM + 1 MACHINE ACC${NC} ${STEEL}       ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
sleep 1.0

# ==============================================================================
#  PANEL 02: OPERATIVE RANK & SKILL MATRIX // 忍階級・武芸マトリクス
# ==============================================================================
glitch_transition "SECTOR 02 // 忍階級・武芸マトリクス"
type_cmd "kagero scroll status --hud --neural-sync"
telemetry_bar "SYNCHRONIZING NEURAL RANK & EXAM MATRIX" "忍階級・武芸到達度を同期測定中" 0.01

# Neural sync counter
count_up 97 "NEURAL SYNC 神経同期率"
echo ""
sleep 0.3

bracket_lock "SECTOR 02 // 忍階級・武芸マトリクス (SHINOBI MATRIX)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}現在階級 / CURRENT:${NC} ${EMERALD}中忍 (CHŪNIN — INTERMEDIATE OPERATIVE)${NC} ${STEEL}           ┃"
echo -e "  ┃  ${GLOW_HALO}次期階級 / NEXT   :${NC} ${GLOW_CORE}上忍 (JŌNIN — AI INFRA & IOT SPECIALIST)${NC} ${STEEL}         ┃"
echo -e "  ┃  ${GLOW_HALO}修練度   / GAUGE  :${NC} ${STEEL_DIM}▱▱▱${STEEL}▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰▰${GLOW_HALO}▰▰▰▰▰▰${GLOW_CORE}▰▰▰▰${NC} ${STARK}[ 78% ]${NC} (ง •̀_•́)ง ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${EMERALD}[済] 01_下忍${NC} ${STEEL}┃ ${STARK}LINUX, NETWORKING, PYTHON${NC}  ${STEEL}「基礎基盤・修練完了」    (^_^)b   ┃"
echo -e "  ┃  ${EMERALD}[済] 02_中忍${NC} ${STEEL}┃ ${GLOW_CORE}ACTIVE DIRECTORY CHAIN${NC}     ${STEEL}「AD制圧」 ${HANKO_RED} 新規 ${NC}${STEEL}        (☆▽☆)   ┃"
echo -e "  ┃  ${AMBER}[修] 02_中忍${NC} ${STEEL}┃ ${STARK}FINTECH SSRF & GRAPHQL${NC}     ${STEEL}「金融SSRF・認可回避」  (•̀_•́)    ┃"
echo -e "  ┃  ${STEEL_DIM}[未] 03_上忍${NC} ${STEEL}┃ ${CYAN}AI INFRA & IOT PROTOCOL${NC}    ${STEEL}「AI・IoT上級奥義」     ( -_-)   ┃"
echo -e "  ┃  ${STEEL_DIM}[未] 04_忍頭${NC} ${STEEL}┃ ${MAGENTA}RED TEAM OPS & AGENTIC C2${NC}  ${STEEL}「自律エージェント運用」(ノಠ益ಠ)ノ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
sleep 1.0

# ==============================================================================
#  PANEL 03: THREAT ASSESSMENT // 脅威評価
# ==============================================================================
glitch_transition "SECTOR 03 // 脅威評価 (THREAT ASSESSMENT)"
type_cmd "kagero threat assess --domain kagero.local --blue-team"
telemetry_bar "ANALYZING BLUE TEAM DETECTION COVERAGE" "ブルーチーム検知網を分析中" 0.012

bracket_lock "SECTOR 03 // 脅威評価 (THREAT ASSESSMENT)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}検知率 / DETECT :${NC} ${EMERALD}4/4 ATTACKS CAUGHT${NC} ${STEEL}  ${TAG_OK} BLUE TEAM ACTIVE ${NC} (◕‿◕)   ┃"
echo -e "  ┃  ${GLOW_HALO}MTTD / 検知時間  :${NC} ${STARK}< 5 seconds${NC} ${STEEL}        ${GLOW_HALO}MTTR / 対応時間  :${NC} ${STARK}< 10 seconds${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}強化 / HARDEN   :${NC} ${EMERALD}6 CONTROLS APPLIED${NC} ${STEEL}  ${GLOW_HALO}再攻撃 / RETRY  :${NC} ${CRIMSON}0/4 SUCCESS${NC}   ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${STEEL_DIM}  [1] LAPS Deployed          ${EMERALD}✓${NC}  ${STEEL_DIM}  [4] Admin Shares Restricted   ${EMERALD}✓${NC}${STEEL}  ┃"
echo -e "  ┃  ${STEEL_DIM}  [2] RC4 Disabled (AES-only) ${EMERALD}✓${NC}  ${STEEL_DIM}  [5] SMB Signing Enforced      ${EMERALD}✓${NC}${STEEL}  ┃"
echo -e "  ┃  ${STEEL_DIM}  [3] KRBTGT Rotated ×2       ${EMERALD}✓${NC}  ${STEEL_DIM}  [6] SIEM Alert on 4662      ${EMERALD}✓${NC}${STEEL}  ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
sleep 1.0

# ==============================================================================
#  PANEL 04: LINEAGE INHERITANCE // 継承の書
# ==============================================================================
glitch_transition "SECTOR 04 // 継承の書 (LINEAGE PROTOCOL)"
type_cmd "kagero scroll inherit --export 継承.md --quantum-seal"
telemetry_bar "COMPILING QUANTUM HIDEN (秘伝) LINEAGE SCROLL" "継承の書 (継承.md) を量子錬成中" 0.015

bracket_lock "SECTOR 04 // 継承の書 (LINEAGE: 継承.md)"

echo -e "${STEEL}"
echo -e "  ┃  ${TAG_GLOW} EN ${NC} ${STARK}\"To the next shinobi: AD domain takeover is sealed. Claim the scroll.\"${NC} ${STEEL}┃"
echo -e "  ┃  ${TAG_GLOW} JP ${NC} ${GLOW_CORE}「次の忍へ：ADドメイン掌握の秘伝は記した。この巻物を引き継げ。」${NC} ${STEEL}   ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${AMBER}◈ 次期任務 // NEXT:${NC} ${STARK}PROJECT 01 — 金融インフラ SSRF/GRAPHQL${NC} ${STEEL}      ＼(＾O＾)／ ┃"
echo -e "  ┃  ${AMBER}◈ 次期認証 // CERT:${NC} ${STARK}Pentest+ V3 (16 weeks) ➔ OSCP+ (15 weeks)${NC} ${STEEL}   ( ͡° ͜ʖ ͡°) ┃"
echo -e "  ┃  ${AMBER}◈ 最終目標 // END :${NC} ${VIOLET}師匠 (SENSEI) — 継承.md 完成・次代へ${NC} ${STEEL}         (´｡• ᵕ •｡`) ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
sleep 0.8

# ==============================================================================
#  SHUTDOWN // 陽炎流・量子諜報端末 終了
# ==============================================================================
echo ""
glitch_transition "SYSTEM STANDBY // 待機モード"

echo -e "\n  ${STEEL_DIM}  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐"
echo -e "  ${STEEL_DIM}  │${NC}"
echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  忍道を極めよ${NC} ${STEEL_DIM}(Master the way of the cyber ninja)${NC}                    ${HANKO_RED}【 陽炎 】${NC}  ${STEEL_DIM}│${NC}"
echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  本丸を守れ${NC}   ${STEEL_DIM}(Defend the HQ)${NC}                                    ${CYAN}【 余白 】${NC}  ${STEEL_DIM}│${NC}"
echo -e "  ${STEEL_DIM}  │${NC}"
echo -e "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  陽炎流 KAGERO-RYŪ v0.2.0 ── iamrt47 ── 令和8年12月9日 ── 電脳忍者OS${NC}  (◕‿◕)ﾉ  ${STEEL_DIM}│${NC}"
echo -e "  ${STEEL_DIM}  │${NC}"
echo -e "  ${STEEL_DIM}  └─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘${NC}"
echo ""
sleep 2
echo -e "  ${STEEL_DIM}  [SYS.STANDBY] Neural link maintained. Awaiting next directive...${NC}"
echo -e "  ${STEEL_DIM}  [SYS.STANDBY] 神経リンク維持中。次の指令を待機...${NC}  (◕‿◕)zzz${NC}"
echo ""
read -n 1
clear   

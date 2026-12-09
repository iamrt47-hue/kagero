#!/usr/bin/env bash
# ==============================================================================
#  陽炎流 (KAGERO-RYŪ) OS v0.3.0 — MASTER DEMO
#  Full showcase: Boot → Neural Sync → Scrolls → Red Team → Blue Team → Lineage
#  ~3 minutes. For IG Reels / YouTube.
# ==============================================================================

# --- 24-bit Palette ---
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
EMERALD='\033[38;2;64;168;118m'
VIOLET='\033[38;2;160;100;220m'
CYAN='\033[38;2;80;220;230m'
CYAN_DIM='\033[38;2;40;120;130m'
MAGENTA='\033[38;2;220;80;180m'
HANKO_RED='\033[48;2;128;20;30;1;38;2;235;220;222m'
TAG_GLOW='\033[48;2;24;46;64;1;38;2;135;190;228m'
TAG_DARK='\033[48;2;18;28;38;38;2;96;140;174m'
TAG_OK='\033[48;2;16;48;32;1;38;2;100;230;160m'
TAG_ALERT='\033[48;2;60;16;20;1;38;2;240;80;80m'
NC='\033[0m'

pause() { sleep "$1"; }

# --- Glitch Transition ---
glitch_transition() {
    local msg="$1"
    echo -e "\n  ${STEEL_DIM}  ─────────────────────────────────────────────────────────────────────────────────────────${NC}"
    for ((f=0; f<3; f++)); do
        local line=""
        for ((i=0; i<60; i++)); do
            if (( RANDOM % 4 == 0 )); then line+="${CRIMSON_DIM}▓${NC}"
            elif (( RANDOM % 7 == 0 )); then line+="${VIOLET}░${NC}"
            else line+="${STEEL_DARK}─${NC}"; fi
        done
        echo -ne "\r  ${line}"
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
        if (( RANDOM % 5 == 0 )); then line+="${CYAN_DIM}${hex} ${NC}"
        elif (( RANDOM % 10 == 0 )); then line+="${VIOLET}${hex} ${NC}"
        else line+="${STEEL_DARK}${hex} ${NC}"; fi
    done
    echo -e "  ${line}"
}

# --- Telemetry Bar ---
telemetry_bar() {
    local label_en="$1" label_jp="$2" speed="$3"
    echo -e "  ${GLOW_HALO}◈ ${STARK}${label_en}${NC} ${STEEL}// 「${label_jp}」${NC}"
    echo -ne "  ${STEEL}┃ ${NC}"
    for ((i=1; i<=32; i++)); do
        if [ $i -le 12 ]; then echo -ne "${STEEL_DIM}▰${NC}"
        elif [ $i -le 20 ]; then echo -ne "${STEEL}▰${NC}"
        elif [ $i -le 26 ]; then echo -ne "${GLOW_HALO}▰${NC}"
        elif [ $i -le 30 ]; then echo -ne "${GLOW_CORE}▰${NC}"
        else echo -ne "${GLOW_PULSE}▰${NC}"; fi
        sleep "$speed"
    done
    echo -e " ${STEEL}┃${NC} ${TAG_OK} 完了 ${NC} ${TAG_GLOW} 100% LOCKED ${NC} (•̀ᴗ•́)و\n"
}

# --- Bracket Lock ---
bracket_lock() {
    local label="$1"
    echo -e "  ${GLOW_PULSE}  ┌────────────────────────────────────────────────────────────────────────────┐${NC}"
    echo -e "  ${GLOW_PULSE}  │${NC}  ${STARK}  ${label}${NC}  ${GLOW_PULSE}│${NC}"
    echo -e "  ${GLOW_PULSE}  └────────────────────────────────────────────────────────────────────────────┘${NC}"
    sleep 0.3
}

# --- Type Command ---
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

# --- Radar Sweep ---
radar_sweep() {
    local frames=8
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

# --- ENHANCED NEURAL SYNC SEQUENCE ---
neural_sync_full() {
    echo ""
    echo -e "  ${STEEL_DIM}  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐"
    echo -e "  ${STEEL_DIM}  │${NC}"

    # Stage 1: Synapse Link
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  [STAGE 1/4]${NC} ${STARK}SYNAPSE LINK 神経接続${NC} ${STEEL_DIM}───────────────────────────────────────────────────────────────┐${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 40 ]; then echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.015
    done
    echo -e " ${STEEL_DIM}│${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 12 ]; then echo -ne "${STEEL}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.02
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [30%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 24 ]; then echo -ne "${GLOW_HALO}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.015
    done
    echo -e " ${STEEL_DIM}│${NC} ${EMERALD}  [60%] SYNAPSE LOCKED${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        echo -ne "${GLOW_HALO}▰${NC}"
        sleep 0.01
    done
    echo -e " ${STEEL_DIM}│${NC} ${EMERALD}  [100%] ✓${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}"
    sleep 0.3

    # Stage 2: Cognitive Mapping
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  [STAGE 2/4]${NC} ${STARK}COGNITIVE MAPPING 認知マッピング${NC} ${STEEL_DIM}─────────────────────────────────────────────────────┐${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 16 ]; then echo -ne "${STEEL}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.018
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [40%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 28 ]; then echo -ne "${GLOW_HALO}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.015
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [70%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        echo -ne "${GLOW_CORE}▰${NC}"
        sleep 0.01
    done
    echo -e " ${STEEL_DIM}│${NC} ${EMERALD}  [100%] ✓ MAP COMPLETE${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}"
    sleep 0.3

    # Stage 3: Pattern Recognition
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  [STAGE 3/4]${NC} ${STARK}PATTERN RECOGNITION パターン認識${NC} ${STEEL_DIM}─────────────────────────────────────────────────────┐${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 20 ]; then echo -ne "${GLOW_HALO}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.015
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [50%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 32 ]; then echo -ne "${GLOW_CORE}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.012
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [80%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        echo -ne "${GLOW_PULSE}▰${NC}"
        sleep 0.008
    done
    echo -e " ${STEEL_DIM}│${NC} ${EMERALD}  [100%] ✓ PATTERNS LOCKED${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}"
    sleep 0.3

    # Stage 4: Full Neural Sync
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_HALO}  [STAGE 4/4]${NC} ${STARK}FULL NEURAL SYNC 完全神経同期${NC} ${STEEL_DIM}─────────────────────────────────────────────────────────┐${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 10 ]; then echo -ne "${GLOW_HALO}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.02
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [25%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 20 ]; then echo -ne "${GLOW_CORE}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.018
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [50%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        if [ $i -le 30 ]; then echo -ne "${GLOW_PULSE}▰${NC}"
        else echo -ne "${STEEL_DIM}▱${NC}"; fi
        sleep 0.015
    done
    echo -e " ${STEEL_DIM}│${NC} ${STEEL_DIM}  [75%]${NC}"
    echo -ne "  ${STEEL_DIM}  │${NC}  ${STEEL_DIM}  │${NC} "
    for ((i=1; i<=40; i++)); do
        echo -ne "${GLOW_PULSE}▰${NC}"
        sleep 0.01
    done
    echo -e " ${STEEL_DIM}│${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}"

    # Final confirmation with hanko
    echo -e "  ${STEEL_DIM}  │${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_PULSE}  ╔═══════════════════════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_PULSE}  ║${NC}  ${STARK}  ◈ NEURAL SYNC COMPLETE 神経同期完了${NC}  ${GLOW_PULSE}${EMERALD}100%${NC}  ${HANKO_RED}【 同期 】${NC}  ${GLOW_PULSE}║${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_PULSE}  ║${NC}  ${GLOW_HALO}  Synapse: LOCKED │ Cognition: MAPPED │ Patterns: LOCKED │ Sync: FULL${NC}  ${GLOW_PULSE}║${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}  ${GLOW_PULSE}  ╚═══════════════════════════════════════════════════════════════════════════════════════════╝${NC}"
    echo -e "  ${STEEL_DIM}  │${NC}"
    echo -e "  ${STEEL_DIM}  └─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘"
    echo ""
    sleep 1.0
}

# ==============================================================================
#  BOOT SEQUENCE
# ==============================================================================
clear
echo -e "${STEEL_DARK}  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐"
echo -e "${STEEL_DARK}  │${NC}  ${STEEL_DIM}[0x0001A4] KERNEL LOAD...${NC}  ${EMERALD}OK${NC}   ${STEEL_DIM}[0x0002F8] NEURAL LINK...${NC}  ${EMERALD}OK${NC}   ${STEEL_DIM}[0x0003C2] CRYPTO...${NC}  ${EMERALD}OK${NC}"
echo -e "${STEEL_DARK}  └─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘${NC}"
sleep 0.3

echo -e "\n  ${STEEL_DIM}[SYS.BOOT // 0x0001A4] INITIALIZING KAGERO NEURAL INTERFACE...${NC}"
sleep 0.3

# Title Card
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
echo -e "  ┃  ${GLOW_HALO}術者 / OPERATIVE :${NC} ${STARK}iamrt47${NC} ${STEEL}     ┃  ${GLOW_HALO}階級 / CLEARANCE :${NC} ${GLOW_CORE}下忍 (SHIMO-01)${NC} ${STEEL}(◕‿◕) ┃"
echo -e "  ┃  ${GLOW_HALO}網域 / SUBNET    :${NC} ${STARK}192.168.1.0/24${NC} ${STEEL}┃  ${GLOW_HALO}流派 / PROTOCOL  :${NC} ${STARK}余白・隠密 (YOHAKU)${NC}     ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
sleep 1.0

# ==============================================================================
#  NEURAL SYNC (ENHANCED — 4 STAGES)
# ==============================================================================
glitch_transition "NEURAL INTERFACE // 神経インターフェース 起動"
echo -ne "  ${STEEL_DIM}  [RADAR] 電磁波スキャン中...${NC}        "
radar_sweep
echo ""
neural_sync_full

# ==============================================================================
#  SECTOR 01: SCROLLS // 巻物展開
# ==============================================================================
glitch_transition "SECTOR 01 // 巻物展開 (SCROLL ARCHIVE)"
type_cmd "kagero scroll list --all --verify-integrity"
telemetry_bar "UNROLLING 5 SCROLLS FROM QUANTUM ARCHIVE" "量子アーカイブから5巻の巻物を展開中" 0.012
pause 0.3

# Scroll 01
bracket_lock "巻01 ── 影 KAGE ── SHADOW PROTOCOL (◕‿◕)"
echo -e "${STEEL}  ┃  ${GLOW_HALO}SKILLS:${NC} ${EMERALD}Kerberoast ✓${NC} ${STEEL}│${NC} ${EMERALD}DCSync ✓${NC} ${STEEL}│${NC} ${EMERALD}PtH ✓${NC} ${STEEL}│${NC} ${AMBER}Stealth Kerb ⬜${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}PRINCIPLE:${NC} ${GLOW_CORE}「光を消すのではない。光が届かない場所に立つのだ。」${NC} ${STEEL}        ┃"
echo -e "  ┃  ${GLOW_HALO}EN:${NC} ${STARK}You don't turn off the lights. You stand where the light doesn't reach.${NC} ${STEEL}┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
data_stream
pause 1.5

# Scroll 02
bracket_lock "巻02 ── 忍足 SHINOBI-ASHI ── LATERAL PROTOCOL (⌐■_■)"
echo -e "${STEEL}  ┃  ${GLOW_HALO}SKILLS:${NC} ${EMERALD}SMB Lateral ✓${NC} ${STEEL}│${NC} ${AMBER}WinRM ⬜${NC} ${STEEL}│${NC} ${AMBER}Delegation ⬜${NC} ${STEEL}│${NC} ${AMBER}AS-REP ⬜${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}PRINCIPLE:${NC} ${GLOW_CORE}「忍足は速さではない。音の不在である。」${NC} ${STEEL}                          ┃"
echo -e "  ┃  ${GLOW_HALO}EN:${NC} ${STARK}Footwork is not speed. It's the absence of a sound.${NC} ${STEEL}                         ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
data_stream
pause 1.5

# Scroll 03
bracket_lock "巻03 ── 変身 HENSHO ── DISGUISE PROTOCOL (╹◡╹)♡"
echo -e "${STEEL}  ┃  ${GLOW_HALO}SKILLS:${NC} ${AMBER}LOLBin ⬜${NC} ${STEEL}│${NC} ${AMBER}PS Obfuscation ⬜${NC} ${STEEL}│${NC} ${AMBER}GPO Disguise ⬜${NC} ${STEEL}│${NC} ${AMBER}USB Ducky ⬜${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}PRINCIPLE:${NC} ${GLOW_CORE}「見えないのではない。ただ、想定内である。」${NC} ${STEEL}                    ┃"
echo -e "  ┃  ${GLOW_HALO}EN:${NC} ${STARK}You are not invisible. You are expected.${NC} ${STEEL}                                 ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
data_stream
pause 1.5

# Scroll 04
bracket_lock "巻04 ── 毒 DOKU ── PERSISTENCE PROTOCOL (・ω・)ノ"
echo -e "${STEEL}  ┃  ${GLOW_HALO}SKILLS:${NC} ${AMBER}Golden Ticket ⬜${NC} ${STEEL}│${NC} ${AMBER}KRBTGT Rotation ⬜${NC} ${STEEL}│${NC} ${AMBER}DNS Tunnel ⬜${NC} ${STEEL}│${NC} ${VIOLET}AI Agent C2 ⬜${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}PRINCIPLE:${NC} ${GLOW_CORE}「毒は殺さない。待つのだ。」${NC} ${STEEL}                                  ┃"
echo -e "  ┃  ${GLOW_HALO}EN:${NC} ${STARK}The poison doesn't kill. It waits.${NC} ${STEEL}                                       ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
data_stream
pause 1.5

# Scroll 05
bracket_lock "巻05 ── 月 TSUKI ── PATIENCE PROTOCOL (´｡•ᵕ•｡`)"
echo -e "${STEEL}  ┃  ${GLOW_HALO}SKILLS:${NC} ${AMBER}AS-REP Roast ⬜${NC} ${STEEL}│${NC} ${AMBER}BloodHound ⬜${NC} ${STEEL}│${NC} ${AMBER}EDR Evasion ⬜${NC} ${STEEL}│${NC} ${AMBER}Task Harvest ⬜${NC}  ┃"
echo -e "  ┃  ${GLOW_HALO}PRINCIPLE:${NC} ${GLOW_CORE}「月は追わない。ただ昇るのだ。」${NC} ${STEEL}                              ┃"
echo -e "  ┃  ${GLOW_HALO}EN:${NC} ${STARK}The moon doesn't chase. It simply rises.${NC} ${STEEL}                               ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
data_stream
pause 1.5

# ==============================================================================
#  SECTOR 02: RED TEAM // 攻撃実行
# ==============================================================================
glitch_transition "SECTOR 02 // 攻撃実行 (RED TEAM: AD ATTACK CHAIN)"
type_cmd "kagero mission ad-chain --target kagero.local --operator shimo-01"
telemetry_bar "EXECUTING AD ATTACK CHAIN // 4 PHASES" "AD攻撃チェーン実行中 // 4フェーズ" 0.01

# Phase 1
echo -e "\n  ${TAG_GLOW} PHASE 01 ${NC} ${GLOW_PULSE}偵察 RECON${NC} ${STEEL}───────────────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> impacket-GetUserSPNs kagero.local/guest-01 -request${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> impacket-lookupsid kagero.local/guest-01@192.168.1.104${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${EMERALD}✓${NC} 1 SPN found: ${AMBER}MSSQLSvc/DC01.kagero.local:1433${NC} (svc-sql)"
echo -e "  ${STEEL}  ┃  ${EMERALD}✓${NC} 8 users enumerated │ 4 shares accessible"
echo -e "  ${STEEL}  ┃  ${GLOW_CORE}⚡ Target locked: svc-sql (上忍 tier)${NC}  (◕‿◕✿)"
data_stream
pause 1.0

# Phase 2
echo -e "\n  ${TAG_GLOW} PHASE 02 ${NC} ${GLOW_PULSE}Kerberoast 下忍→上忍${NC} ${STEEL}──────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> impacket-GetUserSPNs ... -request${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> KDC issued TGS for svc-sql (etype 23)${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> hashcat -m 13100 ticket.hash rockyou.txt${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ CRACKED: SvcSql!Kagero1${NC}"
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ svc-sql credentials recovered${NC}"
echo -e "  ${STEEL}  ┃  ${MAGENTA}⬆ RANK UP: 下忍 → 上忍${NC}  (╹◡╹)♡"
data_stream
pause 1.0

# Phase 3
echo -e "\n  ${TAG_GLOW} PHASE 03 ${NC} ${GLOW_PULSE}DCSync 上忍→忍頭${NC} ${STEEL}────────────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> impacket-secretsdump kagero.local/shogun@192.168.1.104${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> Using DRSUAPI (MS-DRSR) — DC thinks we're another DC${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ 10 NTLM hashes dumped${NC}"
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ KRBTGT hash acquired${NC} ${CRIMSON}(master key)${NC}"
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ Machine account hash + all AES/DES keys${NC}"
echo -e "  ${STEEL}  ┃  ${CRIMSON}⚠ FULL DOMAIN COMPROMISE${NC}"
echo -e "  ${STEEL}  ┃  ${MAGENTA}⬆ RANK UP: 上忍 → 忍頭${NC}  (⌐■_■)"
data_stream
pause 1.0

# Phase 4
echo -e "\n  ${TAG_GLOW} PHASE 04 ${NC} ${GLOW_PULSE}Pass-the-Hash 忍頭→DC${NC} ${STEEL}────────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> impacket-psexec kagero.local/shogun@192.168.1.104 whoami${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}> Connecting to ADMIN\$ share... Creating service... Executing...${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ kagero\\shogun${NC} ${STEEL}(NT Authority\\SYSTEM on DC01)${NC}"
echo -e "  ${STEEL}  ┃  ${EMERALD}✓ Full remote code execution on Domain Controller${NC}"
echo -e "  ${STEEL}  ┃  ${CRIMSON}⚠ MISSION COMPLETE 任務完了${NC}  (ノ◕ヮ◕)ノ*:･ﾟ✧"
data_stream
pause 1.5

# ==============================================================================
#  SECTOR 03: BLUE TEAM // 本丸防衛
# ==============================================================================
glitch_transition "SECTOR 03 // 本丸防衛 (BLUE TEAM: AD HARDENING)"
type_cmd "kagero blue-team detect --domain kagero.local --siem kagero-ad-rules"
telemetry_bar "ANALYZING BLUE TEAM DETECTION COVERAGE" "ブルーチーム検知網を分析中" 0.012
pause 0.3

echo -e "\n  ${TAG_ALERT} ⚠ ALERT ${NC} ${CRIMSON}Kerberoast Detected — Event 4769${NC} ${STEEL}──────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}Target:${NC} svc-sql │ ${GLOW_HALO}Flag:${NC} RC4 (0x17) = crackable │ ${GLOW_HALO}Source:${NC} guest-01"
echo -e "  ${STEEL}  ┃  ${EMERALD}ACTION:${NC} Auto-quarantined. Ticket revoked.${NC}  (◕‿◕)"
pause 0.8

echo -e "\n  ${TAG_ALERT} ⚠ ALERT ${NC} ${CRIMSON}DCSync Detected — Event 4662${NC} ${STEEL}───────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}Source:${NC} shogun @ 192.168.1.XXX (non-DC!) │ ${GLOW_HALO}Flag:${NC} Replication from non-DC IP"
echo -e "  ${STEEL}  ┃  ${EMERALD}ACTION:${NC} Account locked. KRBTGT rotation queued.${NC}  ( ͡° ͜ʖ ͡°)"
pause 0.8

echo -e "\n  ${TAG_ALERT} ⚠ ALERT ${NC} ${CRIMSON}PsService Detected — Event 7045${NC} ${STEEL}─────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${GLOW_HALO}Service:${NC} PSEXESVC │ ${GLOW_HALO}Source:${NC} shogun via ADMIN\$"
echo -e "  ${STEEL}  ┃  ${EMERALD}ACTION:${NC} Service killed. Binary removed. Host isolated.${NC}  (⌐■_■)"
pause 0.8

echo -e "\n  ${TAG_GLOW} HARDENING ${NC} ${GLOW_PULSE}強化中${NC} ${STEEL}──────────────────────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${EMERALD}[1/6]${NC} LAPS deployed — local admin passwords randomized"
pause 0.4
echo -e "  ${STEEL}  ┃  ${EMERALD}[2/6]${NC} Service accounts → AES-only (RC4 disabled)"
pause 0.4
echo -e "  ${STEEL}  ┃  ${EMERALD}[3/6]${NC} KRBTGT rotated ×2 (prevents golden ticket)"
pause 0.4
echo -e "  ${STEEL}  ┃  ${EMERALD}[4/6]${NC} GPO: Admin shares (ADMIN\$, C\$) restricted"
pause 0.4
echo -e "  ${STEEL}  ┃  ${EMERALD}[5/6]${NC} GPO: SMB signing enforced (no NTLM relay)"
pause 0.4
echo -e "  ${STEEL}  ┃  ${EMERALD}[6/6]${NC} SIEM: Alert on 4662 from non-DC sources"
pause 0.4
echo -e "  ${STEEL}  ┃  ${TAG_OK} ALL CONTROLS APPLIED ${NC} ✓"
data_stream
pause 1.0

echo -e "\n  ${TAG_GLOW} VERIFY ${NC} ${GLOW_PULSE}再攻撃テスト${NC} ${STEEL}────────────────────────────────────────────────────${NC}"
echo -e "  ${STEEL}  ┃  ${CRIMSON}✗${NC} Kerberoast: ${STEEL_DIM}RC4 disabled. AES ticket not crackable.${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${CRIMSON}✗${NC} DCSync:     ${STEEL_DIM}Account locked. Replication denied.${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${CRIMSON}✗${NC} psexec:     ${STEEL_DIM}Admin shares restricted. No access.${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${CRIMSON}✗${NC} PtH:        ${STEEL_DIM}LAPS active. Hash invalid on target.${NC}"
pause 0.5
echo -e "  ${STEEL}  ┃  ${TAG_OK} 0/4 attacks succeeded. Domain secured. ${NC} ${EMERALD}本丸防衛完了${NC} (◕‿◕)ﾉ"
data_stream
pause 1.5

# ==============================================================================
#  SECTOR 04: RANK & LINEAGE // 階級・継承
# ==============================================================================
glitch_transition "SECTOR 04 // 階級・継承 (RANK & LINEAGE)"
type_cmd "kagero rank --full --inheritance-check"
telemetry_bar "COMPILING LINEAGE SCROLL // 継承.md" "継承の書を量子錬成中" 0.015
pause 0.3

bracket_lock "SECTOR 04 // 忍階級・継承 (RANK & LINEAGE PROTOCOL)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}現在 / CURRENT:${NC} ${EMERALD}下忍 (SHIMO)${NC} ${STEEL}─────────────────────────────────────────────────────┃"
echo -e "  ┃  ${GLOW_HALO}次期 / NEXT   :${NC} ${GLOW_CORE}中忍 (CHŪNIN)${NC} ${STEEL}── Pentest+ + 15 missions ──────────────────────┃"
echo -e "  ┃  ${GLOW_HALO}最終 / END    :${NC} ${VIOLET}師匠 (SENSEI)${NC} ${STEEL}── 継承.md 完成・次代へ ──────────────────────────┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${EMERALD}[済]${NC} AD Attack Chain (Kerberoast + DCSync + PtH)  ${HANKO_RED} 新規 ${NC}${STEEL}    (☆▽☆)   ┃"
echo -e "  ┃  ${EMERALD}[済]${NC} Kagero v0.1.0 Built + Demos + Scrolls                          (^_^)b   ┃"
echo -e "  ┃  ${AMBER}[修]${NC} Fintech SSRF/GraphQL (Project 01)                                 (•̀_•́)    ┃"
echo -e "  ┃  ${STEEL_DIM}[未]${NC} AI Infra Pentest (Project 02)                                     ( -_-)   ┃"
echo -e "  ┃  ${STEEL_DIM}[未]${NC} IoT/Protocol Exploit (Project 03)                                 ( -_-)   ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${TAG_GLOW} EN ${NC} ${STARK}\"To the next shinobi: the scroll is yours. Master the way.\"${NC} ${STEEL}     ┃"
echo -e "  ┃  ${TAG_GLOW} JP ${NC} ${GLOW_CORE}「次の忍へ：巻物はあなたのものだ。忍道を極めよ。」${NC} ${STEEL}              ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
pause 1.5

# ==============================================================================
#  SECTOR 05: MASTER RANKING // 達人格付け
# ==============================================================================
glitch_transition "SECTOR 05 // 達人格付け (MASTER RANKING & GLOBAL POSITION)"
type_cmd "kagero master rank --global --certs --playbook-index"
telemetry_bar "CALIBRATING GLOBAL OPERATIVE INDEX" "全球忍格付け・認証・武芸索引を較正中" 0.01
pause 0.3

bracket_lock "SECTOR 05 // 達人格付け (MASTER RANKING: GLOBAL OPERATIVE INDEX)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}格付け / GLOBAL RANK${NC} ${STEEL}────────────────────────────────────────────────────────┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 01${NC} ${STEEL}Script Kiddie         ${STEEL_DIM}「ツールを使う者」${NC}        ${STEEL_DIM}▰${NC}${STEEL_DIM}──────────────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 02${NC} ${STEEL}Junior Pentester        ${STEEL_DIM}「プレイブックを読む者」${NC}    ${STEEL_DIM}▰▰${NC}${STEEL_DIM}──────────────────${NC}  ┃"
echo -e "  ┃  ${EMERALD}  LVL 03${NC} ${GLOW_CORE}◉ YOU: 下忍 (SHIMO)${NC}   ${STEEL}「独立して偵察→報告」${NC}    ${EMERALD}▰▰▰${NC}${STEEL_DIM}─────────────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 04${NC} ${STEEL}中忍 (CHŪNIN)           ${STEEL_DIM}「単独エンゲージメント」${NC}   ${STEEL_DIM}▰▰▰▰${NC}${STEEL_DIM}────────────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 05${NC} ${STEEL}上忍 (JŌNIN)            ${STEEL_DIM}「OSCP+・攻撃経路設計」${NC}   ${STEEL_DIM}▰▰▰▰▰${NC}${STEEL_DIM}───────────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 06${NC} ${STEEL}忍頭 (SHITŌ)            ${STEEL_DIM}「レッドチーム統括」${NC}       ${STEEL_DIM}▰▰▰▰▰▰${NC}${STEEL_DIM}──────────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 07${NC} ${STEEL}Elite Red Teamer        ${STEEL_DIM}「CRTO・ゼロデイ寄与」${NC}     ${STEEL_DIM}▰▰▰▰▰▰▰${NC}${STEEL_DIM}───────────${NC}  ┃"
echo -e "  ┃  ${STEEL_DIM}  LVL 08${NC} ${STEEL}World-Class (CTF/1DAY)  ${STEEL_DIM}「CTF世界王者・APT研究」${NC}  ${STEEL_DIM}▰▰▰▰▰▰▰▰${NC}${STEEL_DIM}──────────${NC}  ┃"
echo -e "  ┃  ${VIOLET}  LVL 09${NC} ${VIOLET}師匠 (SENSEI)           ${STEEL}「次代を育てる者・継承」${NC}   ${VIOLET}▰▰▰▰▰▰▰▰▰${NC}${STEEL_DIM}───${NC}  ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${STEEL_DIM}  REF: LVL 08 = CTF World Championship / 1DAY / APT29 researcher${NC} ${STEEL}              ┃"
echo -e "  ┃  ${STEEL_DIM}  REF: LVL 07 = CrowdStrike/Mandiant Elite / Bug Bounty Hall of Fame${NC} ${STEEL}         ┃"
echo -e "  ┃  ${STEEL_DIM}  REF: LVL 09 = You build the system that outlives you. 余白.${NC} ${STEEL}                ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
pause 1.5

# --- Cert Matrix ---
glitch_transition "CERT MATRIX // 認証マトリクス"
pause 0.3

bracket_lock "CERT MATRIX // 認証マトリクス (CREDENTIAL VERIFICATION)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}認証 / CERT${NC} ${STEEL}│${NC} ${GLOW_HALO}ランクゲート${NC} ${STEEL}│${NC} ${GLOW_HALO}状態 / STATUS${NC} ${STEEL}│${NC} ${GLOW_HALO}目標 / TARGET${NC} ${STEEL}│${NC} ${GLOW_HALO}備考 / NOTE${NC} ${STEEL}┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${STARK}Pentest+ V3${NC} ${STEEL}│${NC} ${EMERALD}中忍ゲート${NC} ${STEEL}   │${NC} ${AMBER}◉ IN PROGRESS${NC} ${STEEL}│${NC} ${STARK}16 weeks${NC} ${STEEL}   │${NC} ${STEEL_DIM}AI/ML + Cloud${NC} ${STEEL}┃"
echo -e "  ┃  ${STARK}OSCP+${NC} ${STEEL}        │${NC} ${GLOW_CORE}上忍ゲート${NC} ${STEEL}   │${NC} ${AMBER}◉ IN PROGRESS${NC} ${STEEL}│${NC} ${STARK}15 weeks${NC} ${STEEL}   │${NC} ${STEEL_DIM}AD 40pts${NC} ${STEEL}     ┃"
echo -e "  ┃  ${STARK}OSAI${NC} ${STEEL}         │${NC} ${VIOLET}忍頭ゲート${NC} ${STEEL}   │${NC} ${STEEL_DIM}⬜ NOT STARTED${NC} ${STEEL}│${NC} ${STARK}After OSCP+${NC} ${STEEL}│${NC} ${STEEL_DIM}AI Red Team${NC} ${STEEL}  ┃"
echo -e "  ┃  ${STARK}GOAA${NC} ${STEEL}         │${NC} ${VIOLET}忍頭ゲート${NC} ${STEEL}   │${NC} ${STEEL_DIM}⬜ NOT STARTED${NC} ${STEEL}│${NC} ${STARK}After OSAI${NC} ${STEEL} │${NC} ${STEEL_DIM}AI Offensive${NC} ${STEEL} ┃"
echo -e "  ┃  ${STARK}CRTO${NC} ${STEEL}         │${NC} ${MAGENTA}忍頭(選)${NC} ${STEEL}   │${NC} ${STEEL_DIM}⬜ NOT STARTED${NC} ${STEEL}│${NC} ${STARK}2-3 yrs${NC} ${STEEL}    │${NC} ${STEEL_DIM}Red Team Ops${NC} ${STEEL} ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
pause 1.5

# --- Playbook Index ---
glitch_transition "PLAYBOOK INDEX // 武芸索引"
pause 0.3

bracket_lock "PLAYBOOK INDEX // 武芸索引 (COMMAND REFERENCE BY PROJECT)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}プロジェクト / PROJECT${NC} ${STEEL}│${NC} ${GLOW_HALO}プレイブック / COMMAND${NC} ${STEEL}│${NC} ${GLOW_HALO}ステータス${NC} ${STEEL}│${NC} ${GLOW_HALO}経路 / PATH${NC} ${STEEL}┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${GLOW_CORE}AD Attack Chain${NC} ${STEEL}       │${NC} ${STARK}impacket-GetUserSPNs -request${NC} ${STEEL}│${NC} ${EMERALD}✅ DONE${NC} ${STEEL}│${NC} ${STEEL_DIM}~/projects/ad-attack-chain/PLAYBOOK.md${NC} ${STEEL}┃"
echo -e "  ┃  ${GLOW_CORE}  └ Kerberoast${NC} ${STEEL}         │${NC} ${STARK}hashcat -m 13100${NC} ${STEEL}              │${NC} ${EMERALD}✅ DONE${NC} ${STEEL}│${NC} ${STEEL_DIM}kerberoast/ticket.hash${NC} ${STEEL}          ┃"
echo -e "  ┃  ${GLOW_CORE}  └ DCSync${NC} ${STEEL}             │${NC} ${STARK}impacket-secretsdump${NC} ${STEEL}           │${NC} ${EMERALD}✅ DONE${NC} ${STEEL}│${NC} ${STEEL_DIM}dcsync/secretsdump.txt${NC} ${STEEL}            ┃"
echo -e "  ┃  ${GLOW_CORE}  └ PtH / psexec${NC} ${STEEL}       │${NC} ${STARK}impacket-psexec / wmiexec${NC} ${STEEL}      │${NC} ${EMERALD}✅ DONE${NC} ${STEEL}│${NC} ${STEEL_DIM}pth/psexec.txt${NC} ${STEEL}                    ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${AMBER}Fintech SSRF/GraphQL${NC} ${STEEL}  │${NC} ${STARK}nmap + burp + custom SSRF chain${NC} ${STEEL}│${NC} ${AMBER}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}~/projects/fintech-ssrf-chain/${NC} ${STEEL}   ┃"
echo -e "  ┃  ${AMBER}  └ SSRF → GraphQL${NC} ${STEEL}    │${NC} ${STARK}curl + GraphQL introspection${NC} ${STEEL}   │${NC} ${AMBER}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}PLAYBOOK.md (TBD)${NC} ${STEEL}              ┃"
echo -e "  ┃  ${AMBER}  └ Auth Bypass${NC} ${STEEL}         │${NC} ${STARK}JWT manipulation + SSRF chain${NC} ${STEEL} │${NC} ${AMBER}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}PLAYBOOK.md (TBD)${NC} ${STEEL}              ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${CYAN}AI Infra Pentest${NC} ${STEEL}        │${NC} ${STARK}LiteLLM CVE + MCP + n8n${NC} ${STEEL}       │${NC} ${CYAN}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}~/projects/ai-infra-pentest/${NC} ${STEEL}    ┃"
echo -e "  ┃  ${CYAN}  └ LLMjacking${NC} ${STEEL}          │${NC} ${STARK}Prompt injection + RAG poison${NC} ${STEEL} │${NC} ${CYAN}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}PLAYBOOK.md (TBD)${NC} ${STEEL}              ┃"
echo -e "  ┃  ${CYAN}  └ Container Escape${NC} ${STEEL}    │${NC} ${STARK}K8s SA token + etcd access${NC} ${STEEL}   │${NC} ${CYAN}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}PLAYBOOK.md (TBD)${NC} ${STEEL}              ┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${MAGENTA}IoT/Protocol Exploit${NC} ${STEEL}    │${NC} ${STARK}Wireshark + custom protocol fuzz${NC} ${STEEL}│${NC} ${MAGENTA}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}~/projects/iot-protocol-exploit/${NC} ${STEEL} ┃"
echo -e "  ┃  ${MAGENTA}  └ BLE/RFID${NC} ${STEEL}            │${NC} ${STARK}Flipper Zero + Proxmark3${NC} ${STEEL}     │${NC} ${MAGENTA}⬜ PENDING${NC} ${STEEL}│${NC} ${STEEL_DIM}PLAYBOOK.md (TBD)${NC} ${STEEL}              ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
pause 1.5

# --- Scroll Access ---
glitch_transition "SCROLL ACCESS // 巻物アクセス"
pause 0.3

bracket_lock "SCROLL ACCESS // 巻物アクセス (KNOWLEDGE BASE INDEX)"

echo -e "${STEEL}"
echo -e "  ┃  ${GLOW_HALO}巻 / SCROLL${NC} ${STEEL}│${NC} ${GLOW_HALO}テーマ / THEME${NC} ${STEEL}│${NC} ${GLOW_HALO}スキル数${NC} ${STEEL}│${NC} ${GLOW_HALO}コマンド / ACCESS${NC} ${STEEL}┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${CYAN}01_影 KAGE${NC} ${STEEL}   │${NC} ${STARK}Stealth / 隠密${NC} ${STEEL}        │${NC} ${EMERALD}3 done${NC} ${STEEL}│${NC} ${STARK}kagero scroll show 01${NC} ${STEEL}┃"
echo -e "  ┃  ${AMBER}02_忍足 ASHI${NC} ${STEEL}  │${NC} ${STARK}Lateral / 横移動${NC} ${STEEL}      │${NC} ${EMERALD}1 done${NC} ${STEEL}│${NC} ${STARK}kagero scroll show 02${NC} ${STEEL}┃"
echo -e "  ┃  ${MAGENTA}03_変身 HENSHO${NC} ${STEEL}│${NC} ${STARK}Disguise / 変装${NC} ${STEEL}       │${NC} ${STEEL_DIM}0 done${NC} ${STEEL}│${NC} ${STARK}kagero scroll show 03${NC} ${STEEL}┃"
echo -e "  ┃  ${CRIMSON}04_毒 DOKU${NC} ${STEEL}    │${NC} ${STARK}Persistence / 永続化${NC} ${STEEL}  │${NC} ${STEEL_DIM}0 done${NC} ${STEEL}│${NC} ${STARK}kagero scroll show 04${NC} ${STEEL}┃"
echo -e "  ┃  ${VIOLET}05_月 TSUKI${NC} ${STEEL}   │${NC} ${STARK}Patience / 忍耐${NC} ${STEEL}       │${NC} ${STEEL_DIM}0 done${NC} ${STEEL}│${NC} ${STARK}kagero scroll show 05${NC} ${STEEL}┃"
echo "  ┣━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┫"
echo -e "  ┃  ${GLOW_HALO}継承 / INHERIT${NC} ${STEEL}│${NC} ${STARK}Lineage / 継承.md${NC} ${STEEL}     │${NC} ${AMBER}DRAFT${NC} ${STEEL} │${NC} ${STARK}kagero scroll inherit${NC} ${STEEL}┃"
echo -e "  ┃  ${GLOW_HALO}PLAYBOOK${NC} ${STEEL}      │${NC} ${STARK}Command Ref / 武芸索引${NC} ${STEEL} │${NC} ${EMERALD}ACTIVE${NC} ${STEEL}│${NC} ${STARK}kagero playbook list${NC} ${STEEL} ┃"
echo "  ◥──────────────────────────────────────────────────────────────────────────────────────────────────────◤"
echo -e "${NC}"
data_stream
pause 2.0

echo ""   
# ==============================================================================
#  SHUTDOWN
# ==============================================================================
glitch_transition "SYSTEM STANDBY // 待機モード"

echo -e "\n  ${STEEL_DARK}  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐"
echo -e "  ${STEEL_DARK}  │${NC}"
echo -e "  ${STEEL_DARK}  │${NC}  ${GLOW_HALO}  忍道を極めよ${NC} ${STEEL_DIM}(Master the way of the cyber ninja)${NC}                    ${HANKO_RED}【 陽炎 】${NC}  ${STEEL_DARK}│${NC}"
echo -e "  ${STEEL_DARK}  │${NC}  ${GLOW_HALO}  本丸を守れ${NC}   ${STEEL_DIM}(Defend the HQ)${NC}                                    ${CYAN}【 余白 】${NC}  ${STEEL_DARK}│${NC}"
echo -e "  ${STEEL_DARK}  │${NC}"
echo -e "  ${STEEL_DARK}  │${NC}  ${STEEL_DIM}  陽炎流 KAGERO-RYŪ v0.3.0 ── iamrt47 ── 令和8年12月9日 ── 電脳忍者OS${NC}  (◕‿◕)ﾉ  ${STEEL_DARK}│${NC}"
echo -e "  ${STEEL_DARK}  │${NC}"
echo -e "  ${STEEL_DARK}  └─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘${NC}"
echo ""
sleep 2
echo -e "  ${STEEL_DIM}  [SYS.STANDBY] Neural link maintained. Awaiting next directive...${NC}"
echo -e "  ${STEEL_DIM}  [SYS.STANDBY] 神経リンク維持中。次の指令を待機...${NC}  (◕‿◕)zzz${NC}"
echo ""
read -n 1
clear   

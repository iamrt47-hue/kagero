#!/bin/bash

# Copyright (c) 2026  iamrt47 — Project Kagero (陽炎)
# Proprietary & All Rights Reserved. Unauthorized copying prohibited.
# WAVEFORM: ▁▂▄▆█▆▄▂▁▂▅█▅▂▁
R='\033[0;31m'; G='\033[0;32m'; Y='\033[1;33m'; B='\033[0;34m'
M='\033[0;35m'; C='\033[0;36m'; W='\033[1;37m'; D='\033[0;90m'; N='\033[0m'

pause() { sleep "$1"; }
clear_screen() { printf '\033[2J\033[H'; }

header() {
  clear_screen
  echo ""
  echo -e "  ${C}╔═══════════════════════════════════════════════════════╗${N}"
  echo -e "  ${C}║${N}   ${W}  陽  炎${M}   K A G E R O${N}                       ${C}║${N}"
  echo -e "  ${C}║${N}   ${D}  巻  物  展  開  ──  S C R O L L S${N}             ${C}║${N}"
  echo -e "  ${C}╚═══════════════════════════════════════════════════════╝${N}"
  echo ""
  echo -e "  ${D}Operator: 下忍 ── Status: ${G}◉ ONLINE${N} (◕‿◕)${N}"
  echo ""
  pause 2
}

show() {
  local num="$1" kanji="$2" romaji="$3" en="$4" color="$5" kaomoji="$6"
  clear_screen
  echo ""
  echo -e "  ${color}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${N}"
  echo -e "  ${color}  巻${num} ── ${W}${kanji} ${romaji}${N} ${color}── ${en}${N}  ${kaomoji}${N}"
  echo -e "  ${color}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${N}"
  echo ""
  local f="/home/iamrt47/ninjutsu/scrolls/${num}_${romaji,,}.md"
  if [ -f "$f" ]; then
    cat "$f"
  else
    echo -e "  ${R}[NOT FOUND]: $f${N}"
  fi
  echo ""
  echo -e "  ${D}  ── 巻物終 ──${N}"
  echo ""
  pause 2
}

summary() {
  clear_screen
  echo ""
  echo -e "  ${C}╔═══════════════════════════════════════════════════════╗${N}"
  echo -e "  ${C}║${N}        ${W}巻物 展開 完了${N} ${D}(ALL SCROLLS UNROLLED)${N}       ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  影  KAGE      ── Shadow      ${N}(◕‿◕)   ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  忍足 ASHI    ── Lateral     ${N}(⌐■_■)  ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  変身 HENSHO  ── Disguise    ${N}(╹◡╹)♡ ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  毒  DOKU     ── Persistence ${N}(・ω・)ノ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  月  TSUKI    ── Patience    ${N}(´｡•ᵕ•｡\`) ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  Rank: 下忍 ── Next: 中忍 (Pentest+ + 15 missions)${N} ${C}║${N}"
  echo -e "  ${C}║${N}  ${D}  継承: ${G}ACTIVE${N}                                    ${C}║${N}"
  echo -e "  ${C}╚═══════════════════════════════════════════════════════╝${N}"
  echo ""
}

# --- Execution ---
header
header
show "01" "影"   "KAGE"         "Shadow"      "$D" "(◕‿◕)"
show "02" "忍足" "SHINOBI-ASHI" "Lateral"     "$C" "(⌐■_■)"
show "03" "変身" "HENSHO"       "Disguise"    "$M" "(╹◡╹)♡"
show "04" "毒"   "DOKU"         "Persistence" "$G" "(・ω・)ノ"
show "05" "月"   "TSUKI"        "Patience"    "$Y" "(´｡•ᵕ•｡`)"
summary   


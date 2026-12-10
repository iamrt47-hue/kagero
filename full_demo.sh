#!/bin/bash
# 陽炎 (Kagero) — Full Demo
# Runs all demos + scrolls in sequence. ~2 min total.

echo -e "\033[2J\033[H"
bash /home/iamrt47/ninjutsu/demo.sh
read -n 1

bash /home/iamrt47/ninjutsu/ad_demo.sh
read -n 1

bash /home/iamrt47/ninjutsu/ad_hardening_demo.sh
read -n 1

echo -e "\033[2J\033[H"
echo -e "\n  \033[1;37m═══ 巻物 SCROLLS ═══\033[0m\n"
for f in /home/iamrt47/ninjutsu/scrolls/*.md; do
  echo ""
  echo -e "  \033[0;36m───────────────────────────────────────\033[0m"
  cat "$f"
  echo ""
done
echo ""
echo -e "  \033[0;90m忍道を極めよ (Master the way of the cyber ninja)\033[0m"
echo -e "  \033[0;90m本丸を守れ (Defend the HQ)\033[0m\n"
read -n 1   

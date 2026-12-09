# 陽炎 (Kagero)

> A gamified pentest CLI with ninja rank progression.
> Bilingual EN/JP · Kaomoji output · Sci-fi HUD demos.
> 忍のランク制のゲーム風ペントエストCLI。
> 日本語/英語バイリンガル・顔文字出力・SF風HUDデモ。

## What It Is / これは何？

Kagero is a command-line pentest framework that wraps standard offensive security tools (nmap, impacket, sqlmap, etc.) behind a **gamified, ninja-rank interface**. Each completed "mission" advances your rank:

Kageroは、標準的な攻撃的セキュリティツール（nmap、impacket、sqlmap等）を**ゲーム風の忍ランクインターフェース**の背後に配置したコマンドラインペントテストフレームワークである。各「ミッション」の完了でランクが上昇する：

下忍 (Shimo) → 中忍 (Chuu) → 上忍 (Jou) → 忍頭 (Shitō) → 師匠 (Sensei)

## Features / 機能

| Feature | 日本語 | Description |
|---------|--------|-------------|
| Rank System | ランク制 | 5-tier progression with verifiable promotion criteria |
| Bilingual Output | バイリンガル出力 | All messages in EN + JP simultaneously |
| Kaomoji | 顔文字 | Status indicators: (◕‿◕) (⌐■_■) (╹◡╹)♡ |
| HUD Demos | HUDデモ | Sci-fi animated demos for recording (IG/YouTube) |
| Scroll System | 巻物システム | Persistent knowledge base (markdown-based, inheritable) |
| Stealth Constraints | 隠密制約 | Every mission requires a "how to not get caught" component |

## Architecture / 構造

   kagero/
├── ninjutsu/
│ ├── cli.py # Main CLI entry point
│ ├── ranks.py # Rank definitions and promotion logic
│ ├── output.py # Bilingual/kaomoji output engine
│ ├── config.yaml # Lab topology and target config
│ └── engine/
│ ├── recon.py # Phase 1: Enumeration
│ ├── scan.py # Phase 2: Vulnerability scanning
│ ├── exploit.py # Phase 3: Exploitation
│ ├── k8s.py # K8s/container attacks
│ └── report.py # Report generation
├── scrolls/ # Knowledge base (the "Ninja Scroll")
│ ├── 01_kage.md # Shadow / stealth techniques
│ ├── 02_shinobi_ashi.md # Ninja footwork / lateral movement
│ ├── 03_henso.md # Transformation / disguise
│ ├── 04_doku.md # Poison / slow-burn attacks
│ └── 05_tsuki.md # Moon / timing and patience
├── demo.sh # Original sci-fi HUD demo
├── ad_demo.sh # AD attack chain demo (red team)
├── ad_hardening_demo.sh # AD hardening demo (blue team)
└── pyproject.toml # Python packaging config

## Quick Start / 始め方

```bash
# Install
pip install -e .

# Run a mission
kagero mission ad-chain

# Check your rank
kagero rank

# View the scroll
kagero scroll status

# Run a demo (for recording)
bash ad_demo.sh
bash ad_hardening_demo.sh   

Rank Criteria / ランク基準
Rank	漢字	Requirements
下忍	下忍	5+ missions, 1 cert in progress, independent recon→report
中忍	中忍	15+ missions, 1 cert passed, 3+ writeups, solo engagement
上忍	上忍	30+ missions, advanced cert (OSCP+), 5+ writeups, 1+ real engagement
忍頭	忍頭	50+ missions, 2+ certs, leads a team/program
師匠	師匠	Mentored 3+ to 中忍, built tools others use, wrote 継承.md

The 継承 (Inheritance) Principle
The scroll is designed to be passed down. A 師匠's endgame is not personal mastery — it's writing the 継承.md (inheritance document) so that the next ninja can pick up where they left off. The system works without its creator. That's 余白 (negative space).

巻物は継承されることを前提に設計されている。師匠の最終目標は個人の達人であることではなく、次の忍が引き継げるよう継承.md（継承文書）を書くことである。システムは創作者がいなくても機能する。それが余白である。

Demos / デモ
Script	Vibe	Duration
demo.sh	Original sci-fi HUD, progress bars, tool popups	~30s
ad_demo.sh	Red team: Kerberoast → DCSync → PtH, rank-ups	~45s
ad_hardening_demo.sh	Blue team: detection alerts, hardening, verification	~50s

Record with OBS or phone screen recorder. Black background, 14pt font, 9:16 crop for IG Reels.

Related Repos / 関連リポジトリ
ad-attack-chain — Full AD attack methodology + playbook
Author / 著者
iamrt47 · github.com/iamrt47-hue
6+ years federal systems administration (US Dept. of Veterans Affairs).
The defender who became the attacker.

忍道を極めよ (Master the way of the cyber ninja)
本丸を守れ (Defend the HQ)

**Steps:**
1. You're already in nano (empty file)
2. **Ctrl+Shift+V** to paste all of the above
3. **Ctrl+O** → Enter → **Ctrl+X**
4. Then:

```bash
cd /home/iamrt47/ninjutsu
git add README.md
git commit -m "Add bilingual README"
git push

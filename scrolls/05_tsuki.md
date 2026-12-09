# ━━━ 月 TSUKI ━━━ PATIENCE PROTOCOL ━━━

> ┌─────────────────────────────────────────────────┐
> │  月 ── THE PATIENCE PROTOCOL                    │
> │  "The moon doesn't chase. It simply rises."     │
> │  月は追わない。ただ昇るのだ。                   │
> └─────────────────────────────────────────────────┘
> ── status: ACTIVE ── operator: 下忍 ── (´｡• ᵕ •｡`)

## ── SKILLS / 技術 ──

### ▸ AS-REP Roast [下忍] (◉_◉)
┌──────────────────────────────────────────────────┐
│  TECH:  User with pre-auth disabled →            │
│         AS-REP ticket → crack                    │
│          事前認証無効ユーザー → AS-REPチケット →  │
│          クラック                                 │
│  TOOL:  impacket-ASREPRoast                      │
│  PORT:  88 (Kerberos)                            │
│  STATUS: ⬜ PENDING ── add target to lab         │
│  TIMING: Single request. No enumeration needed.  │
│          単一要求。列挙不要。                     │
│  NOTE:  "You don't knock. You wait for them      │
│          to open the door. Some never do."       │
│          「ノックしない。彼らが扉を開くのを       │
│           待つ。開かない者もいる。」              │
└──────────────────────────────────────────────────┘

### ▸ BloodHound / Attack Path Mapping [中忍] (•̀ᴗ•́)و
┌──────────────────────────────────────────────────┐
│  TECH:  Graph-based AD attack path discovery     │
│          グラフベースのAD攻撃経路発見             │
│  TOOL:  SharpHound → BloodHound CE               │
│  PORT:  445, 135 (SMB + LDAP)                    │
│  STATUS: ⬜ PENDING ── install on Kali           │
│  TIMING: Run once. Let the graph tell you        │
│         which path to take. Don't guess.         │
│          一度実行。グラフが経路を示す。            │
│          推測しない。                             │
│  NOTE:  "The moon shows you the road. You just   │
│          walk it."                               │
│          「月は道を示す。あなたは歩くだけ。」      │
└──────────────────────────────────────────────────┘

### ▸ EDR Evasion via Timing [上忍] ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  TECH:  Execute commands in gaps between         │
│         EDR scan cycles                          │
│          EDRスキャンサイクルの隙間にコマンド実行  │
│  TOOL:  Manual timing, process injection         │
│  STATUS: ⬜ PENDING ── add Wazuh to DC           │
│  TIMING: EDR scans every 30s. You act in the     │
│         2s gap. Three commands. Done.            │
│          EDRは30秒ごとにスキャン。2秒の隙間に     │
│          行動。3コマンド。完了。                  │
│  NOTE:  "You don't outrun the hawk. You move     │
│          when it blinks."                        │
│          「鷲に勝つのではない。瞬きした瞬間に     │
│           動くのだ。」                            │
└──────────────────────────────────────────────────┘

### ▸ Scheduled Task Harvest [中忍] (ᗒᗨᗕ)
┌──────────────────────────────────────────────────┐
│  TECH:  Wait for a task that runs as DA          │
│         → capture token/hash                     │
│          DAで実行されるタスクを待ち →             │
│          トークン/ハッシュを捕捉                  │
│  TOOL:  Procdump, tasklist, Get-ScheduledTask    │
│  STATUS: ⬜ PENDING ── add to lab                │
│  TIMING: You do nothing for 4 hours. Then        │
│         the task fires. You catch it.            │
│          4時間何もしない。その後タスクが起動。     │
│          捕捉する。                               │
│  NOTE:  "The ninja who waits is the ninja who    │
│          wins. The moon doesn't force the tide." │
│          「待つ忍が勝つ忍である。                  │
│           月は潮を強要しない。」                  │
└──────────────────────────────────────────────────┘

## ── IN PROGRESS / 進行中 ──

### ▸ Full OSCP+ Timed Simulation (ノಠ益ಠ)ノ
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  23h45m. No hints. No known passwords.    │
│         23時間45分。ヒントなし。既知のパスワード  │
│         なし。                                    │
│  CHAIN must emerge from enumeration alone.        │
│         チェーンは列挙のみから生まれること。       │
│  WHY:   This is the exam. Practice it like the   │
│         exam.                                     │
│         これが試験である。試験のように練習する。  │
└──────────────────────────────────────────────────┘

### ▸ Wazuh EDR on DC (ᗜˬᗜ)
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  Add detection layer to DC. Document      │
│         which attacks it catches, which it       │
│         misses.                                  │
│          DCに検知レイヤーを追加。どの攻撃を        │
│          捕捉し、どの攻撃を見逃すか文書化。        │
│  WHY:   師匠 sees both sides. Red AND Blue.      │
│         師匠は両面を見る。レッドもブルーも。      │
└──────────────────────────────────────────────────┘

## ── 心得 PRINCIPLE ──

EN: The moon does not force the tide. It simply rises,
    and the water follows. Your attack is the same.
    Set the condition. Wait. The domain will give itself to you.
JP: 月は潮を強要しない。ただ昇り、水が従う。
    あなたの攻撃も同じである。条件を設け、待つ。
    ドメインが自らあなたに身を委ねる。

## ── 継承 INHERIT ──

EN: The next ninja must learn to do nothing.
    The hardest skill in pentesting is waiting.
    Not every door is locked. Some just haven't been opened yet.
    Your job is to be there when they are.
JP: 次の忍が学ぶべきこと：何もしないこと。
    ペントテストで最も難しい技術は「待つ」ことである。
    すべての扉が閉まっているわけではない。
    まだ開かれていないだけだ。
    あなたの仕事は、開いた瞬間にそこにいること。   

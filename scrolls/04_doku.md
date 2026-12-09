# ━━━ 毒 DOKU ━━━ PERSISTENCE PROTOCOL ━━━

> ┌─────────────────────────────────────────────────┐
> │  毒 ── THE PERSISTENCE PROTOCOL                 │
> │  "The poison doesn't kill. It waits."           │
> │  毒は殺さない。待つのだ。                       │
> └─────────────────────────────────────────────────┘
> ── status: ACTIVE ── operator: 下忍 ── (・ω・)ノ

## ── SKILLS / 技術 ──

### ▸ Golden Ticket [忍頭] ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  TECH:  Forge TGT using KRBTGT hash              │
│          KRBTGTハッシュでTGTを偽造                │
│  TOOL:  impacket-ticketer / Mimikatz             │
│  EVID:  KRBTGT hash in dcsync/secretsdump.txt    │
│  STATUS: ⬜ PENDING ── practice with ticketer    │
│  STEALTH: Ticket looks valid. Expires in 10 days │
│          (or 1 day with renewal). No log entry.  │
│          チケットは有効に見える。10日で失効        │
│          （更新で1日）。ログエントリなし。         │
│  NOTE:  "You didn't pick the lock. You cloned    │
│          the key that opens every lock."         │
│          「鍵をこじ開けたのではない。すべての     │
│           鍵を開ける鍵を複製したのだ。」           │
└──────────────────────────────────────────────────┘

### ▸ KRBTGT Rotation Defense [Blue Team] (ᗜˬᗜ)
┌──────────────────────────────────────────────────┐
│  TECH:  Rotate KRBTGT ×2 to invalidate           │
│         forged tickets                            │
│          KRBTGTを2回ローテーションして            │
│          偽造チケットを無効化                     │
│  TOOL:  Set-ADAccountPassword (on DC)            │
│  STATUS: ⬜ PENDING ── document in hardening     │
│  NOTE:  "The antidote: change the master key     │
│          twice. All old forgeries become ash."   │
│          「解毒剤：マスターキーを2回変える。       │
│           過去の偽造はすべて灰になる。」           │
└──────────────────────────────────────────────────┘

### ▸ Scheduled Task Persistence [中忍] (•̀ᴗ•́)و
┌──────────────────────────────────────────────────┐
│  TECH:  schtasks / GPO scheduled task to         │
│         re-establish access                      │
│          schtasks / GPOスケジュールタスクで       │
│          アクセスを再確立                         │
│  TOOL:  schtasks.exe, GPO                        │
│  STATUS: ⬜ PENDING                              │
│  STEALTH: Looks like a maintenance task.         │
│          Runs at 3AM. No one checks at 3AM.      │
│          メンテナンスタスクに見える。              │
│          午前3時に実行。3時を確認する者はいない。  │
└──────────────────────────────────────────────────┘

### ▸ DNS Tunneling / Covert Channel [上忍] ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  TECH:  Exfil data via DNS queries               │
│          DNSクエリによるデータ流出                │
│  TOOL:  iodine, dnscat, custom                   │
│  PORT:  53 (DNS)                                 │
│  STATUS: ⬜ PENDING                              │
│  STEALTH: DNS is allowed everywhere. No alert.   │
│          DNSはどこでも許可。アラートなし。         │
│  NOTE:  "The message is hidden in the questions  │
│          the printer asks the internet."         │
│          「メッセージはプリンターがインターネット │
│           に聞く質問の中に隠れている。」           │
└──────────────────────────────────────────────────┘

### ▸ AI Agent C2 (Bleeding Edge) [師匠] (ノಠ益ಠ)ノ
┌──────────────────────────────────────────────────┐
│  TECH:  Autonomous agent as C2 channel           │
│          自律エージェントをC2チャネルとして使用   │
│  TOOL:  CAIRN / PentAGI / custom LLM agent       │
│  STATUS: ⬜ FUTURE ── OSAI prep                  │
│  NOTE:  "The poison is now a mind. It decides    │
│          when to act. You just set the objective."│
│          「毒はもはや知性である。行動する時刻を   │
│           自ら決める。あなたは目標を置くだけ。」   │
└──────────────────────────────────────────────────┘

## ── IN PROGRESS / 進行中 ──

### ▸ Golden Ticket Practice (◉_◉)
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  Use impacket-ticketer with KRBTGT from   │
│         DCSync output. Forge TGT. Log in as any  │
│         user without their password.             │
│          DCSync出力のKRBTGTでimpacket-ticketerを │
│          使用。TGTを偽造。パスワードなしで        │
│          任意ユーザーとしてログイン。             │
│  EVID:  Will save to ~/projects/ad-attack-chain/ │
│         golden/                                  │
└──────────────────────────────────────────────────┘

## ── 心得 PRINCIPLE ──

EN: The poison's power is not in the strike. It's in the patience.
    A single drop, applied to the rim of the cup, is enough.
    You don't need to be there when they drink.
JP: 毒の力は打撃にない。忍耐にある。
    一滴、杯の縁に施せば十分。
    彼らが飲む瞬間にそこにいる必要はない。

## ── 継承 INHERIT ──

EN: The next ninja must understand: persistence is not a hack.
    It's a *relationship* with the target. You visit. You leave.
    You come back. They never know you were here twice.
JP: 次の忍が理解すべきこと：永続化はハックではない。
    ターゲットとの*関係*である。訪れる。去る。戻ってくる。
    二度訪れたことなど、彼らには分からない。   

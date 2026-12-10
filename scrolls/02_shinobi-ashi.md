# ━━━ 忍足 SHINOBI-ASHI ━━━ LATERAL PROTOCOL ━━━

> ┌─────────────────────────────────────────────────┐
> │  忍足 ── THE FOOTWORK PROTOCOL                  │
> │  "Each step must look like the floor moved."    │
> │  一歩一歩が床が動いたように見えること。          │
> └─────────────────────────────────────────────────┘
> ── status: ACTIVE ── operator: 下忍 ── (⌐■_■)

## ── SKILLS / 技術 ──

### ▸ SMB Lateral Movement [下忍→中忍] (¬‿¬)
┌──────────────────────────────────────────────────┐
│  TECH:  Admin share access → remote execution    │
│          管理者共有アクセス → リモート実行        │
│  TOOL:  impacket-psexec / crackmapexec smb       │
│  PORT:  445 (SMB)                                │
│  EVID:  ~/projects/ad-attack-chain/pth/          │
│  STEALTH: Match source to expected admin         │
│          ソースを想定管理者に一致させる           │
│  STATUS: ✅ EXECUTED ── 2026-12-09               │
│  NOTE:  "You didn't break in. You walked in      │
│          through a door that was already open."  │
│          「侵入したのではない。すでに開いていた   │
│           扉から入っただけだ。」                  │
└──────────────────────────────────────────────────┘

### ▸ WinRM / Evil-WinRM [中忍] (•̀ᴗ•́)و
┌──────────────────────────────────────────────────┐
│  TECH:  PowerShell remoting over HTTP/S          │
│          PowerShellリモート（HTTP/S）             │
│  TOOL:  evil-winrm / impacket-smbexec            │
│  PORT:  5985/5986 (WinRM)                        │
│  STATUS: ⬜ PENDING ── add to lab                │
│  WHY:   Often open on exam targets. No file drop.│
│          試験ターゲットで頻出。ファイルなし。     │
│  STEALTH: Looks like normal PSRemoting.          │
│          通常のPSRemotingに見える。               │
└──────────────────────────────────────────────────┘

### ▸ Delegation Abuse [中忍→上忍] ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  TECH:  Unconstrained/constrained delegation     │
│         → steal SPN ticket → impersonate         │
│          無制限/制限委譲 → SPNチケット窃取 →      │
│          なりすまし                               │
│  TOOL:  Rubeus s4u / asktgt                      │
│  PORT:  88 (Kerberos)                            │
│  STATUS: ⬜ PENDING ── add member server to lab  │
│  STEALTH: Ticket looks like a normal service     │
│          request. No alert. No log anomaly.      │
│          通常のサービス要求に見える。             │
│          アラートなし。ログ異常なし。             │
└──────────────────────────────────────────────────┘

### ▸ AS-REP Roast [下忍] (◉_◉)
┌──────────────────────────────────────────────────┐
│  TECH:  User with "Don't require Kerberos        │
│         pre-auth" → AS-REP ticket → crack        │
│          事前認証不要ユーザー → AS-REPチケット →  │
│          クラック                                 │
│  TOOL:  impacket-ASREPRoast                      │
│  PORT:  88 (Kerberos)                            │
│  STATUS: ⬜ PENDING ── add target user to lab    │
│  STEALTH: Single Kerberos request. Looks like    │
│          a normal auth attempt.                  │
│          単一のKerberos要求。通常の認証に見える。 │
└──────────────────────────────────────────────────┘

## ── IN PROGRESS / 進行中 ──

### ▸ Full OSCP+ AD Set Simulation (ノಠ益ಠ)ノ
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  2 clients + 1 DC. Lateral chain.         │
│         2クライアント + 1 DC。横移動チェーン。    │
│  WHY:   Exam format. Practice the 23h45m flow.   │
│         試験形式。23時間45分の流れを練習。        │
└──────────────────────────────────────────────────┘

## ── 心得 PRINCIPLE ──

EN: Footwork is not speed. It's the absence of a sound.
    Each hop must be silent. If the floor creaks, you've already been seen.
JP: 忍足は速さではない。音の不在である。
    一歩ごとに静寂。床が軋めば、もう見られている。

## ── 継承 INHERIT ──

EN: The next ninja must practice the full chain WITHOUT knowing
    the passwords. In the lab, you knew them. In the exam, you don't.
    The chain must emerge from enumeration, not memory.
JP: 次の忍は、パスワードを知らずに完全なチェーンを実践しなければならない。
    ラボでは知っていた。試験では知らない。
    チェーンは記憶ではなく、列挙から生まれるべきである。   

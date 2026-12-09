# ━━━ 影 KAGE ━━━ SHADOW PROTOCOL ━━━

> ┌─────────────────────────────────────────────────┐
> │  隠密の原則 ── THE SHADOW PROTOCOL              │
> │  "You don't hide. You become the background."   │
> │  隠れるのではない。背景になるのだ。             │
> └─────────────────────────────────────────────────┘
> ── status: ACTIVE ── operator: 下忍 ── (◕‿◕)

## ── SKILLS / 技術 ──

### ▸ Kerberoast [下忍→上忍] (⌐■_■)
┌──────────────────────────────────────────────────┐
│  TECH:  TGS ticket request → offline crack       │
│          TGSチケット要求 → オフラインクラック     │
│  TOOL:  impacket-GetUserSPNs + hashcat -m 13100  │
│  PORT:  88 (Kerberos)                            │
│  EVID:  ~/projects/ad-attack-chain/kerberoast/   │
│  STEALTH: Source must be domain-joined WS        │
│          ソースはドメイン参加WSであること         │
│  STATUS: ✅ EXECUTED ── 2026-12-09               │
│  NOTE:  "The KDC doesn't know you're fishing."   │
│          「KDCはあなたが釣りをしてるとは          │
│           知らない。」                            │
└──────────────────────────────────────────────────┘

### ▸ DCSync [上忍→忍頭] ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  TECH:  MS-DRSR replication abuse                │
│          MS-DRSRレプリケーション悪用              │
│  TOOL:  impacket-secretsdump                     │
│  PORT:  135, 445 (RPC + SMB)                     │
│  EVID:  ~/projects/ad-attack-chain/dcsync/       │
│  STEALTH: Source must appear to be a DC          │
│          ソースはDCに見えること                   │
│  STATUS: ✅ EXECUTED ── 2026-12-09               │
│  NOTE:  "You didn't steal the keys. You asked    │
│          the vault to sync. It said yes."        │
│          「鍵を盗んだのではない。金庫に同期を     │
│           頼んだ。金庫は同意した。」              │
└──────────────────────────────────────────────────┘

### ▸ Pass-the-Hash [忍頭→DC] (¬‿¬)
┌──────────────────────────────────────────────────┐
│  TECH:  NTLM auth → remote service execution     │
│          NTLM認証 → リモートサービス実行          │
│  TOOL:  impacket-psexec / impacket-wmiexec       │
│  PORT:  135, 445                                 │
│  EVID:  ~/projects/ad-attack-chain/pth/          │
│  STEALTH: wmiexec (no file drop) > psexec        │
│          wmiexec（ファイルドロップなし）> psexec  │
│  STATUS: ✅ EXECUTED ── 2026-12-09               │
│  NOTE:  "The door didn't ask for a password.     │
│          It asked for a key. You had the key."   │
│          「扉はパスワードを聞かなかった。         │
│           鍵を聞いた。鍵は持っていた。」          │
└──────────────────────────────────────────────────┘

## ── IN PROGRESS / 進行中 ──

### ▸ Stealth Kerberoast (from domain-joined WS) (◉_◉)
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  Same attack, invisible source            │
│          同一攻撃、見えないソース                 │
│  WHY:   External IP = visible. Internal = ghost. │
│          外部IP = 目立つ。内部 = 幽霊。           │
└──────────────────────────────────────────────────┘

### ▸ Azure AD Connect Sync Abuse ( ͡° ͜ʖ ͡°)
┌──────────────────────────────────────────────────┐
│  STATUS: ⬜ PENDING                              │
│  GOAL:  Time credential propagation to 30-min    │
│         sync window (VA experience = advantage)  │
│          資格情報伝播を30分同期ウィンドウに       │
│          合わせる（VA経験 = 優位）               │
└──────────────────────────────────────────────────┘

## ── 心得 PRINCIPLE ──

EN: You don't turn off the lights. You stand where the light already doesn't reach.
JP: 光を消すのではない。光が届かない場所に立つのだ。

## ── 継承 INHERIT ──

EN: Stealth is a decision before every command. No flag. No mode.
    You either know what "normal" looks like, or you don't.
    6 years of sysadmin = you know. That's the technique.
JP: 隠密はコマンド実行前の判断である。フラグはない。モードもない。
    「正常」がどういうものか知っているか、いないか。
    6年間のシステム管理者経験 = 知っている。それが技術そのもの。   

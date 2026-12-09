# 影 (Kage) / Shadow

> 隠密の原則 — The Principle of Stealth
> "The highest form of stealth is not hiding. It is being so ordinary that no one looks twice."
> 最高位の隠密は隠れることではない。二度と見られないほど普通であること。

## 技術 / Technique

**EN:**
Shadow operations mean your activity is indistinguishable from normal system behavior. In an AD environment, this means:

- Your source IP matches a machine that is *expected* to talk to the DC (a domain-joined workstation, not an external Kali box)
- Your username matches the logged-on user of that machine
- Your request volume is 1, not 500
- Your timing is business hours, not 3AM
- Your tooling produces no artifacts that don't exist in a normal admin workflow

The mechanism: you don't disable logging. You make your activity *look like* the logs that already exist. A GPO compliance check that runs every 6 hours? Your Kerberoast request looks identical to one of those checks.

**JP:**
影の作戦とは、あなたの活動が正常なシステム動作と区別できないことを意味する。AD環境では、以下のことを意味する：

- ソースIPがDCとの通信が*想定される*マシン（ドメイン参加ワークステーション、外部のKaliボックスではない）と一致する
- ユーザー名がそのマシンにログオンしているユーザーと一致する
- リクエスト量が500ではなく1である
- タイミングが深夜3時ではなく営業時間内である
- ツールが通常の管理者ワークフローに存在しない成果物を生成しない

仕組み：ログを無効化しない。あなたの活動を*すでに存在するログ*に似せる。6時間ごとに実行されるGPOコンプライアンスチェック？あなたのKerberoastリクエストはそれらのチェックの一つと完全に同一に見える。

## 応用 / Application

**EN:**
From the AD Attack Chain lab (kagero.local):

- `impacket-GetUserSPNs` from an external IP = visible. From a domain-joined workstation = invisible. Same command, different context.
- Your VA Citrix experience: you know what a normal ICA session handshake looks like in the logs. An attacker who doesn't have that experience runs the same Kerberos requests but from a non-matching source. You can make it look like the session broker checking in.
- Azure AD Connect syncs passwords every 30 minutes. If you understand that cadence (you do, from your VA Azure support), you can time your credential propagation to match the sync window.

**JP:**
AD攻撃チェーンラボ（kagero.local）から：

- 外部IPからの`impacket-GetUserSPNs` = 目立つ。ドメイン参加ワークステーションから = 見えない。同じコマンド、異なる文脈。
- VA Citrixの経験：通常のICAセッションハンドシェイクがログにどう見えるかを知っている。その経験のない攻撃者は同じKerberosリクエストを実行するが、ソースが一致しない。あなたはセッションブローカーのチェックインのように見せられる。
- Azure AD Connectは30分ごとにパスワードを同期する。その周期を理解していれば（VA Azureサポートから知っている）、資格情報の伝播を同期ウィンドウに合わせられる。

## 忍の心得 / Ninja's Principle

**EN:**
The shadow does not fight the light. The shadow *is* the light's absence — it exists because something is blocking it. Your job is not to turn off the lights (disable logging, kill EDR). Your job is to stand in the spot where the light already doesn't reach.

In practice: before every command, ask "what does normal look like here?" If you can't answer that, you're not ready to run the command. Your 6 years of sysadmin work IS your shadow. You know what normal looks like because you maintained it.

**JP:**
影は光と戦わない。影は光の*不在*である——何かによって遮られているから存在する。あなたの仕事は光を消すこと（ログ無効化、EDR停止）ではない。あなたの仕事は、すでに光が届かない場所に立つことである。

実践では：すべてのコマンドの前に「ここでは正常とは何か？」と問え。それに応えられないなら、まだそのコマンドを実行する準備ができていない。あなたの6年間のシステム管理者経験が*あなたの影*である。正常を維持してきたから、正常がどういうものか知っている。

## 関連ミッション / Related Missions

- [x] AD Attack Chain — Kerberoast from external (visible) → document the stealth version
- [ ] AD Attack Chain — Kerberoast from domain-joined workstation (invisible)
- [ ] Citrix session token replay — hide in normal ICA traffic
- [ ] Azure AD Connect sync abuse — time credential propagation to sync window

## 継承 / Inheritance

**EN:**
The next ninja must understand: stealth is not a tool. It's a *decision made before every single command*. There is no "stealth m   

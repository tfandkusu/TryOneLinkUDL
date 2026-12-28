# GitHub CLI（`gh`）と Issue 操作

クラウドエージェントが **Human 依頼**や **UDL 検証報告**の Issue を作成するために `gh` を使います。

## 前提

1. **Cloud Agent のシークレット**に `GH_TOKEN` を登録（repo スコープで `issues: write`）。
2. シークレットを追加・変更したら **新しい Cloud Agent 実行**を起動する（既存 VM には渡らない）。
3. 起動直後に確認:

```bash
./scripts/verify-agent-env.sh
```

手動確認:

```bash
test -n "${GH_TOKEN:-}" && echo "GH_TOKEN is set" || echo "GH_TOKEN is missing"
gh auth status
```

`Resource not accessible by integration` が出る場合は、Cursor 連携トークンではなく **あなたが発行した PAT / fine-grained token を `GH_TOKEN` として渡す**必要があります。

## Human Issue（Cloud Agent 環境ビルド）

1 Issue = 1 依頼。シークレットは別 Issue（下記 `GH_TOKEN`、AppsFlyer は `gh-create-human-issue.sh`）。

```bash
./scripts/gh-create-human-cloud-env.sh
```

本文: [HUMAN_ISSUE_CLOUD_ENV.md](./HUMAN_ISSUE_CLOUD_ENV.md)

## Human Issue（`GH_TOKEN` シークレット）

```bash
./scripts/gh-create-human-gh-token.sh
```

本文: [HUMAN_ISSUE_GH_TOKEN.md](./HUMAN_ISSUE_GH_TOKEN.md)

## Human Issue（AppsFlyer / OneLink）

**1 Issue = 1 依頼**。[HUMAN_ISSUE_TEMPLATE.md](./HUMAN_ISSUE_TEMPLATE.md) の表を参照。

```bash
./scripts/gh-create-human-appsflyer-register.sh
./scripts/gh-create-human-appsflyer-dev-key.sh
./scripts/gh-create-human-apple-app-id.sh
./scripts/gh-create-human-onelink-template.sh
./scripts/gh-create-human-onelink-test-url.sh
```

## Human Issue（検証 OS: macOS / Ubuntu）

[goal.md](../goal.md) のとおり、検証・録画を **macOS と Ubuntu のどちらで実行するか**迷ったときに人間へ確認する Issue。

```bash
./scripts/gh-create-platform-issue.sh
```

Web: https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_cloud_platform.yml （本文は [HUMAN_ISSUE_PLATFORM.md](./HUMAN_ISSUE_PLATFORM.md)）

## Human Issue（Android 実機）

```bash
./scripts/gh-create-human-android-device.sh
```

Web: https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=human_android_device.yml

## UDL 検証 Issue（動画投稿先）

`GH_TOKEN` がある場合（動画が `/opt/cursor/artifacts/` にある想定）:

```bash
./scripts/gh-create-verification-ios-issue.sh
./scripts/gh-create-verification-android-issue.sh
```

環境変数 `VIDEO_SCENARIO1` などでパスを上書き可能。シナリオ 1 未実施のときは iOS スクリプトは 2・3 のみ添付。

マージ後のテンプレート URL（Web UI）:

- iOS: `https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_ios.yml`
- Android: `https://github.com/tfandkusu/TryOneLinkUDL/issues/new?template=udl_verification_android.yml`

CLI でタイトルのみ指定して作成し、本文に動画を貼る例:

```bash
gh issue create -R tfandkusu/TryOneLinkUDL \
  --title "UDL 動作確認レポート（iOS）" \
  --body-file docs/ISSUE_VERIFICATION_DRAFT.md
```

## ラベル一覧

```bash
gh label list -R tfandkusu/TryOneLinkUDL
```
<!-- scripts/gh-create-human-cloud-env.sh が参照 -->

# Human: Cloud Agent 環境とシークレットの整備

**ラベル:** `Human`

## 背景

[goal.md](../goal.md) のとおり、初期状態では **クラウドエージェント用の Environment 整備**や **シークレット登録**は未実施です。エージェントが `docs/` や PR で環境設定を提案したあと、人間がダッシュボード側を揃えると次のセッションから再開しやすくなります。

認証情報は **リポジトリにコミットしない**でください（[CLOUD_AGENT_SECRETS.md](./CLOUD_AGENT_SECRETS.md)）。

## お願い

### 1. Cursor Cloud Agents の Environment

- [ ] [環境一覧](https://cursor.com/dashboard/cloud-agents/environments)で本リポジトリ `TryOneLinkUDL` 用の Environment を確認（名前・リポジトリ紐付け）
- [ ] エージェントが追加した `.cursor/environment.json`（または Ubuntu/KVM 用の別 Environment 定義）を確認し、**環境ビルドを実行して成功**させる
- [ ] **検証 OS の方針**（macOS / Ubuntu など）は別 Issue「Human: 検証用 Cloud Agent を macOS / Ubuntu のどちらで動かすか」で選んだ内容に沿って Environment を使い分ける

### 2. 環境シークレットの登録

[Cloud Agent シークレット設定](https://cursor.com/dashboard?tab=cloud-agents)（リポジトリ `TryOneLinkUDL`）に、少なくとも次を登録してください（値はチャットや公開 Issue 本文に貼らない）。

| 名前 | 用途 |
| --- | --- |
| `GH_TOKEN` | `issues: write` 付き PAT。`gh` で Human / 検証 Issue を作成（[GITHUB_CLI.md](./GITHUB_CLI.md)） |
| `APPSFLYER_DEV_KEY` | AppsFlyer Dev Key（Human: AppsFlyer 設定 Issue 完了後） |
| `APPLE_APP_ID` | iOS App Store ID（数字のみ） |

シークレットを追加・変更したら **新しい Cloud Agent 実行**を起動してください（既存 VM には渡りません）。

### 3. エージェント側での確認

エージェントは起動後に `./scripts/verify-agent-env.sh` および `./scripts/apply-cloud-secrets.sh` を実行します。

### 4. 完了の連絡

上記が済んだらこの Issue にチェックリスト付きでコメントしてください。未完了の項目があればその旨も書いてください。
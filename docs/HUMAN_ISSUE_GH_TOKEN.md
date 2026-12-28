<!-- scripts/gh-create-human-gh-token.sh が参照 -->

# Human: Cloud Agent シークレット `GH_TOKEN` を登録する

**ラベル:** `Human`

## 依頼（この Issue でお願いすることは 1 点だけ）

[Cloud Agent シークレット設定](https://cursor.com/dashboard?tab=cloud-agents)（リポジトリ `TryOneLinkUDL`）に、エージェント用 **`GH_TOKEN`** を 1 件登録してください。

- **権限**: GitHub PAT 等で **`issues: write`**（`gh issue create` が使えること）
- **値の扱い**: チャットや公開 Issue 本文にトークン文字列を貼らない

登録後は **新しい Cloud Agent 実行**を起動してください（既存 VM にはシークレットが渡りません）。

## 確認（任意）

新セッションでエージェントが `./scripts/verify-agent-env.sh` を実行し、`GH_TOKEN is set` と `gh auth status` が通れば OK です（手順は [GITHUB_CLI.md](./GITHUB_CLI.md)）。

## 完了の連絡

登録したらこの Issue に「登録済み。新セッション起動した」とコメントしてください（トークン本体は書かない）。
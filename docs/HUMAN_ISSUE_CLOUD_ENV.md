<!-- scripts/gh-create-human-cloud-env.sh が参照 -->

# Human: Cloud Agent の環境ビルドを成功させる

**ラベル:** `Human`

## 依頼（この Issue でお願いすることは 1 点だけ）

エージェントがリポジトリに追加・更新した **Cloud Agent 用 Environment 定義**（例: `.cursor/environment.json`、Ubuntu/KVM 用の別 Environment）を確認し、Cursor ダッシュボードで **環境ビルドを実行して成功**させてください。

- [環境一覧](https://cursor.com/dashboard/cloud-agents/environments)（リポジトリ `TryOneLinkUDL`）
- **macOS / Ubuntu のどちらを使うか**は [#11](https://github.com/tfandkusu/TryOneLinkUDL/issues/11) の回答に沿ってください（未回答なら先に #11）。

## 完了の連絡

ビルド成功後、この Issue に **ビルド ID または完了日時**を一言コメントしてください。

## 別 Issue で依頼するもの（この Issue では扱わない）

| 内容 | Issue |
| --- | --- |
| `GH_TOKEN` の登録 | [#15](https://github.com/tfandkusu/TryOneLinkUDL/issues/15) |
| AppsFlyer Dev Key / Apple App ID | 各 Human Issue（[HUMAN_ISSUE_TEMPLATE.md](./HUMAN_ISSUE_TEMPLATE.md)） |
| 検証 OS の選択 | [#11](https://github.com/tfandkusu/TryOneLinkUDL/issues/11) |

認証情報はリポジトリにコミットしないでください（[CLOUD_AGENT_SECRETS.md](./CLOUD_AGENT_SECRETS.md)）。
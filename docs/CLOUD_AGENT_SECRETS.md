# Cloud Agent 向けシークレット

公開リポジトリに Dev Key を載せず、クラウドエージェントだけがビルド・検証できるようにする手順です。

## 1. ダッシュボードでシークレットを登録

[Cloud Agents のシークレット設定](https://cursor.com/dashboard?tab=cloud-agents)（リポジトリ `TryOneLinkUDL`）に次を追加してください。

| 名前 | 用途 |
| --- | --- |
| `GH_TOKEN` | GitHub PAT 等（`issues: write`）。`gh` で Human / 検証 Issue を作成（[GITHUB_CLI.md](./GITHUB_CLI.md)） |
| `APPSFLYER_DEV_KEY_IOS` | iOS アプリ用 AppsFlyer Dev Key |
| `APPSFLYER_DEV_KEY_ANDROID` | Android アプリ用 AppsFlyer Dev Key |
| `APPLE_APP_ID` | iOS App Store ID（数字のみ、プレフィックス `id` なしでも可） |

## 2. エージェント実行時

リポジトリルートで:

```bash
chmod +x scripts/apply-cloud-secrets.sh
./scripts/apply-cloud-secrets.sh
```

その後、通常どおり `xcodebuild` / `./gradlew` でビルドします。生成される `Secrets.xcconfig` と `local.properties` は gitignore 済みです。

## 3. OneLink

`deep_link_value` に `toludl://open?campaign_code=……` を載せる（[docs/ONELINK.md](./ONELINK.md)）。OneLink テンプレート URL は Human Issue で共有してください。
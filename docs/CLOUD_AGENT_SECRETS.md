# Cloud Agent 向けシークレット

公開リポジトリに Dev Key を載せず、クラウドエージェントだけがビルド・検証できるようにする手順です。

## 1. ダッシュボードでシークレットを登録

[Cloud Agents のシークレット設定](https://cursor.com/dashboard?tab=cloud-agents)（リポジトリ `TryOneLinkUDL`）に次を追加してください。

| 名前 | 用途 |
| --- | --- |
| `APPSFLYER_DEV_KEY` | AppsFlyer Dev Key |
| `APPLE_APP_ID` | iOS App Store ID（数字のみ、プレフィックス `id` なしでも可） |
| `ONELINK_SUBDOMAIN` | OneLink のサブドメイン部分（例: `abcd1234` → `abcd1234.onelink.me`） |

## 2. エージェント実行時

リポジトリルートで:

```bash
chmod +x scripts/apply-cloud-secrets.sh
./scripts/apply-cloud-secrets.sh
```

その後、通常どおり `xcodebuild` / `./gradlew` でビルドします。生成される `Secrets.xcconfig` と `local.properties` は gitignore 済みです。

## 3. OneLink ホスト

Dev Key 以外に **OneLink サブドメイン** が必要です。`Human` Issue で共有後、エージェントが `ios/TryOneLinkUDL/TryOneLinkUDL.entitlements` と `android/.../AndroidManifest.xml` を更新します。
# 開発環境セットアップ

## 共通

- AppsFlyer Dev Key は **リポジトリにコミットしない**
- Cloud Agent ではシークレットまたはローカル設定ファイルで渡す

## iOS

```bash
cd ios
cp Config/Secrets.xcconfig.example Config/Secrets.xcconfig
# APPSFLYER_DEV_KEY / APPLE_APP_ID（`id` なしの App Store ID）を記入
xcodegen generate
open TryOneLinkUDL.xcodeproj
```

`TryOneLinkUDL.entitlements` の `YOUR_SUBDOMAIN.onelink.me` を実際の OneLink ホストに変更し、Signing & Capabilities で Associated Domains を有効化する。

## Android

```bash
cd android
cp local.properties.example local.properties
# sdk.dir と appsflyer.dev.key を記入
./gradlew assembleDebug
```

`AndroidManifest.xml` の `YOUR_SUBDOMAIN.onelink.me` を OneLink ホストに置き換える。

## ビルド確認（CI / エージェント）

- iOS: `xcodebuild -scheme TryOneLinkUDL -destination 'platform=iOS Simulator,name=iPhone 27.2' build`
- Android: `./gradlew assembleDebug test`
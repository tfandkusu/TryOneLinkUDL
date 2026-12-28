# 開発環境セットアップ

## 共通

- Dev Key は **コミットしない**（`scripts/apply-cloud-secrets.sh` または手動で gitignore ファイルへ）

## iOS

```bash
cd ios
cp Config/Secrets.xcconfig.example Config/Secrets.xcconfig
# APPSFLYER_DEV_KEY（iOS用） / APPLE_APP_ID を記入（Android は local.properties の appsflyer.dev.key）
xcodegen generate
xcodebuild -scheme TryOneLinkUDL -destination 'generic/platform=iOS Simulator' build
```

カスタムスキーム `toludl` は Info.plist に登録済み。

## Android

```bash
cd android
cp local.properties.example local.properties
./gradlew assembleDebug test
```

`toludl://open` は `AndroidManifest.xml` に登録済み。
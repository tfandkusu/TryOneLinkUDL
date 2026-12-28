# ローカル環境変数（UDL 動作確認）

方針変更により **Cloud Agent シークレットの代わり**に、開発者のローカルシェル（または `direnv` / `.env` など **コミットしない**仕組み）で次を設定します。値はリポジトリに載せません（[goal.md](../goal.md) の禁則）。

## 必須（AppsFlyer UDL 本番・iOS/Android ビルド）

| 変数 | 用途 |
| --- | --- |
| `APPSFLYER_DEV_KEY_IOS` | iOS アプリ用 Dev Key → `ios/Config/Secrets.xcconfig` の `APPSFLYER_DEV_KEY` |
| `APPSFLYER_DEV_KEY_ANDROID` | Android アプリ用 Dev Key → `android/local.properties` の `appsflyer.dev.key` |
| `APPLE_APP_ID` | iOS 用 Apple App ID（`id1234567890` 形式可）。`AppsFlyerConfig.isConfigured` が Dev Key とセットで必要 |

iOS と Android は **別アプリ登録のため Dev Key も別**です。`apply-cloud-secrets.sh` は片方だけ設定されていれば、そのプラットフォーム用ファイルだけ生成します。

`APPSFLYER_DEV_KEY_IOS` のみ設定した場合、`APPLE_APP_ID` 未設定時は `id0000000000` になりますが、**UDL 検証では正しい App ID を設定してください**。

手動でも可（[SETUP.md](./SETUP.md)）:

- `ios/Config/Secrets.xcconfig`（`Secrets.xcconfig.example` をコピー）
- `android/local.properties`（`local.properties.example` をコピー）

## Android SDK（`apply-cloud-secrets.sh` または Gradle）

| 変数 | 用途 |
| --- | --- |
| `ANDROID_SDK_ROOT` | Android SDK のパス（`android/local.properties` の `sdk.dir` に書き込む） |
| `ANDROID_HOME` | 未設定時は `ANDROID_SDK_ROOT` のフォールバック |
| `JAVA_HOME` | Gradle / `android/gradlew` 用（OS 標準の JDK でも可） |

## GitHub CLI（Issue 作成スクリプト用・任意）

| 変数 | 用途 |
| --- | --- |
| `GH_TOKEN` | `gh issue create` 系スクリプト用 PAT（`issues: write`）。**`gh auth login` 済みなら未設定でも可** |

## iOS 録画・検証スクリプト（任意・デフォルトあり）

| 変数 | デフォルト | 用途 |
| --- | --- | --- |
| `DEVELOPER_DIR` | `/Applications/Xcode-27.2.app/Contents/Developer` | `xcodebuild` / `simctl` |
| `SIM_NAME` | `iPhone 27.2` | シミュレータ名 |
| `CAMPAIGN_CODE` | `XYZ789` | カスタムスキーム録画のテストコード |

## Android 録画・検証スクリプト（任意）

| 変数 | デフォルト | 用途 |
| --- | --- | --- |
| `REQUIRE_KVM` | `1` | `0` = 実機 adb のみ（macOS 等）。`1` = エミュレータ＋`/dev/kvm` 必須 |
| `CAMPAIGN_CODE` | `XYZ789` | 同上 |
| `ANDROID_AVD` | `toludl_verify` | エミュレータ AVD 名（クラウド用 install スクリプト作成時） |
| `TOLUDL_ANDROID_ENV` | `~/.toludl-android-env.sh` | `cloud-env-install-android.sh` が書き出す SDK パス用ソース |

## 検証 Issue への動画添付（任意）

| 変数 | 用途 |
| --- | --- |
| `VIDEO_SCENARIO1` | シナリオ 1（Deferred / OneLink）の mp4 パス |
| `VIDEO_SCENARIO2` | シナリオ 2（Direct） |
| `VIDEO_SCENARIO3` | シナリオ 3（ランチャー） |

## クイックセットアップ例

```bash
export APPSFLYER_DEV_KEY_IOS='（iOS アプリの Dev Key）'
export APPSFLYER_DEV_KEY_ANDROID='（Android アプリの Dev Key）'
export APPLE_APP_ID='id（AppsFlyer に登録した iOS App ID）'
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"   # 環境に合わせる

./scripts/apply-cloud-secrets.sh
```

手順の詳細: [SETUP.md](./SETUP.md)、[VERIFICATION.md](./VERIFICATION.md)。
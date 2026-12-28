<!-- scripts/gh-create-human-android-device.sh が参照 -->

# Human: Android 実機で UDL 検証動画

**ラベル:** `Human`

## 背景

Cloud Agent の macOS / 通常 Ubuntu では **Android エミュレータが使えません**（[ANDROID_DEVICE.md](./ANDROID_DEVICE.md)）。  
UDL の動画証跡は次のいずれかが必要です。

- **USB / ワイヤレス adb** で実機をエージェント実行環境（または手元）に接続
- または **手元で 3 シナリオを撮影**し、検証 Issue に貼付

## お願い

次のいずれかを Issue コメントで教えてください。

1. 実機を `adb devices` で接続できる状態にする（開発者向けオプション ON）
2. 実機検証は自分で行い、動画のみ Issue に載せる
3. nested KVM 付き Ubuntu 環境の整備を検討する

接続できたらエージェントは `REQUIRE_KVM=0 ./scripts/record-android-scenario2-3.sh` を実行します（OneLink 本番は AppsFlyer 設定後）。
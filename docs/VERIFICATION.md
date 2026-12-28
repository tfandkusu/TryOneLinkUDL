# UDL 3 シナリオ検証手順

前提: [docs/SETUP.md](./SETUP.md)、AppsFlyer Dev Key 設定済み、[docs/ONELINK.md](./ONELINK.md) の URI 形式。

**実行環境**: iOS は macOS クラウド VM、Android エミュレータ録画は Ubuntu（KVM）が向きやすい。エージェントは迷ったら [goal.md](../goal.md) のとおり **macOS / Ubuntu のどちらで動かすか人間に確認してよい**。

## テスト用 OneLink

`deep_link_value` に `toludl://open?campaign_code=ABC123` を URL エンコードして載せる。

## シナリオ 1: Deferred

1. アプリをアンインストール
2. OneLink をブラウザで開く
3. 開発ビルドをインストールして初回起動
4. **期待:** `ABC123` 表示

## シナリオ 2: Direct（UDL）

1. アプリをインストール済みにする
2. OneLink を開く（または `adb shell am start -a android.intent.action.VIEW -d 'toludl://open?campaign_code=ABC123'` / iOS `xcrun simctl openurl booted 'toludl://open?campaign_code=ABC123'` でカスタムスキーム単体確認も可）
3. **期待:** コード表示

## シナリオ 3: ランチャー

1. リンクを開かずアイコンから起動
2. **期待:** 取得できませんでした

## iOS 暫定録画（Dev Key 不要）

カスタムスキームでシナリオ 2・3 の画面確認:

```bash
./scripts/record-ios-scenario2-3.sh
# 出力: /opt/cursor/artifacts/ios-scenario2-custom-scheme-XYZ789.mp4
#       /opt/cursor/artifacts/ios-scenario3-launcher-no-code.mp4
```

OneLink 経由は `./scripts/apply-cloud-secrets.sh` 後に再録画する。

## Android 暫定録画（Ubuntu + KVM）

macOS クラウド VM ではエミュレータが起動しない。**KVM 付き Ubuntu** または **実機 adb** で実行（詳細 [ANDROID_DEVICE.md](./ANDROID_DEVICE.md)）。

```bash
# エミュレータ起動・ADB 接続済みが前提
./scripts/record-android-scenario2-3.sh
./scripts/verify-android-scenario3-launcher.sh  # 画面確認のみ
```

## 動画 Issue

- **iOS 用 Issue** と **Android 用 Issue** を別に作成（テンプレート参照）
- 各 Issue に上記 3 シナリオの動画（最大 3 本）
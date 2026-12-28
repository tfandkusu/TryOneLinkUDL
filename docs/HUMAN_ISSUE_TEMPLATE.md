<!-- エージェントが GitHub Issue 作成時に参照。コミット用テンプレート -->

# Human: AppsFlyer / OneLink 初期設定

**ラベル:** `Human`

## 依頼内容

UDL 動作確認動画を撮るために、以下をお願いします。

### 1. AppsFlyer ダッシュボード

- [ ] 本リポジトリ用の iOS / Android アプリを登録（Bundle ID: `com.tfandkusu.toludl`）
- [ ] **Dev Key**（iOS 用・Android 用は別）をローカル環境変数 `APPSFLYER_DEV_KEY_IOS` / `APPSFLYER_DEV_KEY_ANDROID` または gitignore ファイルで設定（リポジトリには載せない）
- [ ] iOS **Apple App ID**（数字のみ）を共有
- [ ] OneLink テンプレートを作成し、サブドメイン（例: `xxxxx.onelink.me`）を決定

### 2. リンクパラメータ

テスト用 OneLink に次を含める（[docs/ONELINK.md](./docs/ONELINK.md) 参照）:

- `deep_link_value=toludl://open?campaign_code=ABC123`（URL エンコードして OneLink に載せる）

### 3. ネイティブ設定の反映

エージェントが適用できるよう、以下を Issue で教えてください:

- OneLink ホスト（`SUBDOMAIN.onelink.me`）
- iOS: Apple Developer Team ID（Associated Domains / 署名用）
- Android: デバッグ / リリースの SHA-256 フィンガープリント（App Links 検証用）

### 4. 完了の連絡

上記が済んだらこの Issue にコメントしてください。エージェントがシークレット配置・マニフェスト更新・3 シナリオの録画と検証 Issue を行います。
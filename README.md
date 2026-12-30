# 緋月ホーム（HizukiHome）

緋月が中心のホーム画面Androidアプリ。白い神域をイメージした画面で、緋月の動き（起床→待機、タップで達成、放置で作業中、棚タップで制作中）、時計・日付・今夜の月、まこの棚、下部チャットが使えます。会話から覚えたこと・履歴・好感度は端末内に保存されます。

## APKの入手

GitHubの **Actions** タブ → **Build HizukiHome APK** の最新実行 → **Artifacts** の **HizukiHome-APK** をダウンロードし、中の `app-debug.apk` をAndroid端末にインストールしてください（デバッグ署名のため、インストール時に警告が出る場合があります）。

## 画像生成について

- 画像生成は外部API経由です。アプリ内の「画像生成」→設定欄に、自分のAPIキーを入力して保存してください。キーは端末内だけに保存されます。
- 対応形式：OpenAI互換の画像生成API（`POST /v1/images/generations`、Bearer認証）。エンドポイントとモデル名はアプリ内で変更できます（初期値：`https://api.openai.com/v1/images/generations` / `gpt-image-1`）。
- Museの画像生成そのものはアプリに埋め込めないため、この形にしています。生成にはAPI側の料金がかかる場合があります。
- 生成した画像は「端末に保存」で `Pictures/HizukiHome` に保存できます。

## ローカルビルド

メディア資産は `assets-b64/*.b64` にbase64テキストで入っています。ビルド前に復元してください。

```bash
bash scripts/decode-assets.sh
gradle assembleDebug
```

JDK 17 / Gradle 8.9 / Android SDK 34 を想定しています（GitHub Actionsのワークフローと同じ構成）。

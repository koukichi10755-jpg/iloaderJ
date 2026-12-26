# iloaderJ

<p align="center">
  <strong style="font-size:2em">✦ iloaderJ</strong><br />
  <strong>Spatial iOS App Launcher</strong><br />
  a-Shell向け・ガラス＆ネオン調のサイドロード補助ランチャー
</p>

<p align="center">
  <img alt="iOS" src="https://img.shields.io/badge/platform-iOS-0A84FF?logo=apple&logoColor=white" />
  <img alt="a-Shell" src="https://img.shields.io/badge/runtime-a--Shell-00C7D4" />
  <img alt="Shell" src="https://img.shields.io/badge/shell-POSIX%20sh-14C89B" />
  <img alt="UI" src="https://img.shields.io/badge/UI-Vanilla%20HTML%2FCSS%2FJS-5E72EB" />
</p>

---

## 概要

**iloaderJ** は、a-Shell / a-Shell mini から利用する、サイドロード関連アプリの公式配布元を確認するランチャーです。漆黒の背景、シアン＆ブルーのオーロラグロー、ガラス調カード、CSS 3Dチルトを組み合わせた単一HTMLのUIを採用しています。

アプリを選ぶと、公開されている公式リリース情報からIPAアセットを検索し、ファイル名・サイズ・配布元を確認できるリンクを表示します。**iloaderJ自身は署名・再署名・iOSへのインストール・ペアリングを実行しません。**

## インストール

a-Shellで次のコマンドを実行します。

```sh
curl -fsSL https://raw.githubusercontent.com/koukichi10755-jpg/iloaderJ/main/install.sh | sh
```

> **URLに関する注意：** `https://githubusercontent.com` はこのリポジトリのinstall.shを指す有効なRawファイルURLではありません。上記の `raw.githubusercontent.com` を使用してください。インストーラーは `TERM_PROGRAM=a-Shell` の環境でのみ処理を行います。

インストール後は次のコマンドで起動します。

```sh
$HOME/Documents/bin/iloaderj
```

インストーラーはHTMLを `~/Documents/.iloaderj/index.html` に配置し、Python標準ライブラリのHTTPサーバーを `127.0.0.1:8765` で起動して、a-Shellの `internalbrowser` で開きます。次回以降も `iloaderj` コマンドで起動できます（`~/Documents/bin` がPATHに含まれていない場合は上記の絶対パスを使用してください）。

## 7ステップの利用ガイド

<details>
<summary><strong>Step 1 — a-Shellでインストーラーを実行</strong></summary>

a-Shell / a-Shell mini のターミナルで、上記のRaw URLを使ったcurlコマンドを実行します。未確認の短縮URLや、内容を確認していない `curl | sh` は使用しないでください。
</details>

<details>
<summary><strong>Step 2 — iloaderJを起動</strong></summary>

初回はインストーラーがHTMLを配置し、ローカルHTTPサーバーを起動して `internalbrowser` で開きます。次回からは `iloaderj` コマンドで起動できます。サーバーが停止している場合は同じコマンドを再実行してください。
</details>

<details>
<summary><strong>Step 3 — デバイスのペアリングを確認</strong></summary>

画面上部の「デバイス：未ペアリング」表示は、iloaderJがペアリング状態を検出できないことを示します。ボタンから案内を開き、利用中のiOSバージョンと公式ツールの手順を確認してください。

一般的な確認事項：
1. 端末の設定でデベロッパモードが利用可能か確認します。
2. 必要なネットワーク/VPN構成がある場合は、使用する公式ツールの説明を確認してから設定します。
3. iOSと公式ツールに表示されるペアリング手順・確認コードを照合します。確認コードや端末の認証情報を他人に共有しないでください。

このページからペアリング操作、6桁コードの取得・検証、ペアリング完了判定はできません。画面上の案内はバージョンによって異なります。
</details>

<details>
<summary><strong>Step 4 — 4つのカードから構成を選択</strong></summary>

- **LiveContainer + SideStore** — 2つの公式プロジェクトを順番に確認するガイドです。組み合わせ済みの単一IPAが存在するという意味ではありません。
- **LiveContainer** — LiveContainerの公式リリースを確認します。
- **SideStore** — SideStoreの公式リリースを確認します。
- **AltStore** — AltStoreの公式配布情報を確認します。

カードの選択は、リリース情報を検索する対象を決めるものです。
</details>

<details>
<summary><strong>Step 5 — Installで公式IPAを確認</strong></summary>

Installを押すと、選択したプロジェクトの公開GitHub Releases APIを確認します。IPAアセットが見つかった場合はファイル名・サイズとダウンロードリンクを表示します。リンクを開く前に配布元とファイル名を確認してください。

iloaderJはIPAを自動取得して署名・インストールするものではありません。ダウンロード後の作業は、利用する署名・インストールツールの公式手順に従ってください。
</details>

<details>
<summary><strong>Step 6 — インストール後の信頼設定を確認</strong></summary>

利用するツールや署名方式によっては、iOSの「設定」内で開発元やプロファイルの確認が必要になる場合があります。一般に「設定 ＞ 一般 ＞ VPNとデバイス管理」などに表示される発行元・署名情報を確認し、**自分が信頼できると確認したものだけ**許可してください。項目名や手順はiOSバージョンや配布方式によって異なります。

iloaderJから設定アプリを操作したり、信頼操作を自動実行したりすることはできません。
</details>

<details>
<summary><strong>Step 7 — 対応アプリを起動</strong></summary>

アプリのインストールと初回起動が完了した後、ホーム画面から起動してください。ランチャーの起動リンクは対応するURLスキームを端末が処理できる場合に限り動作します。未対応・変更済みのURLスキームでは起動しません。
</details>

## 対応アプリと公式配布元

| 選択肢 | 公式配布元 |
|---|---|
| LiveContainer | [LiveContainer Releases](https://github.com/LiveContainer/LiveContainer/releases) |
| SideStore | [SideStore Releases](https://github.com/SideStore/SideStore/releases) |
| AltStore | [AltStore公式サイト](https://altstore.io/) |

## 署名・アプリ数・有効期間について

Apple Accountの無料署名には、署名の有効期間やインストール可能数などの制約があります。SideStoreやLiveContainerは利用方法を補助するツールですが、Appleの署名・プロビジョニング要件そのものを無効化するものではありません。**3アプリ制限や7日制限を必ず回避できるという保証はありません。** 制約はアカウント種別、iOSバージョン、証明書、利用する構成によって異なります。

## 技術構成

- `install.sh` — POSIX `sh` インストーラー。a-Shell環境チェック、複数配信元からのHTML取得、起動コマンド登録を行います。
- `index.html` — 単一HTML。インラインCSS、Vanilla JavaScript、CSS 3Dカード、タッチ/デバイス傾き演出、公式リリース情報の表示を含みます。
- ローカルサーバー — Python標準ライブラリの `http.server` を使用します。pipパッケージは不要です。

## トラブルシューティング

- **コマンドが見つからない：** `$HOME/Documents/bin/iloaderj` の絶対パスで起動してください。
- **画面が開かない：** a-Shellで `python3` と `internalbrowser` が利用可能か確認し、起動コマンドを再実行してください。
- **IPAが表示されない：** 最新リリースにIPAがない、GitHub APIの制限に達した、または通信に失敗した可能性があります。各プロジェクトの公式リリースページを確認してください。
- **インストールや起動ができない：** 対象アプリの公式導入手順、iOS互換性、署名状態を確認してください。

## 免責事項

iloaderJは独立したコミュニティ製ランチャーであり、Apple、AltStore、SideStore、LiveContainerとは提携していません。各名称・商標は各権利者に帰属します。IPAを取得・利用する前に、配布元、利用条件、必要な権限を確認してください。署名失効、アプリの互換性、データ損失、端末の動作について保証しません。

## ライセンス

ライセンスは未設定です。再配布・改変の前に、リポジトリで適用されるライセンスを確認してください。

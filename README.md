# iloaderJ

<p align="center">
  <img src="icon.png" width="144" alt="iloaderJ アイコン" />
</p>

<p align="center">
  <strong>iOS向けサイドロード・ランチャー</strong><br />
  a-Shell上で動く、ガラス・ネオン調のIPA取得ランチャー
</p>

<p align="center">
  <img alt="iOS" src="https://img.shields.io/badge/platform-iOS-0A84FF?logo=apple&logoColor=white" />
  <img alt="a-Shell" src="https://img.shields.io/badge/runtime-a--Shell-00C7D4" />
  <img alt="Shell" src="https://img.shields.io/badge/shell-POSIX%20sh-14C89B" />
  <img alt="UI" src="https://img.shields.io/badge/UI-Vanilla%20HTML%2FCSS%2FJS-5E72EB" />
</p>

---

## 概要

**iloaderJ** は、a-Shell / a-Shell mini から利用する、サイドロード関連アプリの配布元を選択するランチャーです。漆黒の背景、ブルー＆シアンのオーロラグロー、ガラス調カードを組み合わせた単一HTMLのUIを採用します。

アプリを選択すると、公式リリース情報からIPAアセットを探し、ダウンロード先を案内します。iloaderJ自体がApple Accountで署名したり、IPAを再署名したり、iOSへ直接インストールしたりするものではありません。

## インストール

a-Shellで次のコマンドを実行してください。

```sh
curl -fsSL https://raw.githubusercontent.com/koukichi10755-jpg/iloaderJ/main/install.sh | sh
```

> **URLについて：** `https://githubusercontent.com` はこのリポジトリのinstall.shを指す有効なRawファイルURLではありません。上記の `raw.githubusercontent.com` を使用してください。インストーラーはa-Shell以外の環境ではファイルを配置しません。

## 対応アプリ

| アプリ | 説明 | 公式配布元 |
|---|---|---|
| **LiveContainer + SideStore** | SideStoreとLiveContainerを併用する構成。リリースに組み合わせ版IPAがある場合に取得します。 | [LiveContainer Releases](https://github.com/LiveContainer/LiveContainer/releases) |
| **LiveContainer** | LiveContainer単体版。既存の署名・インストール環境に追加する用途です。 | [LiveContainer Releases](https://github.com/LiveContainer/LiveContainer/releases) |
| **SideStore** | SideStoreのリリースIPAを取得する構成です。 | [SideStore Releases](https://github.com/SideStore/SideStore/releases) |
| **AltStore** | AltStore公式配布ページへ案内します。配布形式や導入条件は公式情報を確認してください。 | [altstore.io](https://altstore.io/) |

### 署名・インストール制限について

Apple Accountの無料署名には、署名の有効期間やインストール可能数などの制約があります。SideStoreやLiveContainerは利用方法を変えるツールですが、Appleの署名・プロビジョニング要件そのものを無効化するものではありません。**3アプリ制限や7日制限を必ず回避できる、という保証はありません。** 実際の制約はアカウント種別、iOSバージョン、証明書、利用する構成によって異なります。

## 使い方

1. a-Shellで上記のインストールコマンドを実行します。
2. ランチャー画面で4つのアプリから1つを選択します。
3. **Install** をタップして、対象の公式リリース情報を確認します。
4. IPAが見つかった場合は、表示されたファイル名・配布元を確認してダウンロードします。
5. ダウンロード後は、対応する署名・インストール手段の公式手順に従ってください。

## 動作と制限

- インストーラーはPOSIX `sh` で動作する構成です。PythonやXcodeプロジェクトは必要ありません。
- UIは単一の `index.html`（インラインCSS / Vanilla JavaScript）で構成します。
- IPAの取得は公式GitHub Releases API等の公開情報を参照します。API制限、通信状況、リリース資産の変更により取得できない場合があります。
- GitHub APIからIPAを検出できない場合は、各プロジェクトの公式リリースページへ案内します。未確認のミラーや第三者配布サイトからは取得しないでください。
- ブラウザやa-Shellの仕様により、ダウンロードの保存先・確認表示は環境ごとに異なる場合があります。
- iOSのペアリングやインストールは、ダウンロード後に利用者が対応ツールで行います。iloaderJは自動インストールを保証しません。

## リポジトリ構成

```text
iloaderJ/
├── README.md
├── install.sh
├── index.html
└── icon.png
```

## 公式リンク

- [LiveContainer](https://github.com/LiveContainer/LiveContainer)
- [SideStore](https://github.com/SideStore/SideStore)
- [AltStore](https://altstore.io/)
- [a-Shell](https://github.com/holzschu/a-Shell)

## 免責事項

iloaderJは独立したコミュニティ製ランチャーであり、Apple、AltStore、SideStore、LiveContainerとは提携していません。各名称・商標は各権利者に帰属します。IPAを取得・利用する前に、配布元、利用条件、必要な権限を確認してください。署名失効、アプリの互換性、データ損失、端末の動作について保証しません。

## ライセンス

ライセンスは未設定です。再配布・改変の前に、リポジトリで適用されるライセンスを確認してください。

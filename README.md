# iloaderJ

<p align="center">
  <img src="icon.png" width="120" alt="iloaderJ アイコン" />
</p>

<p align="center">
  <strong>iOS向けネイティブ・サイドロード構成ガイド</strong><br />
  a-Shell に依存しない、SwiftUIベースのiOSアプリ
</p>

<p align="center">
  <img alt="iOS 27+" src="https://img.shields.io/badge/iOS-27%2B-0A84FF?logo=apple&logoColor=white" />
  <img alt="SwiftUI" src="https://img.shields.io/badge/UI-SwiftUI-00C7D4?logo=swift&logoColor=white" />
  <img alt="GitHub Actions" src="https://img.shields.io/badge/Build-GitHub_Actions-2088FF?logo=githubactions&logoColor=white" />
</p>

---

## 概要

**iloaderJ** は、iOS上でサイドロード関連の構成を選び、セットアップ情報を確認するためのネイティブアプリを目指すプロジェクトです。ターミナルアプリや a-Shell を起動せず、ホーム画面から通常のiOSアプリとして利用する設計です。

このリポジトリの初期実装は、ガラス調のUI、構成選択、IPAファイルの選択、セットアップ案内、および将来の署名・インストールエンジン用インターフェースを提供します。**初期版のエンジンはモックであり、Apple Account認証、IPA再署名、アプリのインストール、PC不要ペアリングを実行するものではありません。**

## 主な特徴

- **スタンドアロンUI**：アプリ本体はSwiftUIで構成。a-Shellや外部ターミナルは不要です。
- **構成を選択**：SideStore + LiveContainer、SideStore、AltStore、カスタムIPAの4項目を選べます。
- **カスタムIPA選択**：iOS標準のファイルピッカーでIPAファイルを選択できます。選択は行いますが、初期版では署名・インストールしません。
- **セットアップガイド**：ペアリングやWireGuardに関する確認事項をアプリ内で案内します。
- **拡張可能なエンジン**：SideloadEngineProtocolを境界として、将来の実装を差し替えられます。
- **ガラス・ネオンUI**：漆黒の背景、ブルー／シアンのグロー、マテリアル、スプリングアニメーション、触覚フィードバックを採用。

### 選べる構成

| 構成 | 用途 |
|---|---|
| SideStore + LiveContainer | SideStoreとLiveContainerを組み合わせる構成 |
| SideStore | SideStoreを利用する構成 |
| AltStore | AltStoreを利用する従来型の構成 |
| カスタムIPA | Filesから任意のIPAファイルを選択 |

> Appleの無料開発用署名には有効期限やインストール数などの制約があります。LiveContainer等の構成も、Appleの署名・プロビジョニング要件そのものを無効化するものではありません。制限回避を保証するものではありません。

## インストール

### GitHub ActionsからIPAを取得

1. リポジトリの **Actions** タブを開きます。
2. Build iOS IPA ワークフローの成功した実行を選択します。
3. **Artifacts** から iloaderJ-ipa をダウンロードします。
4. ZIPを展開し、iloaderJ.ipa を取得します。
5. 対応する署名・インストールツールを使って、利用者自身の判断で端末へインストールします。

Actionsで生成するIPAは**未署名**です。未署名IPAは通常、そのままiOS端末へインストールして起動することはできません。利用する配布・署名手段の要件を確認してください。

### 自分でビルド

必要なもの：

- macOS
- iOS SDKを含むXcode
- Appleの開発ツール一式

~~~bash
git clone https://github.com/koukichi10755-jpg/iloaderJ.git
cd iloaderJ

xcodebuild \
  -project iloaderJ.xcodeproj \
  -scheme iloaderJ \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
~~~

> このコマンドは、Xcodeプロジェクトと共有スキームがリポジトリに追加された後に使用できます。初期ソース一式だけの段階では、まだXcodeプロジェクトは含まれていません。

## 初回セットアップガイド

1. アプリを起動し、利用する構成カードを選択します。
2. 「セットアップガイド」を開き、選択した構成に対応する公式ドキュメントを確認します。
3. カスタムIPAを扱う場合は、ファイル選択画面から対象ファイルを選びます。
4. 実際の署名・インストールを行う場合は、信頼できる署名ツールと公式の手順を利用してください。

### ペアリングについて

iOSのペアリングやDeveloper Modeの設定項目は、iOSのバージョン、端末、管理状態によって異なります。「設定 ＞ プライバシーとセキュリティ ＞ デベロッパモード」など、端末上に実際に表示される項目を確認してください。「Pair with ...」という項目がすべての端末に存在する、またはPCなしで自己ペアリングできるとは保証しません。

### WireGuardについて

WireGuardの接続には、別途正しいトンネル設定と対応アプリが必要です。iloaderJの初期版はVPNトンネルを作成・起動・検証しません。URLスキーム連携も、インストール済みアプリが対応する場合に限られます。

## プロジェクト構成

~~~text
.
├── .github/
│   └── workflows/
│       └── build-ipa.yml
├── Sources/
│   ├── iloaderJApp.swift
│   ├── ContentView.swift
│   ├── SetupSheetView.swift
│   └── SideloadEngine.swift
└── README.md
~~~

## 開発状況と制限

| 機能 | 初期版 |
|---|---|
| ネイティブSwiftUI画面 | 実装対象 |
| 構成カード選択 | 実装対象 |
| IPAファイル選択 | 実装対象 |
| セットアップ説明 | ガイド表示のみ |
| 署名・インストールエンジン | モック |
| Apple Accountログイン | 未実装 |
| WireGuardの起動・接続確認 | 未実装 |
| PC不要ペアリング | 未実装・保証なし |

## 免責事項

iloaderJは学習・開発目的のプロジェクトです。Apple、SideStore、AltStore、LiveContainer、WireGuardとは提携していません。各製品名・商標はそれぞれの権利者に帰属します。

利用者は、使用するIPA、証明書、プロビジョニングプロファイル、アカウント、および配布方法について必要な権利と許可を確認してください。第三者アプリの利用規約、Appleの利用条件、地域の法令を遵守してください。本ソフトウェアは現状有姿で提供され、データ損失、端末の不具合、署名失効、アプリの動作について保証しません。

## ライセンス

ライセンスは未設定です。再配布・改変を行う前に、リポジトリで適用されるライセンスを確認してください。

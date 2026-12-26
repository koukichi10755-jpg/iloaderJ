#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini

printf '%s\n' "iloaderJ セットアップを開始します..."

ok=1
OWNER="koukichi10755-jpg"
REPO="iloaderJ"
BRANCH="main"
DOCS_DIR="$HOME/Documents"
BASE_DIR="$DOCS_DIR/.iloaderj"
BIN_DIR="$DOCS_DIR/bin"
INDEX_FILE="$BASE_DIR/index.html"
SERVER_FILE="$BASE_DIR/server.py"
LAUNCHER="$BIN_DIR/iloaderj"
RAW_URL="https://raw.githubusercontent.com/$OWNER/$REPO/$BRANCH/index.html"
CDN_URL="https://cdn.jsdelivr.net/gh/$OWNER/$REPO@$BRANCH/index.html"

printf '%s\n' "[1/5] 保存先を確認しています..."
if [ ! -d "$DOCS_DIR" ]; then
  if ! mkdir -p "$DOCS_DIR"; then
    printf '%s\n' "エラー: Documents フォルダを作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ] && [ ! -w "$DOCS_DIR" ]; then
  printf '%s\n' "エラー: Documents に書き込めません。"
  ok=0
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[2/5] インストール先を作成しています..."
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "エラー: インストール先を作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[3/5] index.html を取得しています..."
  downloaded=0
  if command -v curl >/dev/null 2>&1; then
    if curl -fLsS --retry 2 "$RAW_URL" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
      downloaded=1
      printf '%s\n' "GitHub Raw から取得しました。"
    else
      rm -f "$INDEX_FILE"
      printf '%s\n' "GitHub Raw に失敗。jsDelivr に切り替えます..."
      if curl -fLsS --retry 2 "$CDN_URL" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
        downloaded=1
        printf '%s\n' "jsDelivr から取得しました。"
      fi
    fi
  else
    printf '%s\n' "エラー: curl が見つかりません。"
  fi
  if [ "$downloaded" -ne 1 ]; then
    printf '%s\n' "エラー: index.html を取得できませんでした。"
    ok=0
  else
    FILE_BYTES=$(wc -c < "$INDEX_FILE" | tr -d ' ')
    printf '%s\n' "index.html のサイズ: ${FILE_BYTES} bytes"
    if [ ! -s "$INDEX_FILE" ]; then
      printf '%s\n' "エラー: index.html が空です。"
      ok=0
    fi
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[4/5] Python サーバースクリプトを生成しています..."
  if ! printf '%s\n' \
    '#!/usr/bin/env python3' \
    'from functools import partial' \
    'from http.server import SimpleHTTPRequestHandler' \
    'from pathlib import Path' \
    'from socketserver import TCPServer' \
    'import os' \
    'import threading' \
    'import time' \
    '' \
    'HOST = "127.0.0.1"' \
    'PORT = 8765' \
    'WEB_DIR = Path.home() / "Documents" / ".iloaderj"' \
    'URL = "http://127.0.0.1:8765/"' \
    '' \
    'class ReusableTCPServer(TCPServer):' \
    '    allow_reuse_address = True' \
    '' \
    'handler = partial(SimpleHTTPRequestHandler, directory=str(WEB_DIR))' \
    'server = ReusableTCPServer((HOST, PORT), handler)' \
    'print(f"iloaderJ: {URL} で待ち受けます", flush=True)' \
    '' \
    'def serve():' \
    '    try:' \
    '        server.serve_forever()' \
    '    except BaseException as error:' \
    '        print(f"iloaderJ: HTTPサーバーでエラーが発生しました: {error}", flush=True)' \
    '        raise' \
    '' \
    'thread = threading.Thread(target=serve, daemon=True)' \
    'thread.start()' \
    '' \
    'try:' \
    '    time.sleep(0.2)' \
    '    result = os.system("internalbrowser http://127.0.0.1:8765/")' \
    '    if result != 0:' \
    '        print(f"iloaderJ: internalbrowser が終了コード {result} を返しました。openurl を試します。", flush=True)' \
    '        fallback_result = os.system("openurl http://127.0.0.1:8765/")' \
    '        if fallback_result != 0:' \
    '            print(f"iloaderJ: openurl も終了コード {fallback_result} で失敗しました。Safariで {URL} を開いてください。", flush=True)' \
    '    while True:' \
    '        time.sleep(1)' \
    'except KeyboardInterrupt:' \
    '    print("iloaderJ: サーバーを終了します", flush=True)' \
    'finally:' \
    '    server.shutdown()' \
    '    server.server_close()' > "$SERVER_FILE"; then
    printf '%s\n' "エラー: server.py を作成できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[5/5] Python 起動ファイルを配置しています..."
  if ! cp "$SERVER_FILE" "$LAUNCHER"; then
    printf '%s\n' "エラー: Documents/bin/iloaderj を作成できませんでした。"
    ok=0
  elif ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動ファイルに実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "セットアップ完了しました。"
  printf '%s\n' "HTML: $INDEX_FILE"
  printf '%s\n' "Python サーバー: $SERVER_FILE"
  printf '%s\n' "起動コマンド: $LAUNCHER"
  printf '%s\n' "サーバー停止: a-Shell で Ctrl+C"
  python3 "$SERVER_FILE"
else
  printf '%s\n' "セットアップ未完了です。上のエラーを確認してください。"
fi

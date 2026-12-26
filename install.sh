#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini
# No exit, cd, heredoc, background shell job, or python3 -c.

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

printf '%s\n' "[1/6] 保存先を確認しています..."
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
  printf '%s\n' "[2/6] インストール先フォルダを作成しています..."
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "エラー: インストール先を作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[3/6] index.html をダウンロードしています..."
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
  elif [ ! -s "$INDEX_FILE" ]; then
    printf '%s\n' "エラー: index.html が空ファイルです。"
    ok=0
  else
    FILE_BYTES=$(wc -c < "$INDEX_FILE" | tr -d ' ')
    printf '%s\n' "確認完了: index.html は空ではありません（${FILE_BYTES} bytes）。"
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[4/6] ローカル HTTP サーバーの Python ファイルを作成しています..."
  if ! printf '%s\n' \
    'from functools import partial' \
    'from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer' \
    'from pathlib import Path' \
    'import subprocess' \
    '' \
    'HOST = "127.0.0.1"' \
    'PORT = 8765' \
    'WEB_DIR = Path(__file__).resolve().parent' \
    '' \
    'class LocalHTTPServer(ThreadingHTTPServer):' \
    '    allow_reuse_address = True' \
    '' \
    'handler = partial(SimpleHTTPRequestHandler, directory=str(WEB_DIR))' \
    'server = LocalHTTPServer((HOST, PORT), handler)' \
    'print("iloaderJ: http://127.0.0.1:8765/ で待ち受けます", flush=True)' \
    'try:' \
    '    subprocess.Popen(["internalbrowser", "http://127.0.0.1:8765/"])' \
    'except OSError as error:' \
    '    print("iloaderJ: internalbrowser を起動できません: " + str(error), flush=True)' \
    '    print("Safari で http://127.0.0.1:8765/ を開いてください", flush=True)' \
    'try:' \
    '    server.serve_forever()' \
    'except KeyboardInterrupt:' \
    '    print("\\niloaderJ: サーバーを終了します", flush=True)' \
    'finally:' \
    '    server.server_close()' > "$SERVER_FILE"; then
    printf '%s\n' "エラー: server.py を作成できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[5/6] 起動コマンドを作成しています..."
  if ! printf '%s\n' \
    '#!/bin/sh' \
    'python3 "$HOME/Documents/.iloaderj/server.py"' > "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドを作成できませんでした。"
    ok=0
  elif ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドに実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[6/6] セットアップが完了しました。"
  printf '%s\n' "HTML: $INDEX_FILE"
  printf '%s\n' "Python サーバー: $SERVER_FILE"
  printf '%s\n' "起動コマンド: $LAUNCHER"
  printf '%s\n' "ローカル URL: http://127.0.0.1:8765/"
  printf '%s\n' "iloaderJ を起動します。サーバー停止は a-Shell で Ctrl+C です。"
  sh "$LAUNCHER"
else
  printf '%s\n' "セットアップ未完了です。上のエラーを確認してください。"
fi

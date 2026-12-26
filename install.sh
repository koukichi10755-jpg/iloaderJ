#!/bin/sh
# iloaderJ installer / launcher for a-Shell and a-Shell mini
# POSIX sh: intentionally no cd, exit, or here-document.

printf '%s\n' "iloaderJ セットアップを開始します..."

ok=1
OWNER="koukichi10755-jpg"
REPO="iloaderJ"
BRANCH="main"
DOCS_DIR="$HOME/Documents"
BASE_DIR="$DOCS_DIR/.iloaderj"
BIN_DIR="$DOCS_DIR/bin"
INDEX_FILE="$BASE_DIR/index.html"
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
  printf '%s\n' "[2/5] インストール先フォルダを作成しています..."
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "エラー: インストール先を作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[3/5] index.html をダウンロードしています..."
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
  printf '%s\n' "[4/5] 起動コマンドを作成しています..."
  if ! printf '%s\n' \
    '#!/bin/sh' \
    'DOCS_DIR="$HOME/Documents"' \
    'WEB_DIR="$DOCS_DIR/.iloaderj"' \
    'INDEX_FILE="$WEB_DIR/index.html"' \
    'if [ ! -s "$INDEX_FILE" ]; then' \
    '  printf "%s\\n" "iloaderJ: index.html がありません。インストーラーを再実行してください。"' \
    'else' \
    '  if ! command -v python3 >/dev/null 2>&1; then' \
    '    printf "%s\\n" "エラー: python3 が見つかりません。a-Shell の Python 環境を確認してください。"' \
    '  else' \
    '    if ! curl -fsS "http://127.0.0.1:8765/" >/dev/null 2>&1; then' \
    '      python3 -m http.server 8765 --bind 127.0.0.1 --directory "$WEB_DIR" >/dev/null 2>&1 &' \
    '      SERVER_PID=$!' \
    '      sleep 1' \
    '    fi' \
    '    if curl -fsS "http://127.0.0.1:8765/" >/dev/null 2>&1; then' \
    '      if command -v internalbrowser >/dev/null 2>&1; then' \
    '        internalbrowser "http://127.0.0.1:8765/"' \
    '      else' \
    '        printf "%s\\n" "internalbrowser がありません。Safari で http://127.0.0.1:8765/ を開いてください。"' \
    '      fi' \
    '    else' \
    '      printf "%s\\n" "エラー: ローカル HTTP サーバーを起動できませんでした。"' \
    '      printf "%s\\n" "ポート 8765 が使用中でないか、python3 が動作するか確認してください。"' \
    '    fi' \
    '  fi' \
    'fi' > "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドを作成できませんでした。"
    ok=0
  elif ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドに実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[5/5] インストールが完了しました。"
  printf '%s\n' "HTML: $INDEX_FILE"
  printf '%s\n' "起動: $LAUNCHER"
  printf '%s\n' "ローカル URL: http://127.0.0.1:8765/"
  printf '%s\n' "iloaderJ を起動します..."
  sh "$LAUNCHER"
else
  printf '%s\n' "セットアップ未完了です。上のエラーを確認してください。"
fi

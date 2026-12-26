#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini
# POSIX sh compatible. Installs a local HTML launcher and Python stdlib server.
# Signing, installation and Apple's provisioning limits are not bypassed.

ok=1
OWNER="koukichi10755-jpg"
REPO="iloaderJ"
BRANCH="main"
BASE_DIR="$HOME/Documents/.iloaderj"
BIN_DIR="$HOME/Documents/bin"
INDEX_FILE="$BASE_DIR/index.html"
LAUNCHER="$BIN_DIR/iloaderj"

if [ "${TERM_PROGRAM:-}" != "a-Shell" ]; then
  printf '%s\n' "iloaderJ: a-Shell / a-Shell mini のターミナルから実行してください。"
  ok=0
fi

if [ "$ok" -eq 1 ]; then
  if ! command -v curl >/dev/null 2>&1; then
    printf '%s\n' "iloaderJ: curl が見つかりません。"
    ok=0
  fi
  if ! command -v python3 >/dev/null 2>&1; then
    printf '%s\n' "iloaderJ: Python 3 が見つかりません。a-Shell の Python 対応を確認してください。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "iloaderJ: 保存先フォルダを作成できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  downloaded=0
  if curl -fLsS "https://raw.githubusercontent.com/$OWNER/$REPO/$BRANCH/index.html" -o "$INDEX_FILE"; then
    downloaded=1
  elif curl -fLsS "https://cdn.jsdelivr.net/gh/$OWNER/$REPO@$BRANCH/index.html" -o "$INDEX_FILE"; then
    downloaded=1
  elif curl -fLsS "https://raw.githack.com/$OWNER/$REPO/$BRANCH/index.html" -o "$INDEX_FILE"; then
    downloaded=1
  fi
  if [ "$downloaded" -ne 1 ]; then
    printf '%s\n' "iloaderJ: index.html の取得に失敗しました。通信状態と公開リポジトリを確認してください。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if ! printf '%s\n' '#!/bin/sh' 'BASE_DIR="$HOME/Documents/.iloaderj"' 'if ! command -v python3 >/dev/null 2>&1; then' '  printf "%s\n" "iloaderJ: Python 3 が見つかりません。"' 'else' '  running=0' '  if command -v curl >/dev/null 2>&1 && curl -fsS "http://127.0.0.1:8765/" >/dev/null 2>&1; then running=1; fi' '  if [ "$running" -ne 1 ]; then' '    python3 -m http.server 8765 --bind 127.0.0.1 --directory "$BASE_DIR" >/dev/null 2>&1 &' '    sleep 1' '  fi' '  if command -v internalbrowser >/dev/null 2>&1; then' '    internalbrowser "http://127.0.0.1:8765/"' '  else' '    printf "%s\n" "iloaderJ: a-Shell の internalbrowser が見つかりません。"' '  fi' 'fi' > "$LAUNCHER"; then
    printf '%s\n' "iloaderJ: 起動コマンドを作成できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "iloaderJ: 起動コマンドに実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "iloaderJ をインストールしました。"
  printf '%s\n' "起動コマンド: $LAUNCHER"
  printf '%s\n' "ローカル URL: http://127.0.0.1:8765/"
  if command -v python3 >/dev/null 2>&1; then
    python3 -m http.server 8765 --bind 127.0.0.1 --directory "$BASE_DIR" >/dev/null 2>&1 &
    sleep 1
  fi
  if command -v internalbrowser >/dev/null 2>&1; then
    internalbrowser "http://127.0.0.1:8765/"
  else
    printf '%s\n' "a-Shell の internalbrowser が見つかりません。"
  fi
else
  printf '%s\n' "iloaderJ のインストールは完了していません。"
fi

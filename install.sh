#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini
# POSIX sh / dash compatible. Installs a local HTML launcher only.
# It does not bypass Apple signing, app-count, or provisioning limits.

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
  elif curl -fLsS "https://github.com/$OWNER/$REPO/raw/refs/heads/$BRANCH/index.html" -o "$INDEX_FILE"; then
    downloaded=1
  fi
  if [ "$downloaded" -ne 1 ]; then
    printf '%s\n' "iloaderJ: index.html の取得に失敗しました。通信状態と公開リポジトリを確認してください。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if ! printf '%s\n' '#!/bin/sh' 'INDEX_FILE="$HOME/Documents/.iloaderj/index.html"' 'if command -v internalbrowser >/dev/null 2>&1; then' '  internalbrowser "file://$INDEX_FILE"' 'elif command -v openurl >/dev/null 2>&1; then' '  openurl "file://$INDEX_FILE"' 'else' '  printf "%s\n" "iloaderJ: internalbrowser / openurl が見つかりません。"' 'fi' > "$LAUNCHER"; then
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
  if command -v internalbrowser >/dev/null 2>&1; then
    internalbrowser "file://$INDEX_FILE"
  elif command -v openurl >/dev/null 2>&1; then
    openurl "file://$INDEX_FILE"
  else
    printf '%s\n' "ブラウザ起動コマンドがありません。a-Shell の internalbrowser / openurl を確認してください。"
  fi
else
  printf '%s\n' "iloaderJ のインストールは完了していません。"
fi

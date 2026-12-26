#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini
# Installs the local HTML launcher only. It does not sign or install IPA files.

ok=1
REPO_OWNER="koukichi10755-jpg"
REPO_NAME="iloaderJ"
BRANCH="main"
BASE_DIR="$HOME/Documents/.iloaderj"
BIN_DIR="$HOME/Documents/bin"
INDEX_FILE="$BASE_DIR/index.html"
LAUNCHER="$BIN_DIR/iloaderj"

if [ "${TERM_PROGRAM:-}" != "a-Shell" ]; then
  printf '%s\n' "iloaderJ: a-Shell から実行してください。"
  ok=0
fi

if [ "$ok" -eq 1 ]; then
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "iloaderJ: 保存先フォルダを作成できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if curl -fLsS "https://raw.githubusercontent.com/$REPO_OWNER/$REPO_NAME/$BRANCH/index.html" -o "$INDEX_FILE"; then
    :
  elif curl -fLsS "https://cdn.jsdelivr.net/gh/$REPO_OWNER/$REPO_NAME@$BRANCH/index.html" -o "$INDEX_FILE"; then
    :
  elif curl -fLsS "https://github.com/$REPO_OWNER/$REPO_NAME/raw/refs/heads/$BRANCH/index.html" -o "$INDEX_FILE"; then
    :
  else
    printf '%s\n' "iloaderJ: index.html の取得に失敗しました。ネットワークと公開状態を確認してください。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if ! printf '%s\n' '#!/bin/sh' 'navigator "$HOME/Documents/.iloaderj/index.html"' > "$LAUNCHER"; then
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
  printf '%s\n' "起動: $LAUNCHER"
  if command -v navigator >/dev/null 2>&1; then
    navigator "$INDEX_FILE"
  else
    printf '%s\n' "navigator コマンドが見つかりません。a-Shell内で iloaderj を実行してください。"
  fi
else
  printf '%s\n' "iloaderJ のインストールは完了していません。"
fi

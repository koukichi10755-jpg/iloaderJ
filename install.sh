#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini

printf '%s\n' "iloaderJ をセットアップ中..."

ok=1
OWNER="koukichi10755-jpg"
REPO="iloaderJ"
BRANCH="main"
DOCS_DIR="$HOME/Documents"
BASE_DIR="$DOCS_DIR/.iloaderj"
BIN_DIR="$DOCS_DIR/bin"
INDEX_FILE="$BASE_DIR/index.html"
LAUNCHER="$BIN_DIR/iloaderj"
APP_URL="https://cdn.jsdelivr.net/gh/$OWNER/$REPO@$BRANCH/index.html"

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
    printf '%s\n' "エラー: フォルダを作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[3/5] HTML ファイルを保存しています..."
  downloaded=0
  if command -v curl >/dev/null 2>&1; then
    if curl -fLsS --retry 2 "https://raw.githubusercontent.com/$OWNER/$REPO/$BRANCH/index.html" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
      downloaded=1
    elif curl -fLsS --retry 2 "$APP_URL" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
      downloaded=1
    fi
  fi
  if [ "$downloaded" -ne 1 ]; then
    printf '%s\n' "エラー: HTML を保存できませんでした。"
    ok=0
  else
    printf '%s\n' "HTML を保存しました。"
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[4/5] 起動コマンドを登録しています..."
  if ! printf '%s\n' '#!/bin/sh' 'APP_URL="https://cdn.jsdelivr.net/gh/koukichi10755-jpg/iloaderJ@main/index.html"' 'if command -v internalbrowser >/dev/null 2>&1; then' '  internalbrowser "$APP_URL"' 'else' '  printf "%s\\n" "iloaderJ: internalbrowser がありません。"' '  printf "%s\\n" "このURLをブラウザで開いてください: $APP_URL"' 'fi' > "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドを作成できませんでした。"
    ok=0
  elif ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "エラー: 実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[5/5] Navigator で iloaderJ を開きます..."
  printf '%s\n' "起動コマンド: $LAUNCHER"
  if command -v internalbrowser >/dev/null 2>&1; then
    internalbrowser "$APP_URL"
  else
    printf '%s\n' "internalbrowser が見つかりません。"
    printf '%s\n' "ブラウザで次の URL を開いてください:"
    printf '%s\n' "$APP_URL"
  fi
else
  printf '%s\n' "セットアップ未完了。上のエラーを確認してください。"
fi

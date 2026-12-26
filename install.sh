#!/bin/sh
# iloaderJ installer for a-Shell / a-Shell mini
# POSIX sh: no exit, cd, or here-document.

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

printf '%s\n' "[1/5] 保存先を確認しています..."

if [ ! -d "$DOCS_DIR" ]; then
  if ! mkdir -p "$DOCS_DIR"; then
    printf '%s\n' "エラー: $DOCS_DIR を作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  if [ ! -w "$DOCS_DIR" ]; then
    printf '%s\n' "エラー: $DOCS_DIR に書き込めません。"
    ok=0
  else
    printf '%s\n' "保存先への書き込みを確認しました。"
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[2/5] 必要なフォルダを作成しています..."
  if ! mkdir -p "$BASE_DIR" "$BIN_DIR"; then
    printf '%s\n' "エラー: インストール先フォルダを作成できません。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[3/5] index.html をダウンロードしています..."
  downloaded=0
  if command -v curl >/dev/null 2>&1; then
    if curl -fLsS --retry 2 "https://raw.githubusercontent.com/$OWNER/$REPO/$BRANCH/index.html" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
      downloaded=1
      printf '%s\n' "GitHub Raw から取得しました。"
    else
      rm -f "$INDEX_FILE"
      printf '%s\n' "GitHub Raw に失敗。jsDelivr に切り替えます..."
      if curl -fLsS --retry 2 "https://cdn.jsdelivr.net/gh/$OWNER/$REPO@$BRANCH/index.html" -o "$INDEX_FILE" && [ -s "$INDEX_FILE" ]; then
        downloaded=1
        printf '%s\n' "jsDelivr から取得しました。"
      fi
    fi
  else
    printf '%s\n' "エラー: curl が見つかりません。"
  fi
  if [ "$downloaded" -ne 1 ]; then
    printf '%s\n' "エラー: index.html を取得できませんでした。通信状態を確認してください。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[4/5] 起動コマンドを登録しています..."
  if ! printf '%s\n' '#!/bin/sh' 'INDEX_FILE="$HOME/Documents/.iloaderj/index.html"' 'if [ -s "$INDEX_FILE" ]; then' '  if command -v internalbrowser >/dev/null 2>&1; then' '    internalbrowser "file://$INDEX_FILE"' '  else' '    printf "%s\n" "iloaderJ: internalbrowser が見つかりません。a-Shell から起動してください。"' '  fi' 'else' '  printf "%s\n" "iloaderJ: index.html がありません。インストーラーを再実行してください。"' 'fi' > "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドを作成できませんでした。"
    ok=0
  elif ! chmod 755 "$LAUNCHER"; then
    printf '%s\n' "エラー: 起動コマンドに実行権限を設定できませんでした。"
    ok=0
  fi
fi

if [ "$ok" -eq 1 ]; then
  printf '%s\n' "[5/5] iloaderJ を起動します..."
  printf '%s\n' "登録先: $LAUNCHER"
  printf '%s\n' "HTML: $INDEX_FILE"
  if command -v internalbrowser >/dev/null 2>&1; then
    internalbrowser "file://$INDEX_FILE"
  else
    printf '%s\n' "エラー: internalbrowser が見つかりません。a-Shell の環境を確認してください。"
    printf '%s\n' "ファイルは保存済みです: $INDEX_FILE"
  fi
else
  printf '%s\n' "iloaderJ のセットアップは完了していません。上のエラーを確認してください。"
fi

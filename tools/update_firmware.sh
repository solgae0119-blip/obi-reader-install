#!/bin/sh
# 사용법: sh update_firmware.sh <새 펌웨어.bin> <버전이름>
# 예:     sh update_firmware.sh OBI_Reader_v0.4_web.bin v0.4
# firmware/obi-reader-<버전>.bin 으로 넣고(예전 파일은 지움), manifest.json 의 version 과 path 를 고칩니다.
# 파일 이름에 버전이 들어가서 브라우저가 예전 파일을 다시 쓰는 일이 없습니다.
# 그다음 커밋하고 올리면 끝.
set -e
[ -f "$1" ] && [ -n "$2" ] || { echo "사용법: sh update_firmware.sh <bin파일> <버전>"; exit 1; }
BIN="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
cd "$(dirname "$0")/.."
NAME="obi-reader-$2.bin"
TMP="$(mktemp)"; cp "$BIN" "$TMP"
rm -f firmware/*.bin
mv "$TMP" "firmware/$NAME"
sed -i "s/\"version\": \"[^\"]*\"/\"version\": \"$2\"/" manifest.json
sed -i "s#\"path\": \"firmware/[^\"]*\"#\"path\": \"firmware/$NAME\"#" manifest.json
echo "펌웨어를 $2 (firmware/$NAME) 로 바꿨습니다. 바뀐 파일을 커밋하고 올리면 1~2분 뒤 반영됩니다."

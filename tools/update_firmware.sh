#!/bin/sh
# 사용법: sh update_firmware.sh <새 펌웨어.bin> <버전이름>
# 예:     sh update_firmware.sh OBI_Reader_v0.4_web.bin v0.4
# firmware/obi-reader.bin 을 바꾸고 manifest.json 의 version 을 고칩니다. 그다음 커밋하고 올리면 끝.
set -e
[ -f "$1" ] && [ -n "$2" ] || { echo "사용법: sh update_firmware.sh <bin파일> <버전>"; exit 1; }
BIN="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
cd "$(dirname "$0")/.."
cp "$BIN" firmware/obi-reader.bin
sed -i "s/\"version\": \"[^\"]*\"/\"version\": \"$2\"/" manifest.json
echo "펌웨어를 $2 로 바꿨습니다. 바뀐 파일을 커밋하고 올리면 1~2분 뒤 반영됩니다."

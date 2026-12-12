#!/bin/sh
# 사용법: sh update_firmware.sh <새 펌웨어.bin> <버전이름>
# 예:     sh update_firmware.sh ../obi-reader/OBI_Reader_v3_web.bin v3
# firmware/obi-reader.bin 을 바꾸고 manifest.json 의 version 을 고칩니다. 그다음 커밋하고 올리면 끝.
set -e
cd "$(dirname "$0")/.."
[ -f "$1" ] && [ -n "$2" ] || { echo "사용법: sh update_firmware.sh <bin파일> <버전>"; exit 1; }
cp "$1" firmware/obi-reader.bin
sed -i "s/\"version\": \"[^\"]*\"/\"version\": \"$2\"/" manifest.json
echo "펌웨어를 $2 로 바꿨습니다. 바뀐 파일을 커밋하고 올리면 1~2분 뒤 반영됩니다."

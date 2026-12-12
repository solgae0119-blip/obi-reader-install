# 마끼다 OBI 배터리 리더 — 웹 설치 페이지

크롬/엣지에서 아래 주소를 열고 **설치하기** 버튼을 누르면 JC3248W535C(ESP32-S3) 보드에 펌웨어가 바로 구워집니다.

👉 https://solgae0119-blip.github.io/obi-reader-install/

## 새 펌웨어로 바꾸는 법

1. 새 병합 이미지(0x0 주소용 `.bin`)를 `firmware/obi-reader-<버전>.bin` 으로 덮어씁니다.
2. `manifest.json` 의 `"version"` 을 새 버전 이름(예: `v0.4`, 정식은 `v1.0`)으로 고칩니다.
3. 커밋하면 1~2분 뒤 페이지에 반영됩니다.

명령으로 하려면: `sh tools/update_firmware.sh <새파일.bin> v0.4`

## 파일

- `index.html` — 설치 페이지 (한글)
- `manifest.json` — 펌웨어 이름·버전·주소 (ESP Web Tools 형식)
- `firmware/obi-reader-<버전>.bin` — 굽는 펌웨어 (0x0)
- `preview.png` — 화면 미리보기

설치 도구는 [ESP Web Tools](https://esphome.github.io/esp-web-tools/) 를 씁니다. 배터리 통신 방식은 Martin Jansson 의 [OBI](https://github.com/mnh-jansson/open-battery-information) 를 따릅니다.

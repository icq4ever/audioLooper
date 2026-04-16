#!/bin/bash
set -e

SERVICE_NAME="audioLooper"
SERVICE_FILE="audioLooper.service"
SERVICE_DIR="$HOME/.config/systemd/user"
SCRIPT_PATH="$HOME/audioLooper/audioLooper.sh"

echo "=== Studio42 Audio Looper Service Installer ==="

if [ ! -f "$SCRIPT_PATH" ]; then
    echo "ERROR: $SCRIPT_PATH 가 없습니다."
    exit 1
fi

chmod +x "$SCRIPT_PATH"
echo "[OK] audioLooper.sh 실행권한 확인"

mkdir -p "$SERVICE_DIR"

cp "$SERVICE_FILE" "$SERVICE_DIR/$SERVICE_FILE"
echo "[OK] 서비스 파일 설치: $SERVICE_DIR/$SERVICE_FILE"

systemctl --user daemon-reload
echo "[OK] systemd daemon-reload"

systemctl --user enable "$SERVICE_NAME"
systemctl --user start "$SERVICE_NAME"
echo "[OK] 서비스 등록 및 시작"

loginctl enable-linger "$USER"
echo "[OK] linger 활성화 (부팅 시 자동시작)"

echo ""
echo "=== 완료 ==="
echo "상태 확인: systemctl --user status $SERVICE_NAME"
echo "로그 확인: journalctl --user -u $SERVICE_NAME -f"

# audioLooper

Raspberry Pi Zero 2W 기반 오디오 루프 플레이어.

부팅 시 자동으로 `~/audios/` 폴더의 오디오 파일을 무한 반복 재생한다.

## 환경

- Raspberry Pi Zero 2W
- USB 오디오카드 (ALSA card 0, PCM)
- PipeWire
- mpv

## 파일 구조

```
audioLooper/
├── audioLooper.sh       # 실행 스크립트
├── audioLooper.service  # systemd 서비스 파일
├── install.sh           # 설치 스크립트
└── README.md
```

## 설치

```bash
chmod +x install.sh
./install.sh
```

설치 스크립트가 아래 작업을 자동으로 수행한다:

1. `audioLooper.sh` 실행권한 부여
2. 서비스 파일을 `~/.config/systemd/user/` 에 복사
3. systemd 데몬 리로드
4. 서비스 활성화 및 시작
5. `loginctl enable-linger` 설정 (부팅 시 user 서비스 자동시작)

## 오디오 파일 추가

`~/audios/` 폴더에 오디오 파일을 넣으면 자동으로 재생 목록에 포함된다.

```bash
cp 음악파일.mp3 ~/audios/
```

지원 포맷은 mpv가 지원하는 모든 포맷 (mp3, flac, wav, ogg 등).

## 서비스 관리

```bash
# 상태 확인
systemctl --user status audioLooper

# 시작 / 정지 / 재시작
systemctl --user start audioLooper
systemctl --user stop audioLooper
systemctl --user restart audioLooper

# 로그 확인
journalctl --user -u audioLooper -f
```

## 볼륨 조절

ALSA 볼륨은 서비스 시작 시 자동으로 100%로 설정된다.
수동으로 조절하려면:

```bash
amixer -c 0 set PCM 100%
# 또는
alsamixer
```

## 주의사항

- USB 포트가 2개뿐이므로 전원과 USB 오디오카드를 각각 연결한다.
- SSH로 접속해서 관리한다.
- `audios/` 폴더는 `.gitkeep` 으로 구조만 유지하며 실제 오디오 파일은 git에서 제외된다.

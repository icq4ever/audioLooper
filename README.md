# audioLooper

Raspberry Pi Zero 2W based audio loop player.

Automatically plays audio files in `~/audios/` folder on boot in an infinite loop.

## Environment

- Raspberry Pi Zero 2W
- USB Audio Card (ALSA card 0, PCM)
- PipeWire
- mpv

## File Structure

```
audioLooper/
├── audioLooper.sh       # Main script
├── audioLooper.service  # systemd service file
├── install.sh           # Install script
└── README.md
```

## Installation

```bash
chmod +x install.sh
./install.sh
```

The install script performs the following:

1. Grant execute permission to `audioLooper.sh`
2. Copy service file to `~/.config/systemd/user/`
3. Reload systemd daemon
4. Enable and start the service
5. Enable `loginctl linger` (auto-start user service on boot)

## Adding Audio Files

Place audio files in `~/audios/` and they will be included in the playlist automatically.

```bash
cp music.mp3 ~/audios/
```

Supports all formats that mpv supports (mp3, flac, wav, ogg, etc.).

## Service Management

```bash
# Check status
systemctl --user status audioLooper

# Start / Stop / Restart
systemctl --user start audioLooper
systemctl --user stop audioLooper
systemctl --user restart audioLooper

# View logs
journalctl --user -u audioLooper -f
```

## Volume Control

ALSA volume is automatically set to 100% on service start.
To adjust manually:

```bash
amixer -c 0 set PCM 100%
# or
alsamixer
```

## Notes

- Only 2 USB ports available: one for power, one for USB audio card.
- Manage the device via SSH.
- The `audios/` folder is tracked with `.gitkeep` to preserve the directory structure. Actual audio files are excluded from git.

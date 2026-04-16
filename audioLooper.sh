#!/bin/bash
# waiting for Pipewire launch
sleep 3
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
mpv --audio-device=alsa/hw:0,0 --volume=100 --loop-playlist=inf "$SCRIPT_DIR/audios/"

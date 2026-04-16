#!/bin/bash
# waiting for Pipewire launch
sleep 3

mpv --audio-device=alsa/hw:0,0 --volume=100 --loop-playlist=inf ~/audios/

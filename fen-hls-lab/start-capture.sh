#!/bin/sh
set -eu
export XDG_RUNTIME_DIR=/tmp/fen-runtime
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"
Xvfb :99 -screen 0 640x360x24 -nolisten tcp &
pulseaudio --start --exit-idle-time=-1
pactl load-module module-null-sink sink_name=fen
pactl set-default-sink fen
export PULSE_SINK=fen
exec node capture.cjs

#using ffmpeg + x11grab + pulse monitor source.
#!/usr/bin/env bash
set -euo pipefail

OUTDIR="$HOME/Videos/screenrecords"
PIDFILE="/tmp/screenshot_ffmpeg.pid"
LOGFILE="/tmp/screenshot_ffmpeg.log"
TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
OUTFILE="$OUTDIR/recording_$TIMESTAMP.mp4"

mkdir -p "$OUTDIR"

notify() {
    command -v notify-send >/dev/null 2>&1 && notify-send "Screen Recorder" "$1" || true
}

# --- If already recording, stop it ---
if [[ -f "$PIDFILE" ]]; then
    PID="$(cat "$PIDFILE")"
    if kill -0 "$PID" 2>/dev/null; then

        kill -INT "$PID"
        # Wait for it to actually exit and flush the file
        for _ in $(seq 1 50); do
            kill -0 "$PID" 2>/dev/null || break
            sleep 0.1
        done
        rm -f "$PIDFILE"
        notify "Recording stopped and saved"
        exit 0
    else
        rm -f "$PIDFILE"
    fi
fi

# --- Otherwise, start recording ---

RES="$(xdpyinfo | awk '/dimensions/{print $2}')"
DISPLAY_TARGET="${DISPLAY:-:0.0}"

DEFAULT_SINK="$(pactl get-default-sink 2>/dev/null || true)"
if [[ -z "$DEFAULT_SINK" ]]; then
    notify "Could not detect default audio sink"
    exit 1
fi
MONITOR_SOURCE="${DEFAULT_SINK}.monitor"

ffmpeg -y \
    -f x11grab -video_size "$RES" -framerate 30 -i "$DISPLAY_TARGET" \
    -f pulse -i "$MONITOR_SOURCE" \
    -c:v libx264 -preset ultrafast -crf 23 -pix_fmt yuv420p \
    -c:a aac -b:a 160k \
    "$OUTFILE" \
    > "$LOGFILE" 2>&1 &

echo $! > "$PIDFILE"
disown

notify ">($RES @ 30fps, audio: $MONITOR_SOURCE)"

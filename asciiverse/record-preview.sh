#!/bin/sh
# Records the catalog preview at 100x30 (hub/RECORDING.md): the globe at
# home, then keys sent through tmux to close in and spin it at 1000 times
# real speed, so the night side comes round with its city lights.
# Ended by SIGTERM, then re-encoded at
# a capped frame rate with colours rounded to steps (the shading changes
# a shade at a time). Needs tmux, asciinema 3 and uv (for pyte).
#
#   asciiverse/record-preview.sh target/release/globe asciiverse/globe.cast [seconds] [fps]
set -eu
binary=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
case "$2" in /*) out=$2 ;; *) out=$(pwd)/$2 ;; esac
seconds=${3:-26}
fps=${4:-10}
here=$(cd "$(dirname "$0")" && pwd)
home=$(mktemp -d)
sock=globe-preview-$$
t() { tmux -L "$sock" "$@"; }
trap 't kill-server 2>/dev/null || true; rm -rf "$home"' EXIT
mkdir "$home/bin" && cp "$binary" "$home/bin/globe"
cd "$home"  # nothing in the recording names a local path
t new-session -d -s preview -x 100 -y 30 -c "$home" \
  "HOME='$home' PATH='$home/bin:$PATH' TERM=xterm-256color COLORTERM=truecolor LANG=C.UTF-8 \
   asciinema rec --overwrite -q --window-size 100x30 --idle-time-limit 2 \
   --capture-env TERM,COLORTERM,LANG --title globe \
   --command 'timeout --foreground -s TERM $seconds globe' '$home/raw.cast'"
keys() { sleep "$1"; shift; for k in "$@"; do t send-keys -t preview "$k"; sleep 0.3; done; }
keys 3 + +            # close in
keys 1 . . .          # 1000 times real speed: into the night
while t has-session -t preview 2>/dev/null; do sleep 0.5; done  # asciinema ends with the timeout
sleep 1
uv run -q --with pyte python -I "$here/cast-cap-fps.py" "$home/raw.cast" "$out" "$fps" 8
[ -z "${KEEP_RAW:-}" ] || cp "$home/raw.cast" "$KEEP_RAW"
exit 0

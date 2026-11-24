#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_AUDIO="${1:-}"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo $0 /path/to/clip.mp3" >&2
  exit 1
fi

if [ -z "$SOURCE_AUDIO" ] || [ ! -f "$SOURCE_AUDIO" ]; then
  echo "Usage: sudo $0 /path/to/clip.mp3" >&2
  exit 1
fi

for cmd in ffmpeg aplay amixer systemctl install; do
  command -v "$cmd" >/dev/null 2>&1 || { echo "Missing dependency: $cmd" >&2; exit 1; }
done

echo "==> Installing chime files"
mkdir -p /usr/local/share/chime
ffmpeg -y -loglevel error -i "$SOURCE_AUDIO" \
  -ar 48000 -ac 2 -c:a pcm_s16le /usr/local/share/chime/chime.wav
chmod 644 /usr/local/share/chime/chime.wav

install -m 755 "$SCRIPT_DIR/scripts/chime-play.sh" /usr/local/bin/chime-play.sh
install -m 644 "$SCRIPT_DIR/systemd/startup-chime.service" /etc/systemd/system/startup-chime.service
install -m 644 "$SCRIPT_DIR/systemd/shutdown-chime.service" /etc/systemd/system/shutdown-chime.service

echo "==> Enabling services"
systemctl daemon-reload
systemctl enable startup-chime.service shutdown-chime.service

echo "==> Done"
echo "Test with: sudo /usr/local/bin/chime-play.sh start"
echo "Audio file: /usr/local/share/chime/chime.wav"

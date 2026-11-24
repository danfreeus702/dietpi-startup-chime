#!/bin/sh
# Play the startup/shutdown chime on the MacMini analog output at full volume.
set -e
amixer -c 0 sset 'Master' 100% unmute >/dev/null 2>&1 || true
amixer -c 0 sset 'Speaker' 100% unmute >/dev/null 2>&1 || true
amixer -c 0 sset 'PCM' 100% unmute >/dev/null 2>&1 || true
/usr/bin/aplay -D hw:0,0 /usr/local/share/chime/chime.wav >/dev/null 2>&1 || true

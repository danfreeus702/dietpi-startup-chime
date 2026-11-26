# DietPi startup / shutdown chime

Plays a short audio clip through the analog output when a DietPi host boots and when it shuts down.

> **Hardware note:** this was built for Daniel's **Mac Mini** (Apple MacMini, Intel x86) running DietPi. Its sound card is **HDA Intel PCH / Cirrus CS4206**, and playback uses the analog output `hw:0,0`. HDMI outputs also exist (`hw:0,3`, `hw:0,7`, `hw:0,8`).

Tested on that Mac Mini with the analog output. On other hardware, change `-D hw:0,0` in `scripts/chime-play.sh` to match the available playback device (`aplay -l`).

> The original MP3 is **not included** in this repo. Supply your own audio file when installing. Make sure you have the right to use it.

## Files

- `scripts/chime-play.sh` — sets mixer levels to 100% and plays the WAV
- `systemd/startup-chime.service` — runs after boot with a 3-second sound-card delay
- `systemd/shutdown-chime.service` — runs before shutdown/reboot/halt
- `install.sh` — converts your MP3 to WAV and installs everything

## Install

```sh
sudo ./install.sh /path/to/your-clip.mp3
```

The installer writes:

- `/usr/local/share/chime/chime.wav` — converted 48 kHz stereo WAV
- `/usr/local/bin/chime-play.sh` — playback script
- `/etc/systemd/system/startup-chime.service`
- `/etc/systemd/system/shutdown-chime.service`

Then it runs `systemctl daemon-reload` and enables both services.

## Customize

- **Output device:** edit `chime-play.sh` and change `-D hw:0,0` (e.g. `hw:0,3` for HDMI).
- **Volume:** edit the `amixer` lines in `chime-play.sh`.
- **Clip:** replace `/usr/local/share/chime/chime.wav`.

## Test

```sh
sudo /usr/local/bin/chime-play.sh start
sudo systemctl start shutdown-chime.service   # plays once, does not shut down
```

## Uninstall

```sh
sudo systemctl disable --now startup-chime.service shutdown-chime.service
sudo rm -f /etc/systemd/system/startup-chime.service /etc/systemd/system/shutdown-chime.service
sudo rm -f /usr/local/bin/chime-play.sh /usr/local/share/chime/chime.wav
sudo systemctl daemon-reload
```

## Notes

Playback runs as root because the `dietpi` user may not be in the `audio` group.

License: MIT for the code in this repository. Audio files remain under their original copyright.

## Support this work

If this project helped you, consider supporting the journey. Contributions help cover lab hardware, hosting, and future open-source networking and security work.

[![Support via PayPal](assets/paypal-qr.png)](https://www.paypal.com/donate/?hosted_button_id=QDHZ2BRA58ZGL)

[Donate via PayPal](https://www.paypal.com/donate/?hosted_button_id=QDHZ2BRA58ZGL) or scan the QR code with your phone camera or the PayPal app. Thank you!

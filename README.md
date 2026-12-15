# scripts

Assorted utility scripts.

## Audio

- `concat_audio.sh` - given a directory containing audio files **_of a single format_**, concatenates the audio to a single file using the same input format. intended to combine dj mixes split into files by track; relies on track numbers in the file name for ordering. uses `ffmpeg`
- `download_audio.sh` - downloads audio from Mixcloud, YouTube and other sites supported by [yt-dlp](https://github.com/yt-dlp/yt-dlp). saves to `~/Downloads`, prefers the best audio-only stream and keeps the original format when possible. requires `yt-dlp` and `ffmpeg`.
  - pass one or more quoted URLs, e.g. `./download_audio.sh "<url>" "<another-url>"`
  - downloads up to four fragments at a time and stops the affected download if a fragment stays unavailable. rerun the same command to resume supported downloads.
  - to update a standalone release, run `yt-dlp -U`. for package manager installs, use the same package manager to upgrade.
- `extract_video_audio.sh` - extracts audio from a video file using `ffmpeg`. outputs audio as a WAV file to the same dir as the source file using the same name

## Apple Music

- [`apple-music-downloader/`](./apple-music-downloader/) - downloads lossless ALAC audio from Apple Music URLs (tracks, albums, playlists). requires Docker, MP4Box, and an active Apple Music subscription. see [`apple-music-downloader/README.md`](./apple-music-downloader/README.md) for setup and usage

## macOS

- `kill_mac_notifications.sh` / `kill_notifications.applescript` - kills macOS Notification Center. useful for clearing system notification spam (e.g. "disk not ejected properly")
- [`SYSTEM-CHANGES.md`](./SYSTEM-CHANGES.md) - log of deliberate, persistent changes to macOS system state (LaunchAgents, `defaults write` tweaks, disabled login items). records what changed, why, how to verify it is still in effect, and how to undo it. these live outside any repo and some revert themselves on app updates, so they are easy to lose track of
- `verify_system_changes.sh` - checks that every change recorded in `SYSTEM-CHANGES.md` is still in effect. run it when a previously-fixed symptom reappears. exits non-zero on drift

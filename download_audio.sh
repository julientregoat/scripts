#!/usr/bin/env bash
# Download audio from URLs at highest quality via yt-dlp.
# Docs & format selection: https://github.com/yt-dlp/yt-dlp

set -e

if [ -z "$(command -v yt-dlp)" ]; then
    echo "error: yt-dlp must be installed."
    exit 1
fi

if [ -z "$(command -v ffmpeg)" ]; then
    echo "error: ffmpeg must be installed (required by yt-dlp for audio extraction)."
    exit 1
fi

if [ "$#" -eq 0 ] || [ -z "$1" ]; then
    echo "usage: $0 <url> [url ...]" >&2
    exit 1
fi

# Fetch segmented streams in parallel and fail if a fragment is missing.
yt-dlp -P "$HOME/Downloads" \
    --concurrent-fragments 4 \
    --abort-on-unavailable-fragments \
    -x \
    --audio-format best \
    --audio-quality 0 \
    -f 'bestaudio/best' \
    -- "$@"

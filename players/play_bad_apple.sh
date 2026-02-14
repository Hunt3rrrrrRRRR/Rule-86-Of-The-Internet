#!/usr/bin/env bash
set -euo pipefail

video="${1:-bad_apple.mp4}"

if ! command -v ffplay >/dev/null 2>&1; then
  echo "Error: ffplay not found. Install FFmpeg first." >&2
  exit 1
fi

if [[ ! -f "$video" ]]; then
  echo "Error: video file not found: $video" >&2
  exit 1
fi

exec ffplay -autoexit -loglevel error -vf "scale=960:-1:flags=neighbor" "$video"

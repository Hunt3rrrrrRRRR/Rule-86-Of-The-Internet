#!/usr/bin/env python3
import shutil
import subprocess
import sys
from pathlib import Path

video = Path(sys.argv[1] if len(sys.argv) > 1 else "bad_apple.mp4")

if shutil.which("ffplay") is None:
    print("Error: ffplay not found. Install FFmpeg first.", file=sys.stderr)
    sys.exit(1)

if not video.is_file():
    print(f"Error: video file not found: {video}", file=sys.stderr)
    sys.exit(1)

subprocess.run(
    [
        "ffplay",
        "-autoexit",
        "-loglevel",
        "error",
        "-vf",
        "scale=960:-1:flags=neighbor",
        str(video),
    ],
    check=True,
)

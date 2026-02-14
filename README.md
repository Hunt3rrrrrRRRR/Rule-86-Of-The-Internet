# Bad Apple Script Players

This repo contains **multi-language scripting examples** that play a local `bad_apple.mp4` using `ffplay`.

## Included scripting languages

- Bash
- Python
- JavaScript (Node.js)
- Ruby
- Perl
- PHP
- Lua
- PowerShell

## Prerequisites

1. Install FFmpeg (`ffplay` must be available in your `PATH`)
2. Put your video file in this directory (or pass a custom path)

Default filename used by all scripts: `bad_apple.mp4`

## Usage

```bash
# Bash
bash players/play_bad_apple.sh bad_apple.mp4

# Python
python3 players/play_bad_apple.py bad_apple.mp4

# Node.js
node players/play_bad_apple.js bad_apple.mp4

# Ruby
ruby players/play_bad_apple.rb bad_apple.mp4

# Perl
perl players/play_bad_apple.pl bad_apple.mp4

# PHP
php players/play_bad_apple.php bad_apple.mp4

# Lua
lua players/play_bad_apple.lua bad_apple.mp4

# PowerShell
pwsh players/play_bad_apple.ps1 bad_apple.mp4
```

All scripts do the same thing:
- validate `ffplay`
- validate the input video path
- launch `ffplay` with pixel-art-friendly nearest-neighbor scaling

#!/usr/bin/env ruby
video = ARGV[0] || "bad_apple.mp4"

unless system("command -v ffplay >/dev/null 2>&1")
  warn "Error: ffplay not found. Install FFmpeg first."
  exit 1
end

unless File.file?(video)
  warn "Error: video file not found: #{video}"
  exit 1
end

exec("ffplay", "-autoexit", "-loglevel", "error", "-vf", "scale=960:-1:flags=neighbor", video)

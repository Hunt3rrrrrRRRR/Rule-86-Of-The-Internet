#!/usr/bin/env lua
local video = arg[1] or "bad_apple.mp4"

local ffplay_check = os.execute("command -v ffplay >/dev/null 2>&1")
if ffplay_check ~= true and ffplay_check ~= 0 then
  io.stderr:write("Error: ffplay not found. Install FFmpeg first.\n")
  os.exit(1)
end

local f = io.open(video, "rb")
if not f then
  io.stderr:write("Error: video file not found: " .. video .. "\n")
  os.exit(1)
end
f:close()

os.execute('ffplay -autoexit -loglevel error -vf "scale=960:-1:flags=neighbor" "' .. video .. '"')

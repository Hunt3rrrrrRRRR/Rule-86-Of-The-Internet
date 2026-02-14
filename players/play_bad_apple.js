#!/usr/bin/env node
const fs = require("fs");
const { spawnSync } = require("child_process");

const video = process.argv[2] || "bad_apple.mp4";

const ffplayCheck = spawnSync("ffplay", ["-version"], { stdio: "ignore" });
if (ffplayCheck.error) {
  console.error("Error: ffplay not found. Install FFmpeg first.");
  process.exit(1);
}

if (!fs.existsSync(video)) {
  console.error(`Error: video file not found: ${video}`);
  process.exit(1);
}

const player = spawnSync(
  "ffplay",
  ["-autoexit", "-loglevel", "error", "-vf", "scale=960:-1:flags=neighbor", video],
  { stdio: "inherit" }
);

process.exit(player.status ?? 1);

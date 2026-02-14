#!/usr/bin/env php
<?php
$video = $argv[1] ?? 'bad_apple.mp4';

$ffplayPath = trim((string)shell_exec('command -v ffplay 2>/dev/null'));
if ($ffplayPath === '') {
    fwrite(STDERR, "Error: ffplay not found. Install FFmpeg first.\n");
    exit(1);
}

if (!is_file($video)) {
    fwrite(STDERR, "Error: video file not found: {$video}\n");
    exit(1);
}

$cmd = [
    'ffplay',
    '-autoexit',
    '-loglevel',
    'error',
    '-vf',
    'scale=960:-1:flags=neighbor',
    $video,
];

$descriptors = [
    0 => STDIN,
    1 => STDOUT,
    2 => STDERR,
];

$process = proc_open($cmd, $descriptors, $pipes);
if (!is_resource($process)) {
    fwrite(STDERR, "Error: failed to launch ffplay.\n");
    exit(1);
}

exit(proc_close($process));

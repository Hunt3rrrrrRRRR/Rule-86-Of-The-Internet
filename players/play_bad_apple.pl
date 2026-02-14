#!/usr/bin/env perl
use strict;
use warnings;

my $video = $ARGV[0] // 'bad_apple.mp4';

if (system('sh', '-c', 'command -v ffplay >/dev/null 2>&1') != 0) {
    die "Error: ffplay not found. Install FFmpeg first.\n";
}

if (!-f $video) {
    die "Error: video file not found: $video\n";
}

exec('ffplay', '-autoexit', '-loglevel', 'error', '-vf', 'scale=960:-1:flags=neighbor', $video)
    or die "Failed to start ffplay: $!\n";

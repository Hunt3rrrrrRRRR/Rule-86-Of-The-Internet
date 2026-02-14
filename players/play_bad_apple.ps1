param(
    [string]$Video = "bad_apple.mp4"
)

if (-not (Get-Command ffplay -ErrorAction SilentlyContinue)) {
    Write-Error "Error: ffplay not found. Install FFmpeg first."
    exit 1
}

if (-not (Test-Path -LiteralPath $Video -PathType Leaf)) {
    Write-Error "Error: video file not found: $Video"
    exit 1
}

& ffplay -autoexit -loglevel error -vf "scale=960:-1:flags=neighbor" $Video
exit $LASTEXITCODE

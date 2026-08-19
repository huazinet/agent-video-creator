#!/usr/bin/env bash
set -euo pipefail
VIDEO="${1:?Usage: analyze_reference.sh /absolute/path/video.mp4 [out-dir]}"
OUT="${2:-work/reference-analysis}"
mkdir -p "$OUT/frames"
ffprobe -v error -show_entries format=duration:stream=width,height,r_frame_rate -of default=noprint_wrappers=1 "$VIDEO" > "$OUT/metadata.txt"
ffmpeg -y -i "$VIDEO" -vf "fps=1,scale=480:-1" -q:v 3 "$OUT/frames/frame-%04d.jpg" >/dev/null 2>&1
ffmpeg -y -i "$VIDEO" -vf "fps=1/4,scale=480:-1,tile=4x2" -frames:v 1 "$OUT/contact-sheet.jpg" >/dev/null 2>&1
printf 'Reference analysis written to %s\n' "$OUT"

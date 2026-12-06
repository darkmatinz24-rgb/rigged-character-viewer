#!/usr/bin/env bash
set -euo pipefail
INPUT_DIR="\${FRAME_DIR:-frames}";OUTPUT="\${OUTPUT_FILE:-out/phase1.mp4}";FROM="\${FROM_FRAME:-0}";TO="\${TO_FRAME:-479}"
mkdir -p "$(dirname "$OUTPUT")"
ffmpeg -hide_banner -y -framerate 24 -start_number "$FROM" -i "$INPUT_DIR/frame_%04d.png" -frames:v "$((TO-FROM+1))" -c:v libx264 -preset medium -crf 16 -pix_fmt yuv420p -movflags +faststart "$OUTPUT"
if [[ -n "\${MUSIC_FILE:-}" && -f "\${MUSIC_FILE}" ]]; then ffmpeg -hide_banner -y -i "$OUTPUT" -stream_loop -1 -i "\${MUSIC_FILE}" -shortest -c:v copy -c:a aac -b:a 192k "\${OUTPUT%.mp4}-music.mp4"; fi

#!/usr/bin/env bash
set -euo pipefail
ENTRY="${1:-src/index.tsx}"
OUT="${2:-../../outputs/agent-video.mp4}"
CHROME="${CHROME_BIN:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
npx remotion render "$ENTRY" AgentArchitecture "$OUT" --browser-executable="$CHROME" --concurrency=1 --gl=swiftshader

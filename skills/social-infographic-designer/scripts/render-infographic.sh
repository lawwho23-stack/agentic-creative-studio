#!/usr/bin/env bash
set -euo pipefail

# Render HTML social media infographic(s) to exact-resolution PNGs using local Google Chrome.
# Usage:
#   render-infographic.sh <input.html | input_dir> <output.png | output_dir> [tiktok|facebook|square|banner|WxH]

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <input.html|input_dir> <output.png|output_dir> [tiktok|facebook|square|banner|WxH]" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"
PRESET="${3:-tiktok}"

case "$PRESET" in
  tiktok|reels|shorts|9:16)
    WIDTH=1080; HEIGHT=1920 ;;
  facebook|fb|ig|carousel|4:5)
    WIDTH=1080; HEIGHT=1350 ;;
  square|1:1)
    WIDTH=1080; HEIGHT=1080 ;;
  banner|youtube|16:9)
    WIDTH=1920; HEIGHT=1080 ;;
  *x*)
    WIDTH="${PRESET%x*}"
    HEIGHT="${PRESET#*x}" ;;
  *)
    echo "Unknown preset: $PRESET (use tiktok, facebook, square, banner, or WxH)" >&2
    exit 1 ;;
esac

# Locate Chrome / Chromium binary
CHROME=""
for candidate in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "/Applications/Chromium.app/Contents/MacOS/Chromium" \
  "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
  "$(command -v google-chrome 2>/dev/null || true)" \
  "$(command -v chromium 2>/dev/null || true)"; do
  if [[ -n "$candidate" && -x "$candidate" ]]; then
    CHROME="$candidate"
    break
  fi
done

if [[ -z "$CHROME" ]]; then
  echo "Error: Could not find Google Chrome or Chromium on this machine." >&2
  exit 1
fi

render_one() {
  local html_file="$1"
  local png_file="$2"
  local abs_html tmp_profile
  abs_html="$(cd "$(dirname "$html_file")" && pwd)/$(basename "$html_file")"
  mkdir -p "$(dirname "$png_file")"
  tmp_profile="$(mktemp -d /tmp/chrome-infographic.XXXXXX)"

  "$CHROME" \
    --headless=new \
    --disable-gpu \
    --no-sandbox \
    --hide-scrollbars \
    --user-data-dir="$tmp_profile" \
    --force-device-scale-factor=1 \
    --window-size="${WIDTH},${HEIGHT}" \
    --virtual-time-budget=3000 \
    --screenshot="$png_file" \
    "file://${abs_html}" >/dev/null 2>&1 || true

  rm -rf "$tmp_profile"

  if [[ -f "$png_file" && -s "$png_file" ]]; then
    echo "Rendered (${WIDTH}x${HEIGHT}): $png_file"
  else
    echo "Failed to render: $html_file" >&2
    exit 1
  fi
}

if [[ -d "$INPUT" ]]; then
  mkdir -p "$OUTPUT"
  shopt -s nullglob
  html_files=("$INPUT"/*.html)
  if [[ ${#html_files[@]} -eq 0 ]]; then
    echo "No .html files found in $INPUT" >&2
    exit 1
  fi
  for f in "${html_files[@]}"; do
    base="$(basename "$f" .html)"
    render_one "$f" "${OUTPUT}/${base}.png"
  done
elif [[ -f "$INPUT" ]]; then
  render_one "$INPUT" "$OUTPUT"
else
  echo "Input path not found: $INPUT" >&2
  exit 1
fi

#!/usr/bin/env bash
set -euo pipefail

# Optional installer for the 9 upstream HyperFrames video skills referenced in skills-lock.json
# (heygen-com/hyperframes).
#
# Usage:
#   bash scripts/install-upstream-skills.sh

if ! command -v npx >/dev/null 2>&1; then
  echo "Error: npx (Node.js) is required to install upstream skills." >&2
  exit 1
fi

echo "Installing HyperFrames video skills (heygen-com/hyperframes)..."
npx -y skills add heygen-com/hyperframes \
  --skill figma hyperframes hyperframes-cli hyperframes-registry media-use remotion-to-hyperframes reverse-any-video slideshow style-sampling

echo ""
echo "Done!"

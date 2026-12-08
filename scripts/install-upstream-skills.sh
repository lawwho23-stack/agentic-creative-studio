#!/usr/bin/env bash
set -euo pipefail

# Optional 1-command installer for the 28 upstream third-party skills referenced in skills-lock.json:
# - coreyhaines31/marketingskills (13 marketing & copywriting skills)
# - heygen-com/hyperframes (9 HTML-to-video & media skills)
# - JimLiu/baoyu-skills (3 diagram, infographic & cover skills)
# - anthropics/skills (3 canvas, frontend & theme skills)
#
# Usage:
#   bash scripts/install-upstream-skills.sh

if ! command -v npx >/dev/null 2>&1; then
  echo "Error: npx (Node.js) is required to install upstream skills." >&2
  exit 1
fi

echo "Installing optional upstream skills via skills CLI..."
echo ""

echo "1/4 Installing marketing skills (coreyhaines31/marketingskills)..."
npx -y skills add coreyhaines31/marketingskills \
  --skill ad-creative community-marketing content-strategy copy-editing copywriting launch marketing-ideas marketing-plan marketing-psychology offers product-marketing social video

echo ""
echo "2/4 Installing HyperFrames video skills (heygen-com/hyperframes)..."
npx -y skills add heygen-com/hyperframes \
  --skill figma hyperframes hyperframes-cli hyperframes-registry media-use remotion-to-hyperframes reverse-any-video slideshow style-sampling

echo ""
echo "3/4 Installing Baoyu diagram & infographic skills (JimLiu/baoyu-skills)..."
npx -y skills add JimLiu/baoyu-skills \
  --skill baoyu-cover-image baoyu-diagram baoyu-infographic

echo ""
echo "4/4 Installing Anthropic design skills (anthropics/skills)..."
npx -y skills add anthropics/skills \
  --skill canvas-design frontend-design theme-factory

echo ""
echo "All optional upstream skills installed!"

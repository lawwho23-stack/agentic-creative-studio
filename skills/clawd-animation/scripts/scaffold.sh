#!/usr/bin/env bash
set -euo pipefail

# Scaffold a new Clawd hand-painted p5.brush animation project from the bundled template.
# Usage: bash .agents/skills/clawd-animation/scripts/scaffold.sh <target-dir> [scene-slug]

TARGET_DIR="${1:-}"
SCENE_SLUG="${2:-main}"

if [[ -z "$TARGET_DIR" ]]; then
  echo "Usage: bash $0 <target-dir> [scene-slug]" >&2
  exit 1
fi

if [[ -e "$TARGET_DIR" ]]; then
  echo "Error: target directory '$TARGET_DIR' already exists." >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/../resources/template"

mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_DIR/." "$TARGET_DIR/"

# Create a blank starter scene file if a custom slug was requested and wire it into studio.html
if [[ "$SCENE_SLUG" != "demo" ]]; then
  SCENE_FILE="$TARGET_DIR/src/scenes/${SCENE_SLUG}.js"
  cat > "$SCENE_FILE" <<'EOF'
// Replace with your storyboarded shots. See ANIMATION_GUIDE.md for the full API.
(() => {
  function opening(t, lt, dur) {
    camBegin(960 + 18 * Math.sin(lt * 0.6), 540, 1 + 0.02 * lt);
    boilSeed('bg');
    paint(rectPts(-200, -200, W + 400, H + 400), { wash: PAL.paper, ink: null });
    boilSeed('ground');
    paint(ellPts(960, 1140, 1400, 360, 40, 2), { wash: PAL.sap, ink: PAL.ink, sw: 1 });
    const mood = emotions(lt, [[0, 'neutral'], [1.4, 'surprised'], [2.0, 'happy']]);
    clawd(960, 860, 26, mood);
    const at = toScreen(960, 860 - 4 * 26);
    camEnd();
    if (lt < 0.45) iris(...at, lerp(0, 1500, easeIn(lt / 0.45)));
    if (lt > dur - 0.5) iris(...at, lerp(1500, 0, easeOut((lt - (dur - 0.5)) / 0.5)));
  }

  shots([[0, opening]]);
})();
EOF
  sed -i '' "s|src/scenes/demo.js|src/scenes/${SCENE_SLUG}.js|g" "$TARGET_DIR/studio.html"
fi

echo "Scaffolded Clawd animation project at: $TARGET_DIR"
echo "Scene file: $TARGET_DIR/src/scenes/${SCENE_SLUG}.js"
echo ""
echo "Next steps:"
echo "  1. cd $TARGET_DIR && npm install"
echo "  2. Write STORYBOARD.md (logline, world, motif, emotion arc, shot reads)"
echo "  3. Set duration & bpm in src/config.js and code src/scenes/${SCENE_SLUG}.js"
echo "  4. Visually inspect via contact sheets & strips:"
echo "       node render.mjs --sheet=0.1,1,2,3,4,5 --cols=6 --w=320 --out=out/check/sheet.jpg"
echo "       node render.mjs --strip=1.2:2.0 --cols=6 --w=320 --out=out/check/strip.jpg"
echo "  5. Render final MP4:"
echo "       node render.mjs --clip --out=out/video.mp4"

---
name: clawd-animation
description: >-
  Direct, storyboard, code, visually verify, and render hand-painted 2D character animations
  using p5.js + p5.brush and the Clawd character kit (adapted from JohnHeibel/ClaudeAnimationBase).
  Use whenever the user asks for a Clawd animation, ClaudeAnimationBase cartoon, p5.brush hand-painted
  animation, boiling-linework 2D cartoon, animated mascot B-roll cutaway, or character storytelling clip.
---

# Clawd Animation — Hand-Painted `p5.brush` 2D Cartoon Studio

> Adapted from [`JohnHeibel/ClaudeAnimationBase`](https://github.com/JohnHeibel/ClaudeAnimationBase) (MIT) for Creative Studio (`{{PRIMARY_HANDLE}}`).
> Produces frame-accurate, hand-painted 2D cartoons with boiling ink linework, watercolour fills, 31 acted emotions, 5 drawn key views, and headless Chrome + FFmpeg MP4 rendering.

---

## 1. Mandatory Reading Before Drawing Anything

Always read the full reference guide and inspect the visual model sheets before writing any scene code:

1. **Full rules, animation principles, timing ("reads"), and complete engine API:**
   [references/ANIMATION_GUIDE.md](./references/ANIMATION_GUIDE.md)
2. **Visual model sheets** (open with `read_file` to verify character proportions, emotions, views, and hats):
   - [references/emotions.jpg](./references/emotions.jpg) — all 31 acted emotions
   - [references/views.jpg](./references/views.jpg) — 5 key views (`front`, `q`, `side`, `qback`, `back`), motion helpers, and hats

---

## 2. Non-Negotiable Craft Rules (Summary)

1. **Handmade 2D medium only:** Paint everything with `p5.brush` via `paint()` and `inkLine()` (`wash` + ink outline for characters/props; watercolour `fill` for backgrounds). Never use plain p5 `rect`/`ellipse`/`fill()`, never project 3D, never use pure `#000000` or `#FFFFFF` (use `PAL.ink`, `PAL.paper`, `PAL.cream`). Use `glow()` for light so pigments don't turn muddy.
2. **Pure functions of time + `boilSeed(key)`:** Frames render in parallel and out of order. No frame-to-frame state or `Math.random()`. Use `hash(i)` for stable placement and call `boilSeed(key)` before every independent element so moving objects don't shift the boil stream for static layers.
3. **No text on screen (unless explicitly requested):** Show actions and painted emotes (`!`, `?`, `zzz`, `sweat`, `bulb`, `hearts`, `cloud`), never signs, labels, or speech-bubble words.
4. **Something happens in every shot + timing by reads:** Plan explicit **reads** (start–end timestamps) so every cause lands *before* its reaction, with anticipation before fast moves and holds after meaningful moments.
5. **Alive & beat-locked:** Use `emotions()` (never snap `eyes`/`mouth` manually), `turn()` for drawn 2D head turns, `jump()`/`stroll()`/`spring()` for organic motion, and lock motion to `PROJECT.bpm` (`pulse()`, `beatN()`). Keep Clawd big (`u = 20–28` medium, `40–70` close-up).
6. **Transitions at every seam:** Never start or end on a hard frame. Use `brushWipe()`, `iris()`, `irisShape()`, whip pans, match cuts, or cuts on action.

---

## 3. End-to-End Production Workflow

### Step 1: Scaffold a Project
Run the bundled scaffold script to create a clean project directory from [resources/template/](./resources/template/):

```bash
bash .agents/skills/clawd-animation/scripts/scaffold.sh <project-dir> <scene-slug>
cd <project-dir> && npm install
```

*(Requires Node.js, Google Chrome, and `ffmpeg`. On macOS, `render.mjs` auto-detects `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome` and uses Metal ANGLE. If Chrome is elsewhere, pass `--chrome=<path>` or set `CHROME_PATH`. If running without a GPU, pass `--soft-gl` and avoid heavy watercolour fills.)*

### Step 2: Storyboard First (`STORYBOARD.md`)
Write `<project-dir>/STORYBOARD.md` **before writing any scene code**:
- **Logline:** `Clawd wants ___, but ___, so ___.`
- **World:** Setting, cohesive small palette, light, colour arc across the film.
- **Motif:** Recurring visual element that pays off at the end.
- **Clawd's Arc:** Emotion keys across the whole piece.
- **Shots + Reads:** Start–end times, transitions in/out, single focal event, camera move, and ordered non-overlapping **reads** for each shot.

Wait for user reaction on the storyboard when working interactively, or confirm all 6 craft rules pass before coding.

### Step 3: Build Shot-by-Shot
1. Set `PROJECT = { duration, bpm, offset, audio? }` in `src/config.js`.
2. Author scenes in `src/scenes/<scene-slug>.js` (wrapped in an IIFE ending with `shots([[t0, fn0], ...])`) and ensure `studio.html` loads it instead of `demo.js`.
3. Block key poses first, verify them as stills, then add anticipation, overlapping action, follow-through, and transitions.

### Step 4: Visual Review Loop (Mandatory Before Final Render)
Never judge motion from code alone. Render and inspect every shot with `read_file` at three zoom levels:

```bash
# 1. Contact sheet across the whole piece (first/mid/last of each shot)
node render.mjs --sheet=0.1,0.8,1.6,2.4,3.1,3.9 --cols=6 --w=320 --out=out/check/sheet.jpg

# 2. Frame-by-frame strip of key motions, takes, turns, and transitions
node render.mjs --strip=2.1:2.6 --cols=6 --w=320 --out=out/check/strip.jpg

# 3. Full-res crop for faces, hands, prop contacts, and glows
node render.mjs --sheet=2.3,2.4 --crop=760,420,500,400 --w=500 --out=out/check/face.jpg

# 4. World-tracked crop following a moving point through the camera
node render.mjs --strip=2.1:2.6 --crop-at=960,700,500,400 --out=out/check/feet.jpg
```

Check every image for: clear 1-second reads, non-overlapping timing, smooth anticipation/follow-through, zero boil jitter on static layers (`boilSeed`), clean hand/foot contacts, transitions on every seam, and no accidental text or muddy glows. Fix issues and re-check.

### Step 5: Render Final Video
```bash
# Single-worker straight to MP4 (default 24fps, 1920x1080)
node render.mjs --clip --out=out/video.mp4

# Or parallel + resumable frames, then encode (optionally muxing audio)
node render.mjs --frames --workers=4
node render.mjs --encode --audio=assets/audio.mp3 --out=out/video.mp4

# Standalone loop export (e.g., for GIFs or HyperFrames overlays)
node render.mjs --loop=<name> --png --out=out/loop_<name>
```

---

## 4. Creative Studio (`{{PRIMARY_HANDLE}}`) Integration

- **Standalone Cartoon / Concept Metaphor:** Render at `1920×1080` (`24fps`) and optionally layer custom dry foley/SFX via `.agents/skills/earshot-sfx/SKILL.md` (pass `--audio=` during `--clip` or `--encode`).
- **TikTok / Reels 9:16 & 50/50 Split-Screen B-Roll:** Drop the rendered `out/video.mp4` (or loop PNG sequence) directly into the top panel of an `education-split-video` HyperFrames composition or as a cutaway B-roll clip in `specialized` / `motion` mode. Keep `Clawd` centered inside the middle `1080×1080` safe area when designing clips meant for vertical crops.
- **Custom Characters & Brand Palette:** Clawd is a starting point, not a limit. You can add new emotions to `EMO` in `src/clawd.js`, design custom mascots/props using `paint()` + `inkLine()`, or shift `PAL` toward warm paper (`#EAE9E5`), ink (`#111111`), and `{{PRIMARY_HANDLE}}` brand red (`#E11D2E`) when matching Creative Studio's editorial identity.

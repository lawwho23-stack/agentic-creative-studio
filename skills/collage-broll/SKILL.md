---
name: collage-broll
description: Turn a 3–5 second spoken line or Agentic AI / tech concept into a brand-locked Simple Red & White editorial halftone paper-collage B-roll animation (Vox / gbro stop-motion assemble-from-empty style). Use whenever the user says "collage b-roll", "paper collage", "vox collage", "halftone b-roll", "/collage-broll", or when producing B-roll for an education split-screen video. Enforces a 3-gate approval flow (Gate 1 Metaphor → Gate 2 Still Frame → Gate 3 Gemini Omni 1.2 Flash First+Last-Frame Assembly + QA).
---

# Collage B-Roll — Editorial Halftone Paper-Collage Generator (`{{PRIMARY_HANDLE}}`)

> Adapted for Creative Studio from [`pyang5166/gbro-collage-broll`](https://github.com/pyang5166/gbro-collage-broll) and [`MegaTroll222/VOX-COLLAGE-BROLL`](https://github.com/MegaTroll222/VOX-COLLAGE-BROLL), brand-locked to `.agents/brand.md` (**Simple Red & White**) and wired to `image-generator` + `gemini-omni-flash-api`.

Compress a 3–5 second spoken line into **one sharp visual metaphor**, then assemble it piece-by-piece from an empty paper field using stop-motion paper-collage animation.

---

## 1. Aspect Ratio Routing (Match the Video Slot)

Choose the frame ratio based on where the B-roll lands in the video:
- **Top 50% Split-Screen Stage (`1080×960` slot — default for `education-split-video`)**: Generate **`16:9`** (`1280×720` or `1920×1080`) with the subject centered in the middle 70% so it crops cleanly into the top half with zero awkward head/object clipping.
- **Full-Screen Visual Takeover (`1080×1920` slot)**: Generate **`9:16`** (`720×1280` or `1080×1920`) with the subject centered in the middle 65% (clearing TikTok safe zones).

---

## 2. Brand-Locked Color Field Rules (Simple Red & White)

Never introduce off-brand yellow, purple, teal, or neon fields unless the user explicitly asks for an unbranded palette. Rotate across these **4 on-brand flat paper fields** within a batch so every clip shares one visual language without repeating the exact same background:

| Paper Field | Hex | Semantic Meaning (Agentic AI / Dev Topics) | Cardstock Accent |
| :--- | :---: | :--- | :--- |
| **Warm Studio Paper** | `#F3F2EE` | Clarity, clean architecture, systems, workflows | `#E11D2E` Brand Red + `#111214` Obsidian |
| **Matte Obsidian Paper** | `#141416` | Deep tech, terminals, context limits, hidden complexity | `#E11D2E` Brand Red + `#FFFFFF` Crisp White |
| **Brand Red Paper** | `#E11D2E` | Urgency, bottlenecks, wasted effort, warnings, hooks | `#FFFFFF` Crisp White + `#111214` Obsidian |
| **Soft Blush Paper** | `#FDE8EA` | Before/After contrast, lightweight tips, checklists | `#E11D2E` Brand Red + `#111214` Obsidian |

- **Subjects:** Always **black-and-white halftone photographic cut-outs** with crisp machine-cut edges, thin warm-white/cream paper keylines, fine uncoated paper grain, and soft low-opacity physical drop shadows.
- **Hard Negative:** ZERO text, ZERO readable letters, ZERO numerals (dials/clocks use plain tick lines only), ZERO logos, ZERO watermarks, ZERO UI overlays, ZERO glossy 3D.

---

## 3. Mandatory 3-Gate Approval Protocol

Do **not** burn video-generation quota on an unapproved metaphor or still. Pause at Gate 1 and Gate 2 unless the user explicitly says **"no stops / auto-run"**.

### Gate 1 — Visual Metaphor Confirmation (Text Only)
For each spoken line (3–5s beat), propose:
1. **Spoken Beat / Core Meaning** (what the viewer must grasp)
2. **One-Sentence Visual Metaphor** (concrete everyday object/machine — e.g., filing cabinet, assembly belt, magnifying glass, switchboard, funnel, chess piece — never abstract glowing brains)
3. **3–6 Separable Paper Objects** (keep <= 6 so stop-motion assembly stays crisp)
4. **Paper Field Hex + Cardstock Accents** (from §2)
5. **Aspect Ratio** (`16:9` split-top or `9:16` full-screen)
6. **Assembly Order** (`base structure → subject/cards → connectors → action/result`)

*Stop and wait for user approval (or per-item edits).*

### Gate 2 — Still Frame Generation & QA (`image-generator`)
After Gate 1 is approved, generate the completed final still frame using `image-generator` (saving to `<video_project>/assets/broll/<nn>-<slug>/frames/last-frame-original.png`).

**Canonical Still Prompt Template:**
```text
Editorial stop-motion paper-collage still frame for a [16:9 / 9:16] B-roll clip expressing: [one-sentence visual metaphor].
Backdrop: perfectly flat, uniform [color name] uncoated paper field ([HEX]) with subtle fine paper fiber grain.
Style: premium Vox-style editorial halftone paper collage; black-and-white printed halftone photographic cut-outs mixed with selective [accent color] matte cardstock pieces.
Composition: locked-off flat-lay poster frame; central subject concentrated within the middle 70%; generous clean empty color-field margin around the edges; 3 to 6 large, clearly separable paper cut-out groups for assemble-from-empty stop-motion animation.
Craft details: visible halftone dot pattern, crisp machine-cut paper edges, thin warm-white paper keylines, soft low-opacity physical drop shadows on the paper surface.
Constraints: [the single visual relationship that must read at a glance]. If any clock, gauge, or dial appears, use plain tick lines only (no digits or Roman numerals).
STRICT NEGATIVES: ZERO text, ZERO letters, ZERO numbers, ZERO logos, ZERO watermarks, ZERO UI chrome, ZERO glossy 3D, ZERO photoreal room background, ZERO confetti clutter.
```

**Still QA Checklist (inspect with `read_file`):**
- Readable in 1 second? Centered within 70%?
- 3–6 clear separable groups + generous flat color field?
- Zero fake lettering, numbers, logos, or off-brand colors?

Show the numbered contact sheet (`still-contact-sheet.jpg`) and wait for Gate 2 approval.

### Gate 3 — First+Last-Frame Assembly Animation (`gemini-omni-flash-api`)

1. **Prepare Normalized Last Frame & Empty First Frame (`ffmpeg`):**
   - For `16:9` (split-screen top): `1280x720`
   - For `9:16` (full-screen): `720x1280` (or `1080x1920`)
   ```bash
   # Normalize last frame (example for 16:9; swap to 1080:1920 for 9:16)
   ffmpeg -y -i <item>/frames/last-frame-original.png \
     -vf "scale=1280:720:force_original_aspect_ratio=increase,crop=1280:720" \
     <item>/frames/last-frame.png

   # Generate matching empty color-field first frame
   ffmpeg -y -f lavfi -i color=c=0x<HEX_NO_HASH>:s=1280x720 \
     -frames:v 1 <item>/frames/first-frame.png
   ```

2. **Omni Animation Prompt Template (`<item>/omni-prompt.txt`):**
   ```text
   Paper-collage stop-motion assembly, using Image 1 as the exact empty first frame and Image 2 as the exact completed last frame. In one continuous locked-off shot, open on the empty flat [color name] paper field.

   Assemble the scene piece by piece with crisp, snappy physical stop-motion timing: [describe in order how the 3–6 elements slide in, snap into place, connect, and complete the action]. End by holding the supplied completed composition cleanly.

   Preserve the exact [16:9 / 9:16] framing, [HEX] flat paper field, matte [accent] cardstock accents, uncoated paper grain, halftone dots, thin warm-white keylines, crisp cut edges, and soft paper shadows. Restrained tactile 2D paper craft only.

   No scene cuts, no camera movement, no zoom, no morphing, no new objects, no text, no letters, no numbers, no logos, no watermark, no UI, no sound.
   ```

3. **Run `gemini-omni-flash-api` (`gemini-omni-1.2-flash`):**
   Read `the `gemini-omni-flash-api` skill (`SKILL.md`)` and call its `scripts/video/generate_video.py` with `--first-frame`, `--last-frame`, `--duration 5`, `--aspect-ratio 16:9` (or `9:16`), `--resolution 720p`.

4. **Enforce Silent Delivery (`ffmpeg`):**
   ```bash
   ffmpeg -y -i <item>/omni/final-5s.mp4 -map 0:v:0 -c:v copy -an <item>/omni/final-5s-noaudio.mp4
   ```

5. **5-Frame Contact Sheet QA (inspect with `read_file`):**
   ```bash
   ffmpeg -y -i <item>/omni/final-5s-noaudio.mp4 -vf "fps=1,scale=320:-1,tile=5x1" -frames:v 1 <item>/omni/contact-sheet.jpg
   ```
   - **Pass criteria:** Opens near-empty → piece-by-piece snap-in (not a soft fade) → zero cuts/zoom/3D drift → zero fake lettering → lands on confirmed still → zero audio streams.
   - **Repair:** Weak assembly → reduce objects & use explicit `slide in / snap into place` beats. Fake text → regenerate still first. End-frame drift → reinforce *"Image 2 is the exact completed last frame"*.

---

## 4. When NOT to Use `collage-broll`
- **Real terminal / UI proof** (Claude Code, Cursor, Codex screens): Use real screen recordings or HTML/CSS terminal cards in HyperFrames instead.
- **Exact data tables / benchmarks / code snippets**: Render crisp HTML/CSS cards in HyperFrames (never ask an AI video model to render readable text or numbers).

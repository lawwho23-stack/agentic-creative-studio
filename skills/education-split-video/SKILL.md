---
name: education-split-video
description: End-to-end production pipeline for {{PRIMARY_HANDLE}}'s signature 50/50 Split-Screen Education Video editing style (Top: Editorial Halftone Paper-Collage B-roll, terminal/code cards, or UI demos; Bottom: Talking-head speaker; Center-seam Red & White Myanmar+English captions; Full-Screen breakaways & comment-keyword CTA). Use whenever the user asks for an education video, split-screen explainer, talking-head tutorial, or says "use my education editing style" / "/education-split-video".
---

# Education Split-Screen Video Pipeline (`{{PRIMARY_HANDLE}}`)

> Canonical visual reference: `ref/videos/2026-12-06-split-screen-education-video-ref.md`
> Brand tokens: `.agents/brand.md` (**Simple Red & White** — `#FFFFFF` / `#0A0A0A` / `#E11D2E`)
> Video Mode: **`specialized` (Education Split-Screen Preset)**

Use this skill whenever creating an educational talking-head video so every episode ships with the exact same rhythm, framing, typography, and B-roll quality.

---

## 1. Locked Layout Geometry (`1080 × 1920`, 9:16, 30 fps)

Every beat in the video uses one of **3 shot states**:

| Shot State | Share | Canvas Geometry | Purpose |
| :--- | :---: | :--- | :--- |
| **`SPLIT_50_50`** *(Default)* | ~65% | **Top (`0–960px`)**: Visual Stage (Collage B-roll / Terminal / Benchmark / UI demo)<br>**Bottom (`960–1920px`)**: Talking-head speaker centered cleanly | Main teaching state. Top visual refreshes every **2.5–4.5s** while speaker talks continuously. |
| **`FULL_VISUAL`** | ~15–20% | **Full (`0–1920px`)**: Visual Takeover | Numbered section headers (`#1`, `#2`), detailed code/architecture cards, or 9:16 Vox/Halftone Collage hero moments. |
| **`FULL_SPEAKER`** | ~15–20% | **Full (`0–1920px`)**: Talking-head with subtle `1.12×–1.18×` punch-in | **0–3s Hook**, high-impact punchlines (cost/speed takeaways), and **final 4–6s Comment-Keyword CTA**. |

### Center-Seam Captions (Mandatory Anchor)
- **Position:** Pinned along the 50/50 seam (`top: 905px–1015px`, centered horizontally, strictly inside `left >= 120px`, `right <= 900px`).
- **Style:** Solid `#FFFFFF` rounded pill (`border-radius: 18px`, subtle shadow), `#0A0A0A` bold `Noto Sans Myanmar` (`40px–44px`, `font-weight: 800`, `line-height: 1.48`), **`#E11D2E` bold red** for 1–3 English tech keywords.
- **Chunking:** 2–5 words per beat, synced tightly to voiceover/A-roll speech.
- **Voice Rule:** Spoken Myanmar Unicode + English tech terms, always addressing viewers as **`မိတ်ဆွေ`** (never `မင်း` or `သင်`).

---

## 2. 5-Stage Production Pipeline

### Stage 1 — Script & Beat-Sheet Routing (`script-writer`)
Write the 45–75s Myanmar+English spoken script (`scripts/YYYY-MM-DD-<slug>.md`) with a **Beat Table** tagging every 2.5–4.5s beat:
- `Time` (e.g., `00:00–00:03`)
- `Shot State` (`SPLIT_50_50` | `FULL_VISUAL` | `FULL_SPEAKER`)
- `Top / Visual Asset` (`COLLAGE_BROLL` | `HTML_CARD` | `SCREEN_DEMO` | `NONE`)
- `Spoken Line (Myanmar + English)`
- `Center-Seam Caption (2–5 words, red keyword marked)`
- `SFX` (`whoosh`, `paper-snap`, `pop`, or `none`)

*Rule:* Never go more than **4.5 seconds** without changing the top-half visual or switching shot state.

### Stage 2 — Asset, B-Roll & SFX Prep (`collage-broll` + `earshot-sfx` + `media-use`)
1. **Talking-Head A-Roll:** Place raw talking-head video in `<project>/assets/aroll.mp4`. If the user hasn't recorded yet, build the template with a clean placeholder track so they can drop `aroll.mp4` in and re-render immediately.
2. **Editorial Paper-Collage B-Roll:** For abstract Agentic AI beats tagged `COLLAGE_BROLL`, run the **`collage-broll`** skill (`.agents/skills/collage-broll/SKILL.md`):
   - `16:9` clips for `SPLIT_50_50` top slots
   - `9:16` clips for `FULL_VISUAL` takeovers
   - Brand-locked paper fields (`#F3F2EE`, `#141416`, `#E11D2E`, `#FDE8EA`)
3. **HTML Proof Cards:** For beats tagged `HTML_CARD` (terminal outputs, benchmark tables, `#1`/`#2` title cards, code snippets), render directly as crisp HTML/CSS inside HyperFrames — never ask AI image/video models to render Burmese or code text.
4. **Local SFX Kit (`earshot-sfx`):** Generate the episode's leveled SFX pack in one local CPU call via `.agents/skills/earshot-sfx/SKILL.md`:
   `earshot make --spec .agents/skills/earshot-sfx/presets/education-sfx-spec.json -o <project>/assets/sfx`
   (gives `paper-slide.wav`, `whoosh-fast.wav`, `whoosh-soft.wav`, `card-pop.wav`, `key-tick.wav`, `section-hit.wav`, `cta-shutter.wav` — align each `<audio>` clip on `cut_time - peak_s`).
5. **Fonts:** Copy `NotoSansMyanmar-VF.ttf` (and/or `noto-sans-myanmar-my.woff2` + `noto-sans-myanmar-latin.woff2`) from `.agents/plugins/social-infographic-studio/skills/social-infographic-designer/resources/fonts/` into `<project>/assets/fonts/`.

### Stage 3 — HyperFrames Composition (`video-producer`)
1. Always read `.agents/skills/hyperframes/SKILL.md` first to honor all 12 contract rules.
2. Scaffold `<project>/` (e.g., `videos/YYYY-MM-DD-<slug>/`) starting from the starter files in:
   - `.agents/skills/education-split-video/templates/starter/index.html`
   - `.agents/skills/education-split-video/templates/starter/compositions/captions.html`
   - `.agents/skills/education-split-video/templates/starter/compositions/cta-card.html`
3. Wire tracks cleanly:
   - `data-track-index="0"`: Talking-head A-roll (`data-has-audio="true"`) + punch-in clips for `FULL_SPEAKER` beats
   - `data-track-index="1"`: Top 50% B-roll / Collage / Screen Demo clips + `FULL_VISUAL` takeovers
   - `data-track-index="2"` (`data-track-kind="graphics"`): Section cards, HTML terminal/benchmark overlays, Closing Comment-Keyword CTA box
   - `data-track-index="3"` (`data-track-kind="captions"`): Center-seam Red & White caption pills
   - `data-track-index="4"`: Subtle transition SFX (`paper-snap`, `whoosh`, `pop`) + low background music bed (`-22 dB` to `-26 dB` under voice)

### Stage 4 — QA Gate (Mandatory Before Render)
Run HyperFrames checks and visual frame inspection:
1. `npx hyperframes check --json` — zero errors.
2. `npx hyperframes snapshot --review` — inspect frames with `read_file` to verify:
   - Center-seam captions sit cleanly at `y ≈ 905–1015px` with zero Burmese diacritic clipping (`line-height >= 1.44`) and zero TikTok right-edge overlap (`right <= 900px`).
   - Top 50% B-roll crops cleanly with no cut-off subjects.
   - 0–3s hook reads in 1 second.
   - Closing CTA box (`CMt မှာ "KEYWORD" လို့ မန့်ခဲ့` + `{{DM_FUNNEL}}`) sits inside safe zones.
   - Palette strictly stays Simple Red & White (`#FFFFFF` / `#0A0A0A` / `#E11D2E`).

### Stage 5 — Render, Caption & Publish Queue
- Render final 9:16 MP4 (`1080×1920`, 30fps) via HyperFrames.
- Pair with TikTok + Facebook caption from `copywriter` → `copy/YYYY-MM-DD-<slug>.md`.
- Upload clean publish-ready MP4 + `CAPTION.txt` to Google Drive per `.agents/drive-queue.md` when requested.

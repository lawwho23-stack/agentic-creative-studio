---
name: vo-documentary-video
description: End-to-end production pipeline for {{PRIMARY_HANDLE}}'s Faceless ElevenLabs Voice-Clone Documentary editing style (dimmed/blurred evidence screenshots with Red & White highlight sweeps, centered active-word highlight captions, brand-locked collage B-roll, and earshot SFX). Use whenever the user asks for a faceless video, voiceover documentary, ElevenLabs voice clone video, or investigative explainer.
---

# Faceless Voiceover Documentary Pipeline (`{{PRIMARY_HANDLE}}`)

> Canonical reference: `ref/videos/2026-12-06-faceless-vo-documentary-ref.md` (from `snaptik_7701116997387521301_hd.mp4`)
> Brand tokens: `.agents/brand.md` (**Simple Red & White** — `#0D0D0F` / `#FFFFFF` / `#E11D2E`)
> Voice Engine: Creator's **ElevenLabs Voice Clone**

Use this skill when producing **camera-free, high-retention investigative explainers** powered by your ElevenLabs cloned voice, real proof screenshots, `collage-broll`, and `earshot-sfx`.

---

## 1. Visual System (`1080 × 1920`, 9:16, 30 fps)

- **Canvas:** Matte Obsidian `#0D0D0F` / `#000000`.
- **3 Visual Shot Types (rotate every 2.5–4.5s):**
  1. **`RECEIPT_HIGHLIGHT` (~55%)**: Real screenshot (tweet, doc, GitHub issue, terminal log, benchmark) dimmed to `opacity: 0.28` with a crisp **`#E11D2E` Red** or **`#FFFFFF` invert** highlight sweep illuminating the exact line being spoken.
  2. **`COLLAGE_BROLL` (~30%)**: 9:16 Editorial Halftone Paper-Collage clip via `.agents/skills/collage-broll/SKILL.md` (Matte Obsidian `#141416` or Warm Paper `#F3F2EE` + `#E11D2E` cardstock).
  3. **`PROOF_CARD` (~15%)**: Clean HTML/CSS dark terminal (`#111214`) or Simple Red & White takeaway/CTA card.
- **Signature Centered Active-Word Captions:**
  - Pinned dead-center (`top: 900px–1000px`, `left >= 120px`, `right <= 900px`).
  - Clean 1–2 short lines of `#FFFFFF` bold `Noto Sans Myanmar` (`40px–44px`, `line-height: 1.48`) with subtle dark backdrop readability, where **1–2 active keywords** snap into a solid **`#E11D2E` Red pill** (white text) or **solid `#FFFFFF` pill** (`#0A0A0A` ink) in sync with the voiceover.

---

## 2. 5-Stage Production Pipeline

### Stage 1 — Investigative Script + ElevenLabs Copy (`video-producer`)
Write to `scripts/YYYY-MM-DD-<slug>.md` with:
1. **3 Hook Options** (Observation Flip, Hidden Mechanism, Contrarian Receipt).
2. **Clean ElevenLabs Voiceover Block** — short declarative sentences, deliberate pauses (`...`), natural spoken Myanmar Unicode + English tech terms, addressing viewers strictly as **`မိတ်ဆွေ`** (never `မင်း`).
3. **Beat-by-Beat Visual Cue Table** (`Time` | `Shot Type` | `Receipt / Collage Asset` | `Highlight Phrase` | `Centered Caption (active word in [brackets])` | `Earshot SFX`).

### Stage 2 — ElevenLabs `eleven_v4` Voice Clone Audio
- Credentials live in workspace `.env` (`ELEVENLABS_API_KEY`, `ELEVENLABS_VOICE_ID`, `ELEVENLABS_MODEL_ID=eleven_v4`; template at `.env.example`, `.env` is git-ignored).
- Generate `assets/voiceover.mp3` locally with the bundled zero-dependency script (defaults to **`eleven_v4`**):
  ```bash
  python3 .agents/skills/vo-documentary-video/scripts/generate_vo.py \
    --text-file <vo-copy.txt> --output <project>/assets/voiceover.mp3
  ```
- Note for `eleven_v4`: use ellipses (`...`) or dashes (`—`) for natural pauses and optional inline tags (`[calm]`); do **not** use XML `<break>` SSML tags.
- Trim dead silence (`ffmpeg silenceremove` if needed) and verify exact beat timestamps so every highlight sweep and caption snaps to the spoken word.

### Stage 3 — Visual & SFX Assets
- **Receipts:** Capture/prepare real screenshots or render clean HTML tweet/doc/terminal mockups in HyperFrames.
- **Collage B-Roll:** Run `.agents/skills/collage-broll/SKILL.md` (`9:16` full-frame) for abstract mechanism beats.
- **Local SFX (`earshot-sfx`):** Run `earshot make --spec .agents/skills/earshot-sfx/presets/education-sfx-spec.json -o <project>/assets/sfx` and place subtle `paper-slide`, `key-tick`, `whoosh-soft`, `card-pop`, and `cta-shutter` hits aligned on `cut_time - peak_s`.
- **Music Bed:** Quiet dark investigative pulse / minimal ambient bed mixed at `-22 dB` to `-26 dB` under the ElevenLabs voiceover.

### Stage 4 — HyperFrames Assembly & QA (`video-producer`)
- Follow `.agents/skills/hyperframes/SKILL.md` (all 12 contract rules).
- Keep all `<audio>` tags with unique `id`s and zero `crossorigin`.
- Run `npx hyperframes check --json` + `npx hyperframes snapshot --review` and inspect frames with `read_file` for Burmese diacritic safety (`line-height >= 1.44`), TikTok safe zones, and highlight legibility.

### Stage 5 — Render & Caption (`video-producer`)
- Render 9:16 MP4 (`1080×1920`, 30fps) + write TikTok/FB caption (`copy/YYYY-MM-DD-<slug>.md`).

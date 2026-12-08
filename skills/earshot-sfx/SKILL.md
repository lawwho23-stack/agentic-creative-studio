---
name: earshot-sfx
description: Generate local, CPU-only, leveled sound effects (whooshes, paper slides, pops, UI ticks, section hits, CTA shutters) and film SFX kits for {{PRIMARY_HANDLE}} videos using Leonxlnx/earshot. Use whenever adding SFX to HyperFrames videos, education split-screen videos, collage B-roll transitions, or reviewing/measuring audio sync and loudness.
---

# Earshot SFX — Local Sound Effects Pipeline (`{{PRIMARY_HANDLE}}`)

> Powered by [`Leonxlnx/earshot`](https://github.com/Leonxlnx/earshot) — 922 catalogue designs + 252 film SFX bank, 100% local CPU-only, zero API keys, royalty-free for commercial use.

---

## 1. One-Time Setup Check

Before generating SFX, check if `earshot` is installed:
```bash
command -v earshot || uv tool install "earshot @ git+https://github.com/Leonxlnx/earshot"
```
*(Install from GitHub — PyPI's `earshot` is an unrelated package. The base install is ~350 MB, CPU-only, no model downloads needed for `earshot make` / `earshot kit`.)*

Optional listening/mix-QA extra (adds `timeline`, `sheet`, `critique`, `ab`, ~1.1 GB models):
```bash
uv tool install "earshot[listen] @ git+https://github.com/Leonxlnx/earshot"
```

---

## 2. Default Education Video SFX Kit (One-Call Generation)

For every **`education-split-video`** or **`specialized`** HyperFrames project, generate the full leveled SFX pack in **one command** using our studio preset:

```bash
earshot make \
  --spec .agents/skills/earshot-sfx/presets/education-sfx-spec.json \
  -o <video_project>/assets/sfx
```

This creates a consistent, loudness-balanced kit (plus `manifest.json`) tailored to our **Split-Screen + Paper-Collage** style:

| File | Catalogue Sound | Use in `education-split-video` |
| :--- | :--- | :--- |
| `paper-slide.wav` | `slide/paper` | Editorial Halftone Paper-Collage B-roll entry / cut |
| `whoosh-fast.wav` | `whoosh/fast` | `SPLIT_50_50` ↔ `FULL_VISUAL` / `FULL_SPEAKER` state switch |
| `whoosh-soft.wav` | `whoosh/sweep` | Smooth B-roll swap on the top 50% stage |
| `card-pop.wav` | `thump/door` | HTML proof card / terminal window / benchmark pop-in |
| `key-tick.wav` | `tick/key` | Code reveal, keyword highlight, or checklist step |
| `section-hit.wav` | `title/bag` | Numbered section takeover (`#1`, `#2`, `#3`) |
| `cta-shutter.wav` | `success/shutter` | Closing Comment-Keyword CTA box lockup |

---

## 3. Custom Single SFX & Film Kits

- **Single custom sound:** Name the physical sound first, then adjectives/surface:
  ```bash
  earshot make "a crisp paper tear" -o assets/sfx/paper-tear.wav
  earshot make "three soft mechanical key clicks" -o assets/sfx/typing.wav --events 3
  ```
- **Always read the output line:**
  `whoosh.wav: whoosh/sweep (0.42 s, peak at 0.30 s, -15 LUFS, clean)`
  - Must say **`clean`** (if not, re-run with `--seed 1`).
  - If it says `earshot makes no X`, do **not** use the stand-in—either pick an `also:` alternative with `--sound ID` or build it with `earshot build`.
- **Full motion-design film kit (`motion` mode):**
  ```bash
  earshot kit init --preset crisp -o <video_project>/assets/sfx/kit.json
  earshot kit render <video_project>/assets/sfx/kit.json --out <video_project>/assets/sfx/kit
  earshot kit check <video_project>/assets/sfx/kit.json --out <video_project>/assets/sfx/kit
  ```

---

## 4. Frame-Accurate Sync & Mixing Rules (HyperFrames)

1. **Align on `peak_s`, not file start:** Read `peak at X.XX s` from `earshot make` (or `peak_s` from `--json`). Place the `<audio>` clip at **`data-start = cut_time - peak_s`** so the hit/whoosh apex lands on the exact cut frame.
2. **Restraint Rule (No Over-Scoring):** Only put SFX on **meaningful visual transitions** (0–3s hook, Split ↔ Full switches, collage card arrivals, numbered headers, closing CTA). Leave minor caption swaps silent so voiceover stays crisp.
3. **Banned Sounds for Tech/Education Videos:** Never use cheesy marimba chimes, bells, cartoons, or huge cinematic braams/explosions unless the picture literally shows one.
4. **HyperFrames Audio Contract:** Every `<audio>` tag MUST have a unique `id` (e.g. `id="sfx-whoosh-01"`), `class="clip"`, `data-start`, `data-duration`, and no `crossorigin` attribute. Keep SFX around `-10 dB` to `-14 dB` under voiceover peaks (`data-volume` / gain) so spoken Myanmar stays 100% intelligible.

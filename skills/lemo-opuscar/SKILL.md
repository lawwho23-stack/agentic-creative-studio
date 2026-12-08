---
name: lemo-opuscar
description: Direct and build code-driven short films and high-craft motion explainers inspired by lemomo-ai/lemo-opuscar's STYLE.md film grammar (Swiss Motion Graphics, Halftone Dossier, Dark Keynote, Papercut Red, Hardcore Info, Caption News) inside HyperFrames with ElevenLabs v4 voiceover and earshot SFX. Use whenever the user says "lemo-opuscar", "opuscar", "swiss motion", "halftone dossier", or wants pure code-driven graphic cinema with grid-snapped motion, clip-reveals, knife cuts, and editorial museum-label captions.
---

# Lemo-Opuscar — Code-Driven Film & Motion Style Engine (`{{PRIMARY_HANDLE}}`)

> Adapted for Creative Studio from [`lemomo-ai/lemo-opuscar`](https://github.com/lemomo-ai/lemo-opuscar) (99 procedural code-film styles). Directs and builds films entirely in code inside **HyperFrames**, paired with **ElevenLabs `eleven_v4`** narration and **`earshot-sfx`**.

---

## 1. Curated `{{PRIMARY_HANDLE}}` Studio Styles (Ready to Direct)

Pick the style that best fits the episode's narrative and brand mood:

| Style | Visual Grammar | Motion Signature | Caption Design | Best For |
| :--- | :--- | :--- | :--- | :--- |
| **`swiss-motion`** *(Default Flagship)* | Modular Zurich grid (`#EAE9E5` warm paper, `#111111` ink, `#E11D2E` **one** signal red, hairline `1px` grid rules, zero gradients/shadows, extreme scale contrast) | **Zero bounce, zero fades.** Precise snap ease (`cubic-bezier(.7,0,.2,1)` / `power4.inOut`), baseline **clip-reveals**, **knife-cut** deletions, linear line draws | **Swiss Museum-Label Captions**: flush-left on grid column, `2px` top rule wiping left-to-right, tiny monospace beat counter `[01/24]`, clip-revealed Myanmar type + signal-red highlight (no rounded pills) | Agentic AI architecture, Harness/Rules/Hooks explainers, engineering manifestos |
| **`halftone-dossier`** | Cream archive paper, overprinted halftone dot screens, case-file chips, giant numerals, rough rubber stamps (`VERIFIED`, `CONTEXT ROT`) | Overshoot pop-ins, stamp slams (`2.6× → 1×` + shake), dot-wipe transitions, 10fps boil on props only | **Case-File Telop Bar**: dark-ink bar with misregistered offset shadow & paper-colored text | Investigative breakdowns, "Why X failed" case studies |
| **`dark-keynote`** | Matte obsidian stage, crisp geometric typography, spotlight hierarchy, single signal accent | Smooth camera push-ins, clean masked wipes, restrained precision | Minimal lower-third editorial line with thin top divider | Product launches, tool comparisons, course promos |
| **`papercut-red`** | Layered flat red/white/charcoal cut-paper silhouettes with crisp physical craft | Step-snapped paper assembly & layered parallax | Editorial cut-strip label | Conceptual stories, mindset shifts |

---

## 2. Swiss Motion Graphics Grammar (`swiss-motion` — Exact Rules)

When directing in **`swiss-motion`** (the flagship `{{PRIMARY_HANDLE}}` fit):
1. **Surfaces & Palette:** Warm Swiss paper `#EAE9E5` (or matte ink `#111111` for inverted beats), crisp hairline grid lines (`rgba(17,17,17,0.12)` on paper / `rgba(255,255,255,0.10)` on ink), primary ink `#111111`, and **one signal colour (`#E11D2E` Brand Red)**. **No drop shadows, no gradients, no neon glows.**
2. **Modular Grid & Extreme Scale Contrast:** Everything aligns strictly **flush-left** on the vertical grid columns (`left: 96px`, `right: 96px`, 6-column vertical modular grid). Pair giant graphic numerals (`160px–220px`) next to crisp `24px–28px` monospace technical metadata (`FIG. 01 // BENCHMARK`).
3. **Motion Discipline (No Bounce, No Soft Fades):**
   - Use **masked clip-reveals** (`overflow: hidden` wrapper with child sliding `y: "105%" → "0%"` on `power4.out` / `cubic-bezier(0.7,0,0.2,1)`).
   - Draw hairline rules along their length (`scaleX: 0 → 1`, `transformOrigin: "left center"`).
   - Use **Knife Cuts** for deletions/flips (a thin `#E11D2E` line slices horizontally across the word before the next beat snaps in).
   - Optional selective B-roll: At most 1–2 short **high-contrast monochrome halftone** clips framed strictly inside a grid cell with hairline borders (never floating with drop shadows).
4. **Museum-Label Editorial Captions (No Floating Pills):**
   - Anchor flush-left on column 1 (`left: 96px`, `width: 780px`, `top: 1245px`, inside TikTok safe zones).
   - Include a crisp `2px` top horizontal rule (wiping `scaleX: 0 → 1` on each beat), a small monospace index (`[04 / 24]`), and clean flush-left Myanmar Unicode (`Noto Sans Myanmar`, `line-height: 1.50`) rising out of a clip mask — with an inline **`#E11D2E` signal red underline or overprint block** on the key English tech word.
5. **Dry Print Foley (`earshot-sfx`):** Crisp dry clicks, paper slides, guillotine snicks, low mechanical thumps — zero reverb, aligned on `cut_time - peak_s`.

---

## 3. Production Loop
1. **Lock Style + Voiceover:** Confirm the Opuscar style (`swiss-motion` default) and sync to exact word timestamps (ElevenLabs `eleven_v4` + Scribe transcript).
2. **Real Showcase Footage Rule:** When showcasing Lemo-Opuscar itself in a tool/repo video, always pull **real official showcase clips** directly from `https://github.com/lemomo-ai/lemo-opuscar/releases/tags/films` (`swiss-motion.mp4`, `text-flash-cuts.mp4`, `bauhaus-shapes.mp4`, `hardcore-info.mp4`, etc.) instead of static screenshots or fake mocks, and display them in a clean frameless `968×556` viewport with zero boxed HUD clutter.
3. **Build Modular HyperFrames Scenes:** Compose strictly on the grid (`index.html` + `compositions/`), honoring all 12 HyperFrames contract rules.
4. **QA & Render:** Run `hyperframes check --json` + `hyperframes snapshot` visual inspection (verify zero Burmese diacritic clipping, zero orphan wraps, exact grid alignment) → render `1080×1920` 30fps MP4.

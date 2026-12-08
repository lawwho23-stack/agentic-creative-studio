---
name: onetake-motion
description: >-
  Direct and build continuous one-take motion videos inspired by feitangyuan/onetake
  inside Creative Studio's HyperFrames + Simple Red & White + Myanmar Unicode pipeline.
  Eliminates slideshow/PPT scene cuts by enforcing Carry across every boundary, a single
  operated camera over a continuous world, measured spring/impact physics (lib/motion.js),
  and strict contrast between kinetic bursts and dead-still reading holds. Use whenever
  the user says "onetake", "one-take", "continuous camera", "stop looking like PPT",
  or wants to upgrade a motion/Vox explainer into one unbroken take.
---

# OneTake Motion — Continuous Camera & Carry System (`{{PRIMARY_HANDLE}}`)

> Adapted for Creative Studio from [`feitangyuan/onetake`](https://github.com/feitangyuan/onetake) (PolyForm Noncommercial 1.0.0 — note: noncommercial/educational use unless upgraded to onetake Pro).
> Bundled zero-dependency move library: `.agents/skills/onetake-motion/lib/motion.js` (`window.OM`).
> Brand-locked to `.agents/brand.md` (**Simple Red & White**: `#F3F2EE` Warm Paper / `#141416` Obsidian / `#FFFFFF` White / `#E11D2E` Brand Red).

---

## 1. Core Philosophy: Kill the "PPT Slideshow"

Most AI-generated motion videos fail for two measured reasons:
1. **Uniform Cadence (Metronome):** Every card dwells for the same 2–3s with the same fade-in.
2. **Zero Carry (`carry = 0.00`):** Beat N disappears (`opacity: 0`) and Beat N+1 replaces it (`opacity: 1`). Even with nice cards, the viewer feels a slideshow.

**OneTake fixes both with 4 non-negotiable rules:**

| Rule | What It Means in Practice |
| :--- | :--- |
| **1. Carry Every Boundary** | Something visible MUST survive every transition and become or lead into the next beat: a continuous **Crimson Signal Rail (`#E11D2E`)**, a container morphing (`OM.morphRect`), a zoom-through (`OM.zoomThrough`), or one continuous vertical/lateral world. |
| **2. One Operated Camera** | Mount all beats on **one continuous `#world` plane** (`1080 × N` vertical scroll or `N × 1920` lateral track) driven by `OM.camera(t, keys)` + parallax dot `lattice` + subtle `OM.shake(t, tHit)` on heavy landings. Never cut when the camera can whip-pan or track there. |
| **3. Rhythm = Bursts + Dead-Still Holds** | Vary beat durations by ≥ 3–4×. Fast kinetic whip/snap moves (`0.30s–0.55s`) followed by **dead-still reading holds** (zero camera drift while viewers read Burmese headlines, code, or specs). Rests are what make motion feel fast. |
| **4. Cause & Contact** | Every landing has physical weight (`OM.spring` / `OM.impact` / `OM.shake`), paired with frame-accurate `earshot-sfx` (`paper-slide`, `whoosh-soft`, `card-pop`, `section-hit`, `cta-shutter`). |

---

## 2. How to Wire `lib/motion.js` Inside HyperFrames

1. Copy `.agents/skills/onetake-motion/lib/motion.js` into `<video_project>/assets/js/motion.js`.
2. Load `<script src="assets/js/motion.js"></script>` in `index.html` (or inside the scene `<template>`). It exposes `window.OM`.
3. Build a single deterministic `seek(t)` function driven by GSAP's paused timeline proxy (`const proxy = { t: 0 }; tl.to(proxy, { t: DURATION, duration: DURATION, ease: "none", onUpdate: () => renderAt(proxy.t) }, 0);`) so HyperFrames' frame-by-frame capture seeks `OM.camera`, `OM.shake`, `OM.spring`, and `OM.morphRect` with **100% determinism** (passes all 12 HyperFrames contract rules!).

---

## 3. Signature Move Palette (`window.OM`)

- **Camera & Parallax:**
  - `OM.camera(t, keys)` — keyed `{ t, x, y, zoom, rot, curve }` (`"expoInOut"` for snappy whips, `"sineInOut"` for smooth tracking).
  - `OM.shake(t, tHit, { amp, decay, freq, seed })` — deterministic damped impact shake on big beat arrivals.
  - Parallax background lattice moving at `0.35×` camera travel so camera speed is immediately felt on flat `#F3F2EE` / `#141416` grounds.
- **Entrances:**
  - `OM.wordRise(t, t0)` — spring rise + scale where opacity leads the spring (never reads as a generic fade).
  - `OM.popIn(t, t0)` — crisp physical card snap-in.
  - `OM.maskRise(t, t0, i)` — editorial line reveal from behind a clip mask.
- **Carries:**
  - `OM.morphRect(t, t0, t1, A, B)` — one container physically transforms into the next.
  - `OM.zoomThrough(t, t0, t1, target)` — log-space push through a card until it becomes the next stage.
  - **Continuous Crimson Signal Rail (`#E11D2E`)**: SVG vertical/horizontal path whose `stroke-dashoffset` races ahead of the camera from station to station, physically connecting every beat.

---

## 4. Creative Studio Brand & QA Checklist

- [ ] **Continuous World:** Zero full-screen `opacity: 0 → 1` slideshow cuts between acts.
- [ ] **Dead-Still Reading Windows:** Camera speed = `0` while viewers read Burmese headlines, code specs, or CTA cards.
- [ ] **Simple Red & White Lock:** Strictly `#F3F2EE`, `#141416`, `#FFFFFF`, `#0A0A0A`, `#E11D2E`.
- [ ] **Myanmar Unicode Safe Zones:** Bundled `NotoSansMyanmar-VF.ttf`, `line-height >= 1.48`, captions strictly inside `left: 120px`, `width: 780px`, `top: 1340px`.
- [ ] **Visual QA:** Run `hyperframes snapshot --at ...` and inspect contact sheets with `read_file` before rendering final MP4.

---
name: social-infographic-designer
description: >-
  Design and render simple, clean Red & White Myanmar + English social media
  infographics, 7-slide TikTok Photo Mode carousels (4:5 or 9:16), Facebook
  albums (4:5), Before/After cards, AI Summary bar charts, fanned idea cards,
  SOP checklists, and keyword-comment CTA slides with crisp Myanmar Unicode
  typography. Use whenever the user wants to create an infographic, carousel,
  comparison graphic, playbook, or visual explainer post for TikTok, Facebook,
  or Telegram.
---

# Social Infographic Designer

Create ultra-clean, high-save **Myanmar + English Red & White infographics** using two brand-locked systems in `.agents/brand.md`:
1. **Style A — Warm Editorial Paper + Dark Bookend *(Recommended Default for Technical Explainers, Feature Updates, Terminal Guides & Cheat Sheets)***:
   - Stylesheet: [resources/editorial-paper.css](./resources/editorial-paper.css) | Reference: `ref/images/2026-12-06-warm-editorial-paper-bookend-ref.md`.
   - **Dark Bookend Rhythm**: Slide 1 **Dark Obsidian Cover (`#0D0D0F` + Marble Thinker + glowing red kicker + left-red-bar curiosity pill)** → Middle Slides **Warm Editorial Paper (`#EFEAE4` flat hairline cards `#F7F4EF`, sharp rectangular `#111111` headline block, giant `#C81E2B` stats, cited quote cards, grouped numbered lists with red-circle spotlights, minimal `#141518` dark terminal + thin rule pill)** → Final Slide **Dark Obsidian Astronaut Bookend CTA (`#0D0D0F` + glowing red capsule + `Telegram - {{DM_HANDLE}}`)**.
2. **Style B — Classic Clean White Visual Diagrams *(Rotate for Multi-Tip Playbooks, Before/After & SOP Checklists)***:
   - Stylesheet: [resources/mode-r.css](./resources/mode-r.css) | Pure white `#FFFFFF` canvas, bold red accents (`#DC2626`/`#E11D2E`), tilted mini-UI cards, curved red arrows, and checklist clipboards.

## Before Designing

1. Read `.agents/brand.md` (**Unified Simple Red & White System**, Warm Editorial Paper + Dark Bookend tokens, typography, and safe zones).
2. Read `.agents/product-marketing.md` (Agentic AI & Coding Agent audience segments — Dev/Student learners vs. Builders optimizing Subagents/Skills/Hooks/MCP — plus rotating CTAs & {{DM_FUNNEL}} funnel).
3. Review HTML/CSS blueprints in [references/templates.md](./references/templates.md) and `ref/images/2026-12-06-warm-editorial-paper-bookend-ref.md`.

---

## Step 1 — Choose the Slide Architecture

### Architecture A: 6-Slide Warm Editorial Paper + Dark Bookend *(Default for Dev Updates, Concepts & Deep-Dives)*
| Slide | Role | Visual Archetype (`editorial-paper.css`) |
| :---: | :--- | :--- |
| **01** | **Dark Obsidian Hook Cover** | `#0D0D0F` grid + top-right `{{PRIMARY_HANDLE}}` pill + glowing `#E11D2E` kicker + bold white/red headline + **`.hook-sub-pill` (dark pill w/ `5px` red left bar)** + Stoic Marble Thinker + `{{DM_FUNNEL}}` & `>>>`. |
| **02** | **What Changed / Hero Metric + Flow** | `#EFEAE4` paper + `WHAT CHANGED` / `2 / 6` + Line 1 ink & Line 2 **`.ink-block` (`#111111` rectangle)** + giant `#C81E2B` stat (`~367K tokens`) + 2-line explainer + Node → `↓` → 2-col Blush/Neutral split cards. |
| **03** | **Evidence Quote + Numbered Breakdown** | **`.quote-card`** (`5px` red left bar + official doc quote + monospace source & date) + **`.num-list-card`** (outlined circles `(1)`, `(2)`) + **`.callout-red`** honest builder warning box. |
| **04** | **How to Control It (Dark Terminal)** | Minimal macOS **`.paper-term`** (`#141518`, muted comments, white commands, `#F04452` red hero command) + **`.callout-ink`** thin black-bordered single-rule pill with red dot. |
| **05** | **Cheat Sheet / Gotcha Spotlight** | Unified 3-row **`.num-list-card`** where the critical trap uses **`.num-circle.hot`** (solid `#C81E2B` red circle) + bottom **`.callout-red`** compatibility/rollout note. |
| **06** | **Dark Obsidian Astronaut CTA** | `#0D0D0F` bookend + centered 4-line CTA with glowing `#E11D2E` capsule + dark burgundy frosted frame + pop-out Red & White Astronaut (`cta-astronaut-red-white.png`) + floating `TG Telegram - {{DM_HANDLE}}` pill + dots & `DM {{DM_HANDLE}} →`. |

### Architecture B: 7-Slide Classic White Visual Storytelling *(Rotate for Multi-Tip Playbooks)*

For *"X တွေအတွက် AI အသုံးချနည်း ၅ ခု"* or any multi-tip educational carousel, vary the visual diagram across slides so every swipe feels fresh (matching `ref/`):

| Slide | Role | Visual Diagram Archetype (Clean Red & White from `ref/`) |
| :---: | :--- | :--- |
| **01** | **Hero Hook Cover** | Big 2-line headline (Line 1 `#111111`, Line 2 `#DC2626`) + clean solid red divider line + **Central Editorial Icon/Mascot surrounded by 4–5 orbiting tilted white UI cards** (menu/code card, chat bubble, red 5-star card, red `%` tag, checklist) + red sparkle ticks. |
| **02** | **Tip 1: Visual Transformation** | Bold red headline + red divider + 2 punchy Burmese lines + **Tilted `Before` Card (dark gray badge) → curved `#DC2626` arrow → Tilted `After` Card (solid `#DC2626` red badge + red sparkle strokes)** + 1 bottom pro-tip/caution line in `#DC2626`. |
| **03** | **Tip 2: Plain → Upgraded + Callout Pill** | Bold red headline + red divider + 3 short lines + **Outlined Red Callout Pill (`border: 3px solid #DC2626` w/ red icon + benefit)** + **Plain Boring Card → curved red arrow → Rich Upgraded Card** with red title & illustration. |
| **04** | **Tip 3: Chaos Inputs → AI Summary** | Bold red headline + red divider + 2 short prompt lines + **3 stacked tilted input/review cards → curved red arrow → `AI Summary` Dashboard Card** featuring **red `AI` badge + horizontal `#DC2626` progress bars + bold red percentages (`52%`, `28%`, `20%`)**. |
| **05** | **Tip 4: 1 Prompt → 4 Fanned Ideas** | Bold red headline + red divider + 3 short lines (`A • B • C`) + **4 organically tilted fanned white mini-cards** side by side with clean black/red vector icons, bold titles, and light gray skeleton lines. |
| **06** | **Tip 5: Structured SOP / Checklist** | Bold red headline + red divider + 3 short lines + **Thick-outlined Clipboard Card** (red top clip, solid `#DC2626` checked squares, circular icons, Burmese checklist rows) + floating red circle icon + bottom blush summary ribbon (`#FEE2E2`, `SOP + Checklist + Guide`). |
| **07** | **Keyword Comment CTA Slide** | Giant 2-line offer (`... ချက်ချင်းသုံးလို့ရတဲ့` in `#111111` / `AI Prompt ၅ ခု လိုချင်ရင်` in `#DC2626`) + crisp curved red underline + bold red downward arrow + **Giant Solid Red CTA Pill (`CMt မှာ "KEYWORD" လို့ မန့်ခဲ့။`)** + subtle `{{PRIMARY_HANDLE}} • {{DM_FUNNEL}}` footer. |

*(For single-image explainers, Tier Lists, or shorter 4–5 slide posts, cherry-pick the matching slide archetypes from the table above!)*

---

## Step 2 — Choose Platform Aspect Ratio

- **`facebook` (`1080 × 1350`, 4:5)** — **Best default for cross-posting!** Matches the clean spacious vertical card look in `ref/`, displays crisply inside TikTok Photo Mode (centered with zero UI obstruction), AND fills mobile Facebook/IG feeds natively!
- **`tiktok` (`1080 × 1920`, 9:16)** — Full-bleed vertical TikTok Photo Mode (uses generous `top: 240px` / `bottom: 340px` safe-zone padding).
- **`square` (`1080 × 1080`, 1:1)** — Single-image Telegram/Facebook summary diagrams.

---

## Step 3 — Author Self-Contained HTML Slides

Create a folder: `graphics/<YYYY-MM-DD>-<slug>/` with `html/` and `png/` subfolders.
Write `slide-01.html` through `slide-07.html` inside `graphics/<YYYY-MM-DD>-<slug>/html/`.

**Critical Production Rules**:
1. **Offline Myanmar Fonts**: Always include the `@font-face` block pointing to:
   - `{{PLUGIN_DIR}}/skills/social-infographic-designer/resources/fonts/noto-sans-myanmar-my.woff2`
   - `{{PLUGIN_DIR}}/skills/social-infographic-designer/resources/fonts/noto-sans-myanmar-latin.woff2`
2. **Pure White Simplicity**: Keep `#FFFFFF` clean and open — avoid cluttered background textures or extra accent colors outside `#111111`, `#DC2626`, `#FEE2E2`, and neutral `#E5E7EB` / `#6B7280`.
3. **Optional Text-Free AI Visuals**: If a slide needs a real photograph (like Before/After dish photos) or a custom mascot illustration, generate a **strictly text-free** image via `gemini-api-cli` or `image-generator`, save to `graphics/<slug>/assets/`, and embed it inside a clean HTML card with `object-fit: cover`.
4. **Zero Crowding**: Max 2–3 short Burmese lines above the diagram. Let the visual diagram carry 55–65% of the slide height!

---

## Step 4 — Render to Crisp PNGs

Run [scripts/render-infographic.sh](./scripts/render-infographic.sh):

```bash
# Batch-render all slides at 4:5 (1080x1350 — ideal for BOTH TikTok Photo Mode & Facebook)
bash .agents/plugins/social-infographic-studio/skills/social-infographic-designer/scripts/render-infographic.sh \
  graphics/<slug>/html \
  graphics/<slug>/png \
  facebook

# Or full-bleed 9:16 TikTok (1080x1920)
bash .agents/plugins/social-infographic-studio/skills/social-infographic-designer/scripts/render-infographic.sh \
  graphics/<slug>/html \
  graphics/<slug>/png \
  tiktok
```

---

## Step 5 — Mandatory Visual QA Check

1. Open rendered PNGs (at minimum Slide 1, a middle diagram slide, and Slide 7 CTA) using `read_file`.
2. Check:
   - Zero Myanmar vowel/diacritic clipping (`line-height >= 1.44`).
   - Crisp `#111111` & `#DC2626` contrast against pure `#FFFFFF` white.
   - Balanced whitespace, clean card tilt, no clipped shadows or overflowing text.
3. Refine any HTML imperfections and re-render until spotless.
4. Deliver the PNG file links + a ready-to-post Myanmar TikTok/Facebook caption matching the keyword CTA!

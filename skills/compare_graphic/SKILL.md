---
name: compare_graphic
description: >-
  Design and render character-free Agentic AI, Coding Agent, tool, and concept
  comparison carousels and knowledge-sharing graphics for {{PRIMARY_HANDLE}} in
  clean Simple Red & White editorial style. Features scroll-stopping swipe-hook Slide 1 covers, signature dashed-crosshair
  ("ဒါ မသုံးနဲ့ ✕" vs "ဒါ သုံး ✓") head-to-head comparison slides, occasional
  3-Tier Progression Ladder ("မကောင်းဘူး → ကောင်းတယ် → အကောင်းဆုံး") comparison
  cards, verified offline SVG tool & Agentic AI primitive icons (Coding Agents,
  Subagents, Skills, Hooks, MCP, Rules), "ဘာလို့လဲ?" knowledge cards,
  quick-reference Save matrices, and rotating CTA slides. Invoke via
  /compare_graphic or whenever comparing Coding Agents, Agentic AI primitives,
  models, or workflows.
---

# `compare_graphic` — AI Model & Tool Comparison Graphic System

Produce ultra-scannable, high-save **AI model & tool comparison carousels** for TikTok Photo Mode (`4:5` default or `9:16`) and Facebook Albums (`4:5`), distilled from `./ref/` and locked to `{{PRIMARY_HANDLE}}`'s **Simple Red & White** brand system (`.agents/brand.md`).

> **How to invoke**: `/compare_graphic <topic or tools/concepts to compare>` (e.g., `/compare_graphic Claude Code vs Cursor vs Codex`, `/compare_graphic Subagent vs Skill vs Hook vs MCP`, or `/compare_graphic Coding Agent workflow upgrades`).

---

## Hard Rules (Non-Negotiable)

1. **ZERO CHARACTERS ON CONTENT SLIDES (Strict)**: NEVER add talking-head photos, human faces, cartoon mascots, cute robots, or person/avatar silhouettes on Hook, Comparison, Spec-Battle, or Summary slides (Slides 1 to N-1). Every content slide is purely clean typographic hierarchy, verified app-icon tiles, dashed crosshair / 3-tier ladder tables, metric bars, and knowledge takeaways. *(The **only approved exception** is the bundled Simple Red & White Waving 3D Astronaut cutout `resources/assets/cta-astronaut-red-white.png` when using closing **CTA E — Variant B**.)*
2. **Simple Red & White Editorial Palette (2 Canvas Flavors)**:
   - **Classic White Studio (`resources/compare.css`)**: `#FFFFFF` → `#EFEFEF` soft studio canvas, `#0A0A0A` ink + black grunge brush banner, `#E11D2E` single UI accent, muted slate `#71717A` for `✕` Skip side, elevated `#E11D2E` red border for `✓` Pick side.
   - **Warm Editorial Paper + Dark Bookend (`editorial-paper.css` — Upgraded 2026-12-06 Style, `ref/images/2026-12-06-warm-editorial-paper-bookend-ref.md`)**: Rotate frequently for crisp technical comparisons & cost breakdowns! Uses `#0D0D0F` Dark Obsidian Cover (with left-red-bar `.hook-sub-pill`) → `#EFEAE4` Warm Editorial Paper middle slides (flat `#F7F4EF` hairline cards, sharp rectangular `#111111` highlight headline block, cited evidence `.quote-card`, grouped `.num-list-card` with solid red `.num-circle.hot` spotlight, minimal `#141518` terminal) → `#0D0D0F` Dark Obsidian Astronaut Bookend CTA.
   - Official tool brand colors are permitted **strictly inside `.icon-plate`** so viewers recognize icons in 0.3 seconds. Never add neon green/cyan/amber UI badges.
3. **Slide 1 Must Trigger a Swipe (Curiosity Gap)**: Never make a flat title-only cover. Combine a sharp Myanmar+English hook headline with a **visual teaser** (open loop) so viewers physically want to swipe to Slide 2.
4. **Objective Field-Specific Matchups (Never Single-Tool Bashing)**: Always compare the real **Good vs Best** (or Legacy Pattern vs Agentic Primitive) *inside each specific use case* — never put the same tool on the `✕` side across every slide. Let different Coding Agents or Agentic AI primitives win where they genuinely excel (e.g., *Cursor ✕ vs Claude Code ✓* for deep multi-file refactors, *Claude Code ✕ vs Cursor ✓* for fast inline visual diffs, *Chat Prompting ✕ vs Hooks ✓* for deterministic lint/test enforcement, *Mega Prompt ✕ vs Skills ✓* for reusable domain SOPs, *Single Long Thread ✕ vs Parallel Subagents ✓* for clean context isolation).
5. **Knowledge Sharing, Not Empty Hype**: Every comparison slide must include a concrete **"ဘာလို့လဲ?" (Why It Wins)** explanation card (1–2 crisp spoken Burmese lines) plus a specific takeaway — never vague *"10x better"* filler.
6. **Rotate Closing / CTA Slide Styles (Never Repeat the Same CTA)**: Never default every carousel to the blurred-freebie `"CMt မှာ ... မန့်ခဲ့"` card. Rotate across the 5 closing styles in Step 3 (`CTA A: Builder Rule + Save/Share/Follow`, `CTA B: 1-Letter Quick Poll`, `CTA C: Dark-Invert Direct Offer`, `CTA D: Freebie Pack` only when an actual freebie exists, and `CTA E: Course / DM Capsule Pill + Pop-Out Studio Frame` occasionally for course/DM pushes).
7. **100% HTML/CSS Myanmar Unicode**: Never generate Burmese text in an AI image model. Always use bundled `NotoSansMyanmar-VF.ttf` via `compare.css` (`line-height >= 1.48`, zero negative letter-spacing, zero 1-word orphan wraps).
8. **Mandatory Visual QA**: After rendering PNGs via `render-infographic.sh`, inspect **EVERY** rendered PNG with `read_file` before delivering to the user.

---

## Before Designing (Quick Context Load)

1. Check `.agents/product-marketing.md` for audience segment (**Segment A: Myanmar Dev/Students transitioning to Coding Agents** vs **Segment B: Builders optimizing Subagents/Skills/Hooks/MCP**) and the active {{DM_FUNNEL}} funnel.
2. Pick the right icon SVGs from [references/tool-icons.md](./references/tool-icons.md).
3. Pick the HTML layouts from [references/slide-templates.md](./references/slide-templates.md).

---

## Step 1 — Match the Exact Slide Count & Mode (Never Force 7 Slides)

**Flexible Slide-Count Rule**: NEVER force or pad to 7 slides by default.
- If the user asks for **3, 4, 5, 6, 7, or 8 slides** (e.g., *"4 slides ပဲ"*, *"3 slides လောက်"*), **generate that exact slide count**.
- If the user gives **N comparisons** without specifying a slide count, choose the **tightest natural count** that fits cleanly without filler slides.

### Exact Slide-Count Recipes

| Requested Count | Recommended Structure |
| :---: | :--- |
| **1 slide** | Standalone **Crosshair `✕ vs ✓` + Why Card** (or single Cheat-Sheet Matrix) at `4:5` or `1:1` |
| **3 slides** | **S1** Swipe Hook → **S2** Core Crosshair `✕ vs ✓` + Why Card → **S3** Quick Takeaway / Verdict + Compact CTA Bar |
| **4 slides** | **S1** Swipe Hook → **S2–S3** Crosshair Compares (2 items) → **S4** Summary Matrix + Compact CTA Footer/Banner *(or pure CTA)* |
| **5 slides** | **S1** Swipe Hook → **S2–S4** Crosshair Compares (3 items) → **S5** Summary Matrix + Compact CTA *(or 2 items + Matrix + CTA)* |
| **6 slides** | **S1** Swipe Hook → **S2–S4** Crosshair Compares (3 items) → **S5** Summary Matrix → **S6** Keyword CTA *(or 4 items + combined Summary/CTA on S6)* |
| **7–8 slides** | **S1** Swipe Hook → **S2–S5/S6** Crosshair Compares (4–5 items) → **Penultimate** Summary Matrix → **Final** Keyword CTA |

### Comparison Modes (Works at Any Slide Count)

| Mode | Best For | Middle Slide Style |
| :--- | :--- | :--- |
| **A. Agentic Workflow / Tool Swap** | *"Coding Agent / Agentic AI အလုပ်အလိုက် ဘယ်ဟာသုံးမလဲ"* (IDE Edits / Repo Refactor / Guardrails / Tool Integration) | Dashed Crosshair (`ဒါ မသုံးနဲ့ ✕` vs `ဒါ သုံး ✓`) + `WHY IT WINS` box |
| **B. 1v1 Coding Agent Showdown** | Comparing 2 rivals (e.g., *Claude Code vs Cursor*, *Codex vs Claude Code*, *Antigravity vs Windsurf*) | Mix of Crosshair & 3-Metric Spec-Bars + "ဘယ်အချိန် ဘယ်ဟာသုံးမလဲ" Verdict |
| **C. Agentic Concept / Primitive Compare** | Demystifying core Agentic AI building blocks (*Subagent vs Skill*, *Hooks vs Rules*, *MCP vs CLI*, *Workflow vs Agent*) | Dashed Crosshair (`X ✕` vs `Y ✓` per scenario) or Side-by-Side Role Breakdown + `"ဘယ်အချိန် ဘယ်ဟာသုံးမလဲ"` box |
| **D. Single-Image Viral Card** | Fast Facebook / Telegram drop or teaser | 1 standalone Crosshair Compare + Why Card (`4:5` or `1:1`) |
| **E. 3-Tier Progression Ladder *(Rotate Occasionally)*** | Ranking **3 tools or workflow tiers per task** (*Basic → Good → Best* / `မကောင်းဘူး → ကောင်းတယ် → အကောင်းဆုံး`), e.g. *Copy-Paste → IDE Autocomplete → Coding Agent* or *3 tools ranked per job* | Ref-inspired recessed gray tray + 3 stacked floating white pill-cards (`Slate → Black → Hero Red #E11D2E` bordered winner) + chevron-tail arrows (`>>>>→`) + compact `ဘာလို့လဲ?` strip (`Template 2B`). Use ~1 in every 3 compare decks for fresh layout rotation (`ref/2026-12-03-tier-ladder-compare-ref.md`). |

*(Always update `.footer .dots` to have the exact number of `<i>` dots matching the deck's total slide count!)*

---

## Step 2 — Craft Slide 1 (Swipe-Inducing Hook Copy + Visual)

Slide 1 is the API contract: if it fails the **1-Second Test**, nobody swipes.

### Proven Myanmar + English Swipe-Hook Formulas
Pick the formula matching the user's topic (keep Line 1 <= 7 words, Brush Line <= 6 words):

1. **Agentic Concept Confusion Hook (Highest Save Rate)**
   - Line 1 (Black): `Subagent, Skill နဲ့ Hook`
   - Brush Banner (White on Black): `ဘာတွေ တကယ်ကွာလဲ?`
   - Subline: `Agentic AI တည်ဆောက်တဲ့အခါ **ဘယ်အချိန် ဘယ်ဟာသုံးမလဲ**`
2. **Legacy Habit vs Agentic Swap Hook**
   - Line 1 (Black): `Copy-Paste နဲ့ပဲ Code ရေးနေလို့`
   - Brush Banner: `အချိန်ကုန်နေတုန်းလား?`
   - Subline: `ဒါ မသုံးနဲ့ ✕ / **ဒါ သုံး ✓** (Agentic Coding 2026)`
3. **1v1 Coding Agent Rivalry Hook (Triggers Comment Debates)**
   - Line 1 (Black): `Claude Code နဲ့ Cursor`
   - Brush Banner: `ဘယ်ဟာ တကယ်ပိုကောင်းလဲ?`
   - Subline: `လက်တွေ့သုံးကြည့်ပြီး **အချက် ၃ ချက်** နဲ့ ယှဉ်ပြမယ်`
4. **Developer Stack Upgrade Hook**
   - Line 1 (Black): `Developer တွေ မသိမဖြစ်`
   - Brush Banner: `Coding Agent Setup ၄ ခု`
   - Subline: `Prompt ရိုက်ရုံအဆင့်ကနေ **Real Agentic Workflow** ပြောင်းဖို့`

### Rotate Slide 1 Visual Layouts (Anti-Copy Rule)
Never use the exact same Slide 1 layout twice in a row. Rotate between the 3 templates in [references/slide-templates.md](./references/slide-templates.md):
- **Hook Layout 1A — Blurred Teaser Matrix** *(Default)*: Shows Row 1 unlocked (`Content ရေးဖို့: ChatGPT ✕ → Claude ✓`) + Rows 2–3 blurred (`🔒 Swipe ပြီး ဆက်ကြည့်`) + dark CTA bar `SWIPE →`.
- **Hook Layout 1B — Mystery Crosshair Teaser**: Mini `✕ vs ✓` card showing the popular default tool on the left (`✕`) vs a bold red `?` mystery tile + `"အလုပ် ၄ မျိုးအတွက် အကောင်းဆုံး AI တွေ →"` on the right.
- **Hook Layout 1C — 1v1 Rivalry Face-Off**: Giant two-tile showdown (`Tool A` vs `Tool B` with black `VS` medallion + 3 mini category pills below: `Coding • Speed • Cost`).

---

## Step 3 — Build Slides 2–N (Crosshair Compare + Knowledge Sharing)

### Core Comparison Slide Anatomy (From `ref/`, Character-Free)
1. **Top Meta Bar**: Red square number tile (`01`) + `COMPARE 01 / 04` + right-side category pill (`● WRITING`, `● CODING`, `● RESEARCH`).
2. **Dark Task Hero Pill (`.task-pill`)**: Crisp `#0A0A0A` rounded box naming the exact task (`Content ရေးဖို့`, `Code ရေးဖို့`, `Research ရှာဖို့`, `PDF / စာဖတ်ဖို့`).
3. **Signature 2×2 Dashed Crosshair Card (`.crosshair-card` + `.crosshair-grid`)**:
   - **Left (`skip`)**: `ဒါ မသုံးနဲ့` + muted `✕` badge → slightly desaturated rounded-square `.tool-tile.skip-tile` → strikethrough tool name → 1 short weakness chip (`"စာသား Robotic ဖြစ်"`).
   - **Right (`pick`)**: `ဒါ သုံး` + bold `#E11D2E` red `✓` badge → elevated `#E11D2E`-bordered `.tool-tile.pick-tile` with `BEST PICK` corner tag → crisp bold tool name → 1 short strength chip (`"Natural Myanmar ပိုကောင်း"`).
4. **Knowledge-Sharing Box (`.why-box`)**: Red-accent left border with `WHY IT WINS • ဘာလို့ ပိုကောင်းတာလဲ` kicker + 1–2 short, practical Burmese sentences explaining the real reason (with 1–2 key phrases highlighted in `<b>` red).
5. **Footer**: `{{PRIMARY_HANDLE}}` + progress dots (active red pill) + `SWIPE →`.

### Alternate Middle Slide Anatomy — Mode E: 3-Tier Progression Ladder (`Template 2B`, Rotate Occasionally)
Use **sometimes** (~1 in 3 compare decks, or whenever a task naturally splits into 3 maturity/quality levels) so the profile grid stays visually dynamic (see `ref/2026-12-03-tier-ladder-compare-ref.md`):
1. **Centered Category Headline (`.tier-header`)**: Red keyword + dark action tail (`<span class="h-red">Coding Agent</span> ရွေးဖို့အတွက်`) + optional short context subtitle.
2. **Recessed Gray Tray (`.tier-tray`) + 3 Floating White Pill Cards (`.tier-card`)**:
   - **Row 1 — `.tier-low` (`မကောင်းဘူး` / `အခြေခံ`)**: Muted slate `#71717A` verdict + 2–3 word descriptor → muted gray notched chevron arrow (`>>>>→`) → desaturated `.icon-plate` + tool name.
   - **Row 2 — `.tier-mid` (`ကောင်းတယ်`)**: Primary black `#0A0A0A` verdict + 2–3 word descriptor → charcoal chevron arrow → full-color `.icon-plate` + tool name.
   - **Row 3 — `.tier-best` (`အကောင်းဆုံး`)**: Elevated `#FFFFFF` card with **`3.5px solid #E11D2E` border** + `BEST PICK` corner pill → bold `#E11D2E` red verdict + descriptor → red chevron arrow → full-color `.icon-plate` + tool name.
   - *(Strict brand lock: NEVER copy the reference's rainbow purple/yellow/green UI colors — always use `Slate → Black → Red` tonal escalation while keeping official brand colors strictly inside `.icon-plate`.)*
3. **Compact Knowledge Strip (`.tier-why-strip`)**: 1 crisp Burmese line explaining *why* Tier 3 wins for this exact task.
4. **Ref-Style Pill Footer**: `{{PRIMARY_HANDLE}}` + `.footer-dots-pill` + `.footer-swipe-pill` (`ဘေးကိုဆွဲပါ →`).

### Penultimate / Closing Slides (Adapts to Deck Size + 5 Rotating CTA Styles)
- **For 6–8 slide decks**: Give the **Quick-Reference Summary Matrix** (the Save Magnet: `Task | ✕ Skip | ✓ Use`) its own slide (Slide N-1), followed by a fresh **Closing / CTA Slide** (Slide N) picked from the 5 styles below.
- **For compact 3–5 slide decks**: Combine the **Summary Matrix** (or 1-line Verdict) + a compact closing CTA strip cleanly on the final slide so nothing feels padded.

**5 Rotating Character-Free Closing / CTA Styles** *(never repeat the same CTA twice in a row)*:
1. **CTA A — Builder Rule + Save / Share / Follow Trio** *(Default for knowledge & compare posts!)*: Clean editorial takeaway card (*"AI Tool များဖို့ မလိုဘူး — အလုပ်နဲ့ ကိုက်တဲ့ Tool ရွေးတတ်ဖို့ပဲ လိုတယ်"*) + 3 crisp action tiles (`SAVE` / `SHARE` / `FOLLOW`) + sleek bottom `{{DM_FUNNEL}}` bar. Pure authority, zero spam.
2. **CTA B — 1-Letter Quick Poll (`A / B / C / D`)**: Bold question (*"မိတ်ဆွေရော နေ့တိုင်း ဘယ် AI အသုံးများဆုံးလဲ?"*) + 4 clean horizontal choice cards (`A / B / C / D`) + dark action strip (`Comment မှာ A / B / C / D မန့်ခဲ့ဗျာ!`). Lowest-friction comment boost.
3. **CTA C — Dark-Invert Direct Offer Card**: High-contrast `#0A0A0A` editorial centerpiece card on the white canvas showcasing **Agentic Coding Crash Course** & **Custom Agentic AI Workflow Setup** + solid `#E11D2E` red `Telegram → {{DM_HANDLE}}` button. Best for BOF conversion.
4. **CTA D — Keyword Comment Freebie Card**: Use **only** when delivering a genuine freebie/sheet (`CMt မှာ "KEYWORD" လို့ မန့်ခဲ့`), never as a default filler slide.
5. **CTA E — Course / DM Capsule Pill + Pop-Out Studio Frame** *(Rotate occasionally — `Template 5E`, `ref/images/2026-12-03-course-dm-pill-cta-ref.md` & `ref/images/2026-12-06-warm-editorial-paper-bookend-ref.md`)*: Centered 4-line inquiry stack (Giant `#E11D2E` red topic + qualifier + full-width solid `#E11D2E` red capsule pill `TikTok Chat Box နဲ့ Telegram မှာ " ... " လို့ပို့ထားပြီး` + `သင်တန်းဆက်သွယ် စုံစမ်းနိုင်ပါတယ်။`) above a pop-out studio window + floating bottom-right **`Telegram - {{DM_HANDLE}}`** pill. Supports **3 variants**:
   - **Variant E-Dark (`editorial-paper.css`, Preferred when paired with Dark Obsidian Slide 1)**: `#0D0D0F` obsidian canvas + dark burgundy frosted frame (`#1C1517`) + pop-out 3D Red & White Astronaut (`cta-astronaut-red-white.png`) + glowing red capsule + bottom dots & `DM {{DM_HANDLE}} →` — creates a crisp Dark Bookend deck rhythm.
   - **Variant B (`Template 5E-B`, Light Canvas Default)**: White canvas + blush frame + bundled Red & White Waving 3D Astronaut cutout.
   - **Variant A (`Template 5E-A`, Builder Alt)**: Character-free 3D dark `#111214` Agentic Terminal popping above the frame for advanced Segment B decks.

---

## Step 4 — Author HTML, Render PNGs & Run Mandatory Visual QA

1. Create output folder:
   `graphics/<YYYY-MM-DD>-<slug>/` with `html/` and `png/` subfolders.
2. Copy or link `.agents/skills/compare_graphic/resources/compare.css` into `html/` (or reference via `{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css`).
3. Author `slide-01.html` through `slide-0N.html`.
   - Default aspect ratio: **`facebook` (`1080×1350`, 4:5)** — optimal for BOTH TikTok Photo Mode and Facebook Albums.
   - If the user asks for full-bleed `9:16` TikTok, add `class="tiktok"` to `<body>` and `.canvas` and render with `tiktok` preset (`1080×1920`).
4. Render all slides to crisp PNGs:
   ```bash
   bash {{PLUGIN_DIR}}/skills/social-infographic-designer/scripts/render-infographic.sh \
     graphics/<YYYY-MM-DD>-<slug>/html \
     graphics/<YYYY-MM-DD>-<slug>/png \
     facebook
   ```
5. **Mandatory Visual QA**: Open **EVERY** rendered PNG in `graphics/<YYYY-MM-DD>-<slug>/png/` with `read_file` and check:
   - [ ] Zero characters, faces, mascots, or avatar silhouettes anywhere.
   - [ ] Slide 1 passes the 1-Second Test and creates obvious swipe curiosity.
   - [ ] Dashed crosshair lines (`+`) align cleanly with zero text collision.
   - [ ] Zero Burmese diacritic/vowel clipping (`line-height >= 1.48`), zero 1-word orphan line wraps, zero horizontal overflow.
   - [ ] Footer progress dots match slide count and clear all bottom cards cleanly.
   - Fix any imperfection in HTML and re-render until spotless.

---

## Step 5 — Deliver Complete Publish-Ready Package

Always save companion copy to `copy/<YYYY-MM-DD>-<slug>.md` containing:
1. **TikTok Photo Mode Caption** (bilingual Myanmar+English, punchy hook line, comment-keyword trigger, 4–6 targeted hashtags).
2. **Facebook Album Companion Post** (structured scannable summary + {{DM_FUNNEL}} CTA).
3. **Comment Auto-Reply / DM Script** for users who comment the keyword.

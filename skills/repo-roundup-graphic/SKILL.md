---
name: repo-roundup-graphic
description: >-
  Search for currently trending, popular, and genuinely useful GitHub
  repositories and turn them into high-save TikTok Photo Mode (4:5 or 9:16) and
  Facebook carousel slides for {{PRIMARY_HANDLE}} in dark editorial Red & White
  style. Supports A/B testing Slide 1 covers (Creator Character Reaction vs
  Stoic Marble Thinker), real GitHub repo preview cards with verified star
  counts, weekly surge badges, license tags, and copyable install commands, plus
  a dedicated TikTok Profile ({{PRIMARY_HANDLE}}) Follow CTA closing slide. Invoke
  via /repo-roundup-graphic or whenever creating trending GitHub repo roundup
  carousels.
---

# `repo-roundup-graphic` — Trending GitHub Repo Roundup Carousel System

Search, verify, and design ultra-scannable, high-save **Trending GitHub Repo Roundup** carousels for TikTok Photo Mode (`4:5` default or `9:16`) and Facebook Albums (`4:5`), inspired by `repo_graphic_ref/` and locked to `{{PRIMARY_HANDLE}}`'s **Dark Editorial + Simple Red & White** brand system (`.agents/brand.md`).

> **How to invoke**: `/repo-roundup-graphic [topic or niche] [count]`
> Examples:
> - `/repo-roundup-graphic` *(default: 6 trending & useful AI / Coding Agent / Dev Tool GitHub repos this week)*
> - `/repo-roundup-graphic MCP and Claude Code repos 5`
> - `/repo-roundup-graphic self-hosted dev tools --ab-cover` *(renders BOTH Slide 1A Character Reaction + Slide 1B Stoic Marble Thinker covers for A/B testing)*

---

## Hard Rules (Non-Negotiable)

1. **Real, Verified Repos Only (Zero Hallucinated Metrics)**:
   - Every repository MUST be live-verified via `search_web` and/or GitHub API (`https://api.github.com/repos/<owner>/<repo>`) before designing.
   - Verify exact `owner / repo`, total stars (`★`), license (`MIT`, `Apache-2.0`, etc.), and a **real, working install or quick-start command** from its actual README.
   - For the red highlight badge (`+X,XXX this week`), use **real weekly star velocity** from GitHub Trending / OSS Insight / Star History if verified; if weekly delta isn't available, use an honest real badge (`Trending #1`, `New Launch`, `Hot This Week`, or `v2.0 Release`) — **never fabricate star deltas**.
2. **Real Visual Previews (No Fake UI Drawings)**:
   - Harvest real screenshots, demo GIF frames, or the official GitHub OpenGraph preview (`https://opengraph.githubassets.com/1/<owner>/<repo>`) into `graphics/<YYYY-MM-DD>-<slug>/assets/`.
   - Only fall back to a clean `#111214` terminal output card when a CLI-only repo has zero visual screenshots in its README.
3. **Brand Palette Lock (`#0A0B0D` / `#FFFFFF` / `#E11D2E`)**:
   - Strictly **Obsidian Dark Canvas + Crisp White Ink + Brand Red (`#E11D2E`)** as the single UI accent (replacing any green/amber/cyan pills from external references).
   - Official repo screenshots keep their natural colors inside the rounded preview frame.
4. **Slide 1 A/B Test Support (Creator Character vs. Stoic Marble Thinker)**:
   - Always support **Variant A (`Creator Character Reaction`)** and **Variant B (`Stoic Marble Thinker`)** on Slide 1.
   - If the user asks to test both (or hasn't picked a winner yet), render **both** `slide-01a-character.png` and `slide-01b-stoic.png` so they can compare or A/B test on TikTok.
5. **Final Slide = TikTok Profile Follow CTA (`{{PRIMARY_HANDLE}}`)**:
   - Always close the deck with the **TikTok Profile Card CTA** showing `{{PRIMARY_HANDLE}}`, a bold `#E11D2E` **Follow** button, and a crisp Myanmar + English prompt to follow for more useful repos & Agentic AI tools (+ Save this post).
6. **100% HTML/CSS Myanmar Unicode + Zero TikTok UI Overlap**:
   - Never generate Burmese text inside an AI image model. Use bundled `NotoSansMyanmar-VF.ttf` (`line-height >= 1.48`, zero negative letter-spacing, zero 1-word orphan wraps).
   - Always address viewers as **`မိတ်ဆွေ`** (never `မင်း` or `သင်`).
   - Keep bottom padding generous (`>= 104px` on `4:5`, `>= 340px` on `9:16`) so TikTok's bottom carousel dots **never** cover the install command bar.
7. **Mandatory Visual QA**:
   - After rendering PNGs via `render-infographic.sh`, inspect **EVERY** rendered PNG with `read_file` before delivering.

---

## Before Designing (Quick Context Load)

1. Read `.agents/brand.md` and `.agents/product-marketing.md` for voice, audience, and palette rules.
2. Stylesheet: [resources/repo-roundup.css](./resources/repo-roundup.css)
3. HTML templates & inline SVGs: [references/slide-templates.md](./references/slide-templates.md)
4. Stoic cover prompt formula: `ref/images/2026-12-03-dark-editorial-poster-cover-ref.md`

---

## Step 1 — Discover & Verify Popular, Useful GitHub Repos

Run live research to find **5–6 repos** (or the user's requested count) that are blowing up **right now** and genuinely useful to Myanmar developers, students, and Agentic AI builders:

### 1.1 Search Queries
Use `search_web` with current-week queries (adjust month/year to current date):
- `"github trending" this week AI OR agent OR coding OR developer tools`
- `site:github.com trending repositories this week MCP OR skills OR claude OR agent`
- `viral github repos this week open source developer tools`
- Optional niche focus if requested (e.g. self-hosted tools, UI/diagram skills, terminal tools, local AI).

### 1.2 Quality Filter (Must Pass 4/4)
- **Useful right now**: Solves a real engineering, AI agent, productivity, or builder pain point (skip pure meme repos, empty lists, or paywalled wrappers).
- **Strong traction**: Rapid recent star growth or high community buzz.
- **Visual proof**: Has a clean README screenshot, architecture visual, mobile/desktop UI, or strong GitHub OG banner.
- **1-line tryability**: Has a clear install/run command (`npx ...`, `claude plugin install ...`, `pip/uvx ...`, `docker compose up`, or `Ask your agent: "Install ..."`).

### 1.3 Verify Metadata & Download Real Assets
Save all assets to `graphics/<YYYY-MM-DD>-<slug>/assets/`:
- Check GitHub API (`curl -s https://api.github.com/repos/<owner>/<repo>`) or web search to verify exact `stargazers_count`, `license.spdx_id`, and `description`.
- Download the best visual preview for each repo (`repo-01.png` .. `repo-06.png`):
  - Prefer crisp UI/demo screenshots from the repo's README (`raw.githubusercontent.com/...`).
  - If the repo has two complementary visuals (e.g., 2 mobile screens like `openGym`, or 2 style cards like `hyperframes`), download both (`repo-04a.png`, `repo-04b.png`) and use the `.preview-dual-offset` or `.preview-dual-mobile` layout!
  - Fallback: `https://opengraph.githubassets.com/1/<owner>/<repo>`.

---

## Step 2 — Choose / A/B Test Slide 1 (Cover Hook)

Slide 1 is the **1-Second Scroll Stop**. Always pair a dark-vignetted hero visual with:
- GitHub Octocat icon + solid `#E11D2E` Red pill (`TRENDING THIS WEEK` / `ဒီအပတ် TRENDING`)
- Giant stacked headline (English + Myanmar or Myanmar-led with 1 `#E11D2E` red accent line):
  - Example A (Bilingual Punch):
    - Line 1 (White): `ဒီအပတ် Viral ဖြစ်နေတဲ့`
    - Line 2 (Red `#E11D2E`): `GitHub Repos 6 ခု`
    - Line 3 (White): `မသိမဖြစ် သိမ်းထားပါ`
  - Example B (English-First Dev Hook, `repo_graphic_ref` cadence):
    - Line 1 (White): `6 GitHub repos`
    - Line 2 (Red `#E11D2E`): `blowing up`
    - Line 3 (White): `right now.`
- Proof stat line right below the headline (e.g., `#1 က ၁ ပတ်တည်းနဲ့ 239K stars ရသွားတယ်` or `#1 gained 45K+ stars this week.`)
- Crisp white pill CTA (`Swipe ပြီးကြည့်မယ် →` or `Swipe to see them →`)

### Slide 1 Cover Variants (Built for A/B Testing)

| Variant | File Name | Visual Subject | When to Use |
| :--- | :--- | :--- | :--- |
| **Variant A: Creator Character Reaction** | `slide-01a-character.html` | User's own character image / reaction portrait (`assets/creator-reaction.png`) with dark cinematic vignette so the creator is reacting to the trending repos (pointing, surprised, or nodding toward the headline/card). | Testing personal brand recognition, warmth, and creator reaction engagement on TikTok. |
| **Variant B: Stoic Marble Thinker** | `slide-01b-stoic.html` | Signature `#0D0D0F` matte obsidian + subtle `60×60px` masked grid + text-free chiaroscuro **Stoic Marble Thinker bust** holding a glowing crimson-white code/terminal glass cube (`ref/images/2026-12-03-dark-editorial-poster-cover-ref.md`). | High-drama dark editorial authority cover; proven scroll-stop aesthetic. |

> **Creator Character & Stoic Asset Rule**:
> - **Default Saved Creator Character**: `ref/creator-assets/creator-character.jpg` (automatically reuse whenever the user says *"use my character"* or requests `--ab-cover`).
> - **Default Saved Stoic Marble Thinker**: `graphics/2026-12-03-agentic-coding-tools-dark-cover/assets/hero-sculpture.jpg` (or generate a fresh topic-matched prop via `ref/images/2026-12-03-dark-editorial-poster-cover-ref.md` whenever the user says *"use stoic"*).
> - If the user provides a new character photo path, copy it to `graphics/<YYYY-MM-DD>-<slug>/assets/creator-reaction.jpg` (and optionally update `ref/creator-assets/creator-character.jpg`).

---

## Step 3 — Build Slides 2 to N-1 (Repo Showcase Cards)

Each repo gets **1 clean, dark-editorial card** (`01` through `06`) modeled on `repo_graphic_ref/`:

1. **Dark Atmospheric Background**:
   - `#0A0B0D` canvas with subtle dimmed/blurred repo or dev backdrop (`opacity: 0.14`, `filter: blur(18px)`) + heavy dark gradient scrim so foreground typography pops with >15:1 contrast.
2. **Oversized Index Header**:
   - Giant `01`..`06` (`Inter` ExtraBold `92px`, `#FFFFFF`) + thin horizontal rule (`1px solid rgba(255,255,255,0.14)`).
   - Top-right subtle brand handle `{{PRIMARY_HANDLE}}` (kept inside TikTok safe zone).
3. **Repo Name & Bilingual Pitch**:
   - Muted `owner /` (`#A1A1AA`, `28px`, monospace/sans)
   - Giant bold white `repo-name` (`64px–74px`, `Inter` ExtraBold; auto-scale down to `52px–58px` for long hyphenated names so it never wraps awkwardly)
   - **1–2 line punchy Myanmar + English explanation** (`30px`, `Noto Sans Myanmar`, `line-height: 1.52`) — explain *what it does in plain builder language*, e.g.:
     - *"AI Agent ကို App တစ်ခုလုံး Binary အဆင့်ထိ Reverse Engineer လုပ်ခိုင်းနိုင်တဲ့ MCP ပါ"*
     - *"HTML ရေးရုံနဲ့ AI Agent တွေ ဗီဒီယို Render ထုတ်နိုင်တဲ့ Open-Source Engine"*
4. **Real Visual Preview Stage (`.preview-stage`)**:
   - Choose the layout matching the repo's real assets:
     - **Single Wide Card (`.preview-single`)**: 1 crisp 16:9 / 16:10 screenshot or GitHub OG card (`max-height: 440px`, `border-radius: 22px`).
     - **Dual Offset Cards (`.preview-dual-offset`)**: 2 staggered landscape cards (top-left + bottom-right overlap, great for multi-style tools like `hyperframes`).
     - **Dual Mobile Screens (`.preview-dual-mobile`)**: 2 tall phone UI screenshots side by side (great for mobile/web tracker apps like `openGym`).
     - **Terminal Fallback (`.preview-terminal`)**: Real dark `#111214` macOS terminal showing actual CLI output if the repo has no visual screenshots.
5. **Bottom Metadata Pill Row (`.meta-row`)**:
   - `★ 275,523` (dark pill `#16171B` with subtle border)
   - `+239,477 this week` (solid **`#E11D2E` Brand Red** pill with bold `#FFFFFF` text)
   - `MIT` / `Apache-2.0` (dark license pill)
6. **Bottom Copyable Command Bar (`.cmd-bar`)**:
   - Full-width dark capsule (`#111214`, `1px solid rgba(255,255,255,0.16)`, `border-radius: 16px`, monospace `24px–26px`) with `#E11D2E` red `$` prompt (or `>` for agent prompt) and the exact install/run command.

---

## Step 4 — Build Final Slide (Platform-Matched CTAs: TikTok + Facebook)

Close every repo roundup carousel with a platform-matched closing slide (or render **both** when cross-posting to TikTok + Facebook so the user swaps only Slide 8):

### Option 4A — TikTok Profile Follow CTA (`slide-08.html`)
- **Top Kicker Pill**: Solid `#E11D2E` Red pill — `FOLLOW FOR MORE`
- **Headline (Burmese + English)**: `အသုံးဝင်တဲ့ GitHub Repos နဲ့` / `Agentic AI Tools တွေ မလွတ်ရအောင်`
- **TikTok Profile Card (`.tiktok-profile-card`)**: Avatar (`creator-character.jpg`), **`{{CREATOR_NAME}}`** (`{{PRIMARY_HANDLE}} • TikTok`), bio, solid **`#E11D2E` `+ Follow on TikTok`** button, and 3-tile post grid preview.
- **Bottom Action Strip**: `Follow နှိပ်ပြီး ဒီ Post ကို Save ထားလိုက်ပါ` + `မိတ်ဆွေ စမ်းကြည့်ချင်တဲ့ Repo နံပါတ်ကို Comment မှာ မန့်ခဲ့ပါ ↓`

### Option 4B — Facebook Engagement CTA (`slide-08b-facebook-cta.html`)
- **Top Kicker Pill**: Solid `#E11D2E` Red pill — `LIKE • COMMENT • SHARE`
- **Headline (Burmese + English)**: `ဒီ Repos 6 ခု အသုံးဝင်တယ်ဆိုရင်` / `သူငယ်ချင်း Dev တွေပါ သိအောင်`
- **3-Action Facebook Card (`.fb-action-card`)**:
  1. **Like** — `နောက်ထပ် Trending Repos တွေ ဆက်တင်ပေးဖို့ Like နှိပ်ထားပါ`
  2. **Comment** *(highlighted in `#E11D2E` red)* — `မိတ်ဆွေ အရင်ဆုံး စမ်းကြည့်ချင်တဲ့ Repo နံပါတ် (01–06) ကို မန့်ခဲ့ပါ`
  3. **Share** — `ကိုယ့် Dev သူငယ်ချင်းတွေနဲ့ Team တွေပါ သုံးနိုင်အောင် Share ထားလိုက်ပါ`
- **Bottom Footer**: `Agentic AI & Coding Agent Posts တွေ မလွတ်ရအောင် Page ကို Follow ထားပါ • {{PRIMARY_HANDLE}}`

---

## Step 5 — Render, Inspect & Deliver Complete Package

### 5.1 Aspect Ratio & Render Command
- **Default (`4:5` `1080×1350`, `facebook` preset)**: Works cleanly on **BOTH** TikTok Photo Mode AND Facebook Albums!
- **Full-Bleed TikTok (`9:16` `1080×1920`, `tiktok` preset)**: Use when the user specifically wants full-bleed 9:16 vertical TikTok slides (add class `ratio-9-16` on `<body>`).

Render all HTML slides in one command:
```bash
bash {{PLUGIN_DIR}}/skills/social-infographic-designer/scripts/render-infographic.sh \
  ./graphics/<YYYY-MM-DD>-<slug>/html \
  ./graphics/<YYYY-MM-DD>-<slug>/png \
  facebook
```

### 5.2 Mandatory Visual QA Checklist
Open **EVERY** rendered PNG using `read_file` and check:
- [ ] **Slide 1 (1-Second Test)**: Headline, GitHub icon, red kicker pill, proof stat, and swipe button are razor-sharp with zero collision over the character face or Stoic bust.
- [ ] **Repo Slides (`01`–`06`)**: Repo name fits cleanly without ugly wrapping; Myanmar description has zero diacritic clipping or 1-word orphan wraps; preview image is crisp and unstretched; red weekly badge stands out; bottom command bar sits cleanly above the safe zone.
- [ ] **Final CTA Slide**: `{{PRIMARY_HANDLE}}` TikTok profile card and `#E11D2E` Follow button are centered, high-contrast, and instantly recognizable.
- [ ] **Zero Non-Brand Accents**: No stray green/yellow/cyan UI pills — strictly `#0A0B0D` / `#FFFFFF` / `#E11D2E`.

### 5.3 Companion Caption (`copy/<YYYY-MM-DD>-<slug>.md`)
Always generate a matching TikTok + Facebook caption file containing:
1. Scroll-stopping 1-line hook matching Slide 1
2. Clean numbered list of all 6 `owner/repo` names + 1-line Myanmar summary (so developers can easily search/copy them!)
3. Save + Follow `{{PRIMARY_HANDLE}}` CTA + relevant hashtags (`#github #opensource #agenticai #codingagent #myanmardev`)

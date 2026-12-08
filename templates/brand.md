# Visual Brand Guidelines — {{CREATOR_NAME}} (`{{PRIMARY_HANDLE}}`)

> Shared visual identity automatically read by `graphic-designer`, `video-producer`, `social-infographic-designer`, `compare_graphic`, and `repo-roundup-graphic`. Run `/studio-setup` to personalize all `{{PLACEHOLDER}}` tokens, or edit this file directly.

---

## 1. Core Brand Palette

> Default preset: **Simple Editorial Red & White** (proven high-contrast social graphic system). Swap `{{BRAND_ACCENT_HEX}}` and `{{BRAND_ACCENT_DARK_HEX}}` to match your brand — keep **one single accent color** for maximum visual discipline.

| Role | Hex | Usage |
| :--- | :--- | :--- |
| **Canvas (Light)** | `{{CANVAS_BG_HEX}}` *(default: `#FFFFFF` → `#EFEFEF`)* | Carousel/infographic background, 3D cards, video caption pills & CTA cards |
| **Warm Editorial Paper** | `#EFEAE4` | Optional warm paper middle-slide aesthetic (`editorial-paper.css`) |
| **Brand Accent (Single Accent)** | `{{BRAND_ACCENT_HEX}}` *(default: `#E11D2E`)* | Badge pills, keyword highlights, number tiles, `✓` result pills, CTA accents |
| **Brand Accent Depth** | `{{BRAND_ACCENT_DARK_HEX}}` *(default: `#B91C1C`)* | Subtle 3D bevels/shadows on accent tiles |
| **Accent Soft Tint** | `{{BRAND_ACCENT_TINT_HEX}}` *(default: `#FEE2E2`)* | Soft micro-badge tint on white cards |
| **Primary Ink (Black)** | `#0A0A0A` | Headlines, brush/highlight banners, body text on light pills |
| **Dark Canvas / Terminal** | `#0D0D0F` / `#111214` | Dark editorial poster covers, video backdrops, and terminal mockups |
| **Secondary Ink / Hairlines** | `#27272A`, `#71717A`, `#E4E4E7` | Subtitles, step labels, footers, subtle borders |

### Hard Rules
1. **Single Accent Only**: Never introduce competing secondary accents or rainbow gradients. Stick strictly to your **Primary Accent, White/Paper, and Black/Neutral Grays**.
2. **Rotate Layouts (Anti-Copy)**: Keep design tokens unified while rotating slide archetypes across posts (Dark Poster Cover, Terminal Proof, Architecture Flow, Before/After VS, Checklist, Freebie CTA).
3. **Never Render Body/Headline Text Inside AI Image Models**: Always render all text in HTML/CSS using your configured fonts. Use AI image generation strictly for **text-free editorial photos, studio shots, or 3D props** saved in `graphics/<slug>/assets/`.
4. **Scannable Slides Only**: Max **1 idea per slide**, **~12 words** per headline, and **1–3 short lines** of body copy.

---

## 2. Carousels & Graphics

- **Signature Footer**: `{{PRIMARY_HANDLE}}` + progress dots (active accent pill) + swipe cue (`SWIPE →`).
- **DM / Lead Funnel Pill**: `{{DM_CTA_LABEL}}` *(e.g. `Telegram @yourhandle` or `DM "GUIDE"`)*
- **Recommended Bookend Rhythm**:
  - Slide 1: **Dark Editorial Poster Cover (`#0D0D0F`)** or **Clean White Cover (`#FFFFFF`)**
  - Slides 2..N-1: **Warm Editorial Paper (`#EFEAE4`)** or **Clean White (`#FFFFFF`)**
  - Final Slide: **Dark Bookend CTA** or **Save Matrix + Engagement CTA**

---

## 3. Short-Form Videos (Content-Adaptive Modes)

| Mode | When to Use | Editing Scope |
| :--- | :--- | :--- |
| **`simple`** *(Default)* | Raw terminal demos, quick tool proof, UI walkthroughs | Unzoomed footage on `#000000`, clean cuts, bottom caption pills, brand opening hook + CTA cards. No B-roll or HUD clutter. |
| **`specialized`** | Talking-head explainers, education videos, promos | `simple` + custom 0–3s visual hook & SFX, B-roll cutaways (`collage-broll`, `education-split-video` 50/50 split-screen), selective punch-in zoom. |
| **`motion`** | Pure concept explainers, kinetic typography, faceless documentaries | Full HyperFrames motion design (`onetake-motion`, `lemo-opuscar`, `clawd-animation`, `vo-documentary-video`), synced captions, animated CTA, and `earshot-sfx`. |

---

## 4. Typography

- **Primary Display & Body Font**: `{{PRIMARY_FONT}}` *(default: `"Inter", system-ui, sans-serif`; for Myanmar Unicode, bundled `NotoSansMyanmar-VF.ttf` is included in `skills/social-infographic-designer/resources/fonts/`)*
- **Code / Terminal Font**: `"SF Mono", Menlo, ui-monospace, monospace`
- **Sizing & Diacritic Safety**:
  - **Carousel Headlines**: `72px–100px`, `font-weight: 900`, `line-height: 1.25–1.50` *(keep `>= 1.44` for non-Latin scripts with stacked diacritics)*
  - **Carousel Body**: `30px–34px`, `font-weight: 700–800`, `line-height: 1.45–1.58`
  - **Video Captions**: `36px–52px`, `font-weight: 800`, `line-height: 1.40–1.54`

---

## 5. Canvas Sizes & Platform Safe Zones

| Format | Dimensions | Aspect | Safe Zone Rules |
| :--- | :--- | :---: | :--- |
| **Cross-Platform Carousel (Default)** | `1080 × 1350` px | 4:5 | Outer padding `top: 76px–96px`, `sides: 72px`, `bottom: 56px–96px`. |
| **Full-Bleed TikTok / Reels Carousel** | `1080 × 1920` px | 9:16 | Keep critical text inside `top: 240px` to `bottom: 1580px`, `left: 72px` to `right: 940px`. |
| **Square Card / Telegram / X** | `1080 × 1080` px | 1:1 | Outer padding `72px`. |
| **Vertical Video (HyperFrames)** | `1080 × 1920` px | 9:16 | Top hook/CTA card inside `top: 280px–580px`, bottom captions `top: 1290px–1490px`, `left >= 120px`, `right <= 900px`. |

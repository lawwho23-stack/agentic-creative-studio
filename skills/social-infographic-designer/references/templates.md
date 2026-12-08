# Clean Red & White Infographic Blueprints (`ref/` Layout System)

Reusable HTML/CSS/SVG building blocks using a **simple, clean Red & White palette** (`#FFFFFF` pure white canvas, `#111111` crisp black ink & outlines, `#DC2626` bold red accents, `#FEE2E2` soft blush tints) paired with the proven 7-slide visual carousel structure from `ref/`.

---

## 1. Shared Base CSS (`1080 × 1350` 4:5 Cross-Platform Default)

*(For full-bleed `9:16` TikTok `1080×1920`, change `height: 1920px;` and `.canvas { padding: 240px 110px 320px 80px; }`.)*

```css
@font-face {
  font-family: "Noto Sans Myanmar";
  font-style: normal;
  font-weight: 400 800;
  src: url("{{PLUGIN_DIR}}/skills/social-infographic-designer/resources/fonts/noto-sans-myanmar-my.woff2") format("woff2");
  unicode-range: U+1000-109F, U+200C-200D, U+25CC, U+A92E, U+A9E0-A9FE, U+AA60-AA7F, U+116D0-116E3;
}
@font-face {
  font-family: "Noto Sans Myanmar";
  font-style: normal;
  font-weight: 400 800;
  src: url("{{PLUGIN_DIR}}/skills/social-infographic-designer/resources/fonts/noto-sans-myanmar-latin.woff2") format("woff2");
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+FEFF;
}

* { margin: 0; padding: 0; box-sizing: border-box; }

html, body {
  width: 1080px;
  height: 1350px; /* Use 1920px for 9:16 tiktok preset, 1080px for square */
  overflow: hidden;
  background: #FFFFFF;
  color: #111111;
  font-family: "Noto Sans Myanmar", "Inter", -apple-system, sans-serif;
}

/* Pure clean white canvas with generous open breathing room */
.canvas {
  position: relative;
  width: 100%;
  height: 100%;
  background: #FFFFFF;
  padding: 76px 76px 88px 76px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

/* Bold 2-Tone Clean Slide Header */
.slide-head {
  display: flex;
  flex-direction: column;
  gap: 18px;
}
.title-black {
  font-size: 68px;
  font-weight: 800;
  line-height: 1.42;
  color: #111111;
}
.title-red {
  font-size: 68px;
  font-weight: 800;
  line-height: 1.42;
  color: #DC2626;
}
.red-rule {
  width: 78%;
  height: 4px;
  background: #DC2626;
  border-radius: 999px;
}

/* Short Punchy Burmese Lines (Strictly 2-3 lines max!) */
.body-lines {
  display: flex;
  flex-direction: column;
  gap: 14px;
  font-size: 38px;
  font-weight: 600;
  line-height: 1.56;
  color: #111111;
  margin-top: 10px;
}

/* Outlined Red Callout Pill (Slide 3 pattern) */
.callout-pill {
  display: inline-flex;
  align-items: center;
  gap: 14px;
  align-self: flex-start;
  padding: 14px 28px;
  border-radius: 18px;
  background: #FFFFFF;
  border: 3px solid #DC2626;
  font-size: 34px;
  font-weight: 800;
  line-height: 1.44;
  color: #DC2626;
}

/* Thick-Outline Illustrated UI Card (Core Visual Grammar from ref/) */
.ui-card {
  background: #FFFFFF;
  border: 2.5px solid #111111;
  border-radius: 22px;
  box-shadow: 0 10px 26px rgba(17, 17, 17, 0.08);
  padding: 24px 26px;
}
.ui-card.blush-shadow {
  box-shadow: 8px 8px 0 #FEE2E2;
}

/* Minimal Footer Strip */
.slide-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 19px;
  font-weight: 600;
  color: #6B7280;
}
.swipe-tag {
  color: #DC2626;
  font-weight: 800;
  letter-spacing: 0.08em;
}
```

---

## 2. Reusable Visual Diagram Components (7 Proven Slide Patterns)

### Pattern A — Curved Red Flow Arrow SVG (Before → After / Input → Output)
```html
<svg width="88" height="54" viewBox="0 0 88 54" fill="none">
  <path d="M6 34 C 28 12, 54 12, 74 26" stroke="#DC2626" stroke-width="6.5" stroke-linecap="round"/>
  <path d="M60 12 L78 27 L58 36" stroke="#DC2626" stroke-width="6.5" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
```

### Pattern B — Playful Comic / Editorial Sparkle Ticks (Accent Marks)
```html
<svg width="44" height="44" viewBox="0 0 44 44" fill="none">
  <path d="M8 34 L18 10" stroke="#DC2626" stroke-width="4.5" stroke-linecap="round"/>
  <path d="M22 36 L36 22" stroke="#DC2626" stroke-width="4.5" stroke-linecap="round"/>
  <path d="M26 14 L38 8" stroke="#DC2626" stroke-width="4.5" stroke-linecap="round"/>
</svg>
```

### Pattern C — AI Summary Card with Red Progress Bars (Slide 4 Pattern)
- Left column: 3 slightly tilted white `.ui-card` input cards (`transform: rotate(-3deg)`, `rotate(2deg)`, `rotate(-2deg)`) showing red/gray stars + light gray skeleton lines (`#E5E7EB`).
- Center: Curved Red Flow Arrow SVG (`Pattern A`).
- Right column: Clean `.ui-card.blush-shadow` header with solid red `AI` square badge (`background: #DC2626; color: #FFFFFF;`) + `Review Summary` title + 3 rows of circular blush icon (`background: #FEE2E2;`) + Burmese label + progress bar track (`#E5E7EB` track, solid `#DC2626` fill) + bold `#DC2626` percentage (`52%`, `28%`, `20%`).

### Pattern D — 4 Fanned Tilted Idea Cards (Slide 5 Pattern)
- Flex row (`gap: 16px`, `align-items: center`) with 4 narrow `.ui-card` cards:
  - Card 1: `transform: rotate(-4deg)`
  - Card 2: `transform: rotate(2.5deg) translateY(14px)`
  - Card 3: `transform: rotate(-2deg)`
  - Card 4: `transform: rotate(3.5deg) translateY(10px)`
- Each card contains a crisp 2-line title (`#111111` + `#DC2626`), a clean black/red line-art SVG icon, and 2 light gray skeleton text bars (`#E5E7EB`).

### Pattern E — Structured SOP Clipboard Card (Slide 6 Pattern)
- Centered `.ui-card.blush-shadow` with a solid red top clipboard clip (`background: #DC2626; border: 2.5px solid #111111;`).
- 4 checklist rows, each with:
  - Solid red checked square (`width: 34px; height: 34px; background: #DC2626; border-radius: 8px;`) + crisp `#FFFFFF` checkmark
  - Circular icon badge (`border: 2px solid #111111; background: #FFFFFF;`)
  - Concise Burmese action step + subtle gray underline bar
- Bottom summary pill ribbon: `background: #FEE2E2; border-radius: 999px; padding: 14px 36px;` displaying `SOP  +  Checklist  +  Guide` (with `#DC2626` `+` signs).

### Pattern F — Keyword-Comment Lead Magnet CTA Slide (Slide 7 Pattern)
- Centered vertical composition with huge open white margin:
  1. Line 1 (`.title-black`, centered): `"ဆိုင်မှာ ချက်ချင်းသုံးလို့ရတဲ့"`
  2. Line 2 (`.title-red`, centered): `"AI Prompt ၅ ခု လိုချင်ရင်"`
  3. Subtle hand-drawn red curve underline SVG (`#DC2626`)
  4. Bold solid red downward arrow (`#DC2626`)
  5. Giant Solid Red CTA Pill (`background: #DC2626; border-radius: 22px; padding: 28px 52px; box-shadow: 0 12px 28px rgba(220, 38, 38, 0.25);`):
     - Crisp white chat bubble icon + `CMt မှာ "SHOP" လို့ မန့်ခဲ့။` (in `42px` ExtraBold `#FFFFFF`) + red sparkle ticks at top-right!
  6. Subtle secondary line: `DM {{DM_FUNNEL}} • {{PRIMARY_HANDLE}}`

### Pattern G — Course / DM Capsule Pill + Pop-Out Studio Frame CTA (Occasional Rotation)
- Ref-inspired course inquiry closing slide (`ref/2026-12-03-course-dm-pill-cta-ref.md`) — rotate in occasionally on MOF/BOF playbooks instead of Pattern F when driving direct course inquiries:
  1. Centered top 4-line stack: Giant `#E11D2E` red topic (`Agentic Coding ကို`) → black qualifier (`အခြေခံကနေ စနစ်ကျ လေ့လာချင်တယ်ဆိုရင်တော့`) → full-width solid `#E11D2E` red capsule pill (`TikTok Chat Box နဲ့ Telegram မှာ " AI " လို့ပို့ထားပြီး`) → black closing line (`သင်တန်းဆက်သွယ် စုံစမ်းနိုင်ပါတယ်။`).
  2. Bottom rounded white-bordered blush studio frame (`#FCA5A5 → #FEE2E2 → #FFF5F5`) with a sleek 3D pop-out centerpiece breaking slightly above the top frame border and fading softly at the bottom — **mostly use Variant B (`Template 5E-B`)** with the bundled offline Red & White Waving 3D Astronaut cutout (`.agents/skills/compare_graphic/resources/assets/cta-astronaut-red-white.png`), and occasionally **Variant A (`Template 5E-A`)** with the character-free dark `#111214` Agentic Terminal for advanced builder posts.
  3. Floating bottom-right frosted-glass pill (`border: 2.5px solid #E11D2E`): **`Telegram - {{DM_HANDLE}}`**. Canonical CSS & HTML live in `compare_graphic/resources/compare.css` (`.cta-pill-*`, `.cta-char-*`, `.cta-pop-*`) and `Template 5E-B` / `5E-A`.

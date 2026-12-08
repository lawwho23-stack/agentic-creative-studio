# HTML Slide Templates for `compare_graphic`

All templates link the shared stylesheet:
`<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />`

Remember:
- Use unique SVG filter IDs per slide (`rough1`/`speck1`, `rough7`/`speck7`) when using `.brush`.
- Replace tool SVG icons from [tool-icons.md](./tool-icons.md).
- Keep Burmese lines concise (max 1–2 lines inside `.why-copy`, max 2–4 words inside `.tool-tag`).
- NEVER add human/cartoon/mascot characters or avatar icons.

---

## Template 1A — Slide 1: Swipe-Hook Cover (Blurred Teaser Matrix — Default)

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <div class="hook-top">
      <div class="hook-badge">AI MODEL COMPARE • 2026</div>
      <div class="h-condensed hook-h1">ChatGPT တစ်ခုတည်းနဲ့</div>
      <div class="hook-brush-wrap">
        <div class="brush">
          <svg viewBox="0 0 1000 200" preserveAspectRatio="none">
            <defs>
              <filter id="rough1" x="-10%" y="-40%" width="120%" height="180%">
                <feTurbulence type="fractalNoise" baseFrequency="0.03 0.5" numOctaves="4" seed="4" result="n"/>
                <feDisplacementMap in="SourceGraphic" in2="n" scale="36" xChannelSelector="R" yChannelSelector="G" result="d"/>
                <feTurbulence type="fractalNoise" baseFrequency="0.75" numOctaves="2" seed="11" result="s"/>
                <feColorMatrix in="s" type="matrix" values="0 0 0 0 0  0 0 0 0 0  0 0 0 0 0  -24 0 0 0 18" result="sm"/>
                <feComposite in="d" in2="sm" operator="in"/>
              </filter>
              <filter id="speck1" x="-10%" y="-40%" width="120%" height="180%">
                <feTurbulence type="fractalNoise" baseFrequency="0.9" numOctaves="2" seed="21" result="s"/>
                <feColorMatrix in="s" type="matrix" values="0 0 0 0 0  0 0 0 0 0  0 0 0 0 0  40 0 0 0 -28.6" result="sm"/>
                <feComposite in="SourceGraphic" in2="sm" operator="in"/>
              </filter>
            </defs>
            <rect x="0" y="8" width="1000" height="184" fill="#0A0A0A" filter="url(#speck1)"/>
            <rect x="16" y="26" width="968" height="148" fill="#0A0A0A" filter="url(#rough1)"/>
          </svg>
          <span>အကုန်လုပ်နေတုန်းလား?</span>
        </div>
      </div>
      <div class="hook-sub">အလုပ်အလိုက် <b>ပိုကောင်းတဲ့ AI ၄ ခု</b> — ဘယ်ဟာသုံးပြီး ဘယ်ဟာရှောင်မလဲ</div>
    </div>

    <!-- Curiosity-Gap Teaser Preview (1 Unlocked + 3 Locked) -->
    <div class="teaser-card">
      <div class="teaser-head">
        <span class="th-task">TASK / အလုပ်</span>
        <span class="th-no">ဒါ မသုံးနဲ့ ✕</span>
        <span class="th-yes">ဒါ သုံး ✓</span>
      </div>

      <!-- Unlocked Row 1 (Instant Value Preview) -->
      <div class="teaser-row">
        <div class="tr-task">Content ရေးဖို့</div>
        <div class="tr-chip no">ChatGPT</div>
        <div class="tr-chip yes">
          <span style="width:12px;height:12px;border-radius:50%;background:#E11D2E;display:inline-block;"></span>
          Claude
        </div>
      </div>

      <!-- Locked Rows (Swipe Tension) -->
      <div class="teaser-rows-locked-wrap">
        <div class="teaser-lock-pill">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#FF4D5A" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/></svg>
          <span>Swipe ပြီး ဖွင့်ကြည့်</span>
        </div>
        <div class="teaser-row locked">
          <div class="tr-task">Code ရေးဖို့</div>
          <div class="tr-chip no">ChatGPT</div>
          <div class="tr-chip yes">Claude Code</div>
        </div>
        <div class="teaser-row locked">
          <div class="tr-task">Research ရှာဖို့</div>
          <div class="tr-chip no">ChatGPT</div>
          <div class="tr-chip yes">Perplexity</div>
        </div>
        <div class="teaser-row locked">
          <div class="tr-task">PDF / စာဖတ်ဖို့</div>
          <div class="tr-chip no">ChatGPT</div>
          <div class="tr-chip yes">NotebookLM</div>
        </div>
      </div>

      <div class="teaser-cta-bar">
        <span>ကျန်တဲ့ ၃ ခု + ဘာလို့ပိုကောင်းလဲ ဆက်ကြည့်</span>
        <span class="go">SWIPE →</span>
      </div>
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}} • {{DM_FUNNEL}}</span>
    <span class="dots"><i class="on"></i><i></i><i></i><i></i><i></i><i></i><i></i></span>
    <span class="swipe">SWIPE →</span>
  </div>
</div>
</body>
</html>
```

---

## Template 1B — Slide 1: Swipe-Hook Cover (Mystery Crosshair Face-Off)

Use this variant on alternating posts so Slide 1 never looks identical to the previous carousel:
- Top: `.hook-badge` + 2-line poster headline + `.brush` promise
- Center: A clean `.crosshair-card` with Left = familiar default tool (`ChatGPT` with `ဒါ မသုံးနဲ့ ✕`), Right = bold red mystery `?` tile (`အလုပ်အလိုက် ၄ ခု` with `ဒါ သုံး ✓`) + subtle bottom pill `✓ နောက် Slide မှာ အသေးစိတ် ယှဉ်ပြထားတယ် →`.

---

## Template 1C — Slide 1: 1v1 Model Showdown Hook (`Tool A vs Tool B`)

Use for deep 1v1 comparisons (e.g., *Claude Code vs Cursor*):
- Top: `.hook-badge` (`1v1 MODEL SHOWDOWN`) + Headline `Claude Code vs Cursor` + `.brush` (`ဘယ်ဟာ တကယ်ပိုကောင်းလဲ?`)
- Center: Two giant 3D rounded-square `.tool-tile` icons side by side with a bold `.vs-circle` (`VS`) between them + 3 crisp rounded criteria chips below (`Coding Speed` • `Big Codebase` • `Cost / Value`).

---

## Template 2 — Core Slide: Dashed Crosshair Compare + Knowledge Card (from `ref/`, Character-Free)

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <!-- Top Meta -->
    <div class="top-meta">
      <div class="idx-badge">
        <div class="idx-num">01</div>
        <div class="idx-label">COMPARE 01 / 04</div>
      </div>
      <div class="cat-chip"><i></i>WRITING &amp; CONTENT</div>
    </div>

    <!-- Ref-Style Center Task Pill -->
    <div class="task-header">
      <div class="task-pill">Content ရေးဖို့</div>
      <div class="task-sub">Facebook Post, TikTok Script, Copywriting ရေးတဲ့အခါ</div>
    </div>

    <!-- Signature 2x2 Dashed Crosshair Grid (Zero Characters) -->
    <div class="crosshair-card">
      <div class="crosshair-grid">
        <!-- Row 1: Verdicts -->
        <div class="ch-head skip">
          <span class="verdict-text">ဒါ မသုံးနဲ့</span>
          <span class="mark-x">
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.6" stroke-linecap="round">
              <line x1="5" y1="5" x2="19" y2="19"/><line x1="19" y1="5" x2="5" y2="19"/>
            </svg>
          </span>
        </div>
        <div class="ch-head pick">
          <span class="verdict-text">ဒါ သုံး</span>
          <span class="mark-check">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.8" stroke-linecap="round" stroke-linejoin="round">
              <polyline points="4 12.5 9.5 18 20 6.5"/>
            </svg>
          </span>
        </div>

        <!-- Row 2: Tool Icon Tiles -->
        <div class="ch-cell skip">
          <div class="tool-tile skip-tile">
            <!-- Insert ChatGPT SVG icon-plate from tool-icons.md -->
          </div>
          <div class="tool-name">ChatGPT</div>
          <div class="tool-tag skip">စာသား Robotic ဆန်တတ်</div>
        </div>

        <div class="ch-cell pick">
          <div class="tool-tile pick-tile">
            <span class="pick-crown-tag">BEST PICK</span>
            <!-- Insert Claude SVG icon-plate from tool-icons.md -->
          </div>
          <div class="tool-name">Claude</div>
          <div class="tool-tag pick">Natural Myanmar ပိုကောင်း</div>
        </div>
      </div>
    </div>

    <!-- Knowledge-Sharing "Why It Wins" Card -->
    <div class="why-box">
      <div class="why-kicker">● WHY IT WINS • ဘာလို့ ပိုကောင်းတာလဲ</div>
      <div class="why-copy">Claude က <b>စကားပြောပုံစံနဲ့ Tone</b> ကို ပိုမိလို့ AI ရေးထားမှန်း မသိသာဘဲ ပြန်ပြင်ရတဲ့အချိန် တစ်ဝက်သက်သာတယ်။</div>
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}}</span>
    <span class="dots"><i></i><i class="on"></i><i></i><i></i><i></i><i></i><i></i></span>
    <span class="swipe">SWIPE →</span>
  </div>
</div>
</body>
</html>
```

---

## Template 2B — Alternate Middle Slide: 3-Tier Progression Ladder (`Mode E`, Occasional Rotation)

Use **occasionally (~1 in every 3 compare decks)** to rotate visual variety alongside Template 2 (Dashed Crosshair) — best when ranking **3 tiers for one specific task** (`မကောင်းဘူး → ကောင်းတယ် → အကောင်းဆုံး` or `အခြေခံ → ကောင်းတယ် → အကောင်းဆုံး`). Strictly uses our **Simple Red & White tonal escalation** (`Muted Slate → Primary Black → Hero Red #E11D2E` bordered card; never rainbow purple/yellow/green UI labels). Official tool brand colors live strictly inside `.icon-plate`.

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <!-- Top Meta -->
    <div class="top-meta">
      <div class="idx-badge">
        <div class="idx-num">01</div>
        <div class="idx-label">TIER LADDER 01 / 04</div>
      </div>
      <div class="cat-chip"><i></i>MULTI-FILE CODING</div>
    </div>

    <!-- Centered Category Headline (Red Keyword + Black Tail) -->
    <div class="tier-header">
      <div class="tier-headline"><span class="h-red">Coding Agent</span> ရွေးဖို့အတွက်</div>
      <div class="tier-sub">Repo တစ်ခုလုံးကို ကိုင်တွယ် Refactor လုပ်တဲ့အခါ</div>
    </div>

    <!-- Recessed Gray Tray + 3 Stacked Floating White Pill Cards -->
    <div class="tier-tray">
      <!-- Row 1: Tier Low (Muted Slate) -->
      <div class="tier-card tier-low">
        <div class="tier-left">
          <div class="tier-verdict">မကောင်းဘူး</div>
          <div class="tier-desc">Manual copy-paste</div>
        </div>
        <div class="tier-arrow">
          <svg viewBox="0 0 112 40" fill="none">
            <path d="M4 13 H14 L22 20 L14 27 H4 L12 20 Z" fill="currentColor" opacity="0.35"/>
            <path d="M19 13 H29 L37 20 L29 27 H19 L27 20 Z" fill="currentColor" opacity="0.52"/>
            <path d="M34 13 H44 L52 20 L44 27 H34 L42 20 Z" fill="currentColor" opacity="0.72"/>
            <path d="M49 13 H59 L67 20 L59 27 H49 L57 20 Z" fill="currentColor" opacity="0.90"/>
            <path d="M64 13 H80 V5 L108 20 L80 35 V27 H64 L72 20 Z" fill="currentColor"/>
          </svg>
        </div>
        <div class="tier-right">
          <!-- Insert Tool 1 SVG .icon-plate from tool-icons.md -->
          <div class="tier-tool-meta">
            <div class="tier-tool-name">ChatGPT Web</div>
          </div>
        </div>
      </div>

      <!-- Row 2: Tier Mid (Crisp Primary Black) -->
      <div class="tier-card tier-mid">
        <div class="tier-left">
          <div class="tier-verdict">ကောင်းတယ်</div>
          <div class="tier-desc">Fast inline edits</div>
        </div>
        <div class="tier-arrow">
          <svg viewBox="0 0 112 40" fill="none">
            <path d="M4 13 H14 L22 20 L14 27 H4 L12 20 Z" fill="currentColor" opacity="0.35"/>
            <path d="M19 13 H29 L37 20 L29 27 H19 L27 20 Z" fill="currentColor" opacity="0.52"/>
            <path d="M34 13 H44 L52 20 L44 27 H34 L42 20 Z" fill="currentColor" opacity="0.72"/>
            <path d="M49 13 H59 L67 20 L59 27 H49 L57 20 Z" fill="currentColor" opacity="0.90"/>
            <path d="M64 13 H80 V5 L108 20 L80 35 V27 H64 L72 20 Z" fill="currentColor"/>
          </svg>
        </div>
        <div class="tier-right">
          <!-- Insert Tool 2 SVG .icon-plate from tool-icons.md -->
          <div class="tier-tool-meta">
            <div class="tier-tool-name">Cursor</div>
          </div>
        </div>
      </div>

      <!-- Row 3: Tier Best (Hero Brand Red #E11D2E) -->
      <div class="tier-card tier-best">
        <span class="tier-best-tag">BEST PICK</span>
        <div class="tier-left">
          <div class="tier-verdict">အကောင်းဆုံး</div>
          <div class="tier-desc">Full repo autonomy</div>
        </div>
        <div class="tier-arrow">
          <svg viewBox="0 0 112 40" fill="none">
            <path d="M4 13 H14 L22 20 L14 27 H4 L12 20 Z" fill="currentColor" opacity="0.35"/>
            <path d="M19 13 H29 L37 20 L29 27 H19 L27 20 Z" fill="currentColor" opacity="0.52"/>
            <path d="M34 13 H44 L52 20 L44 27 H34 L42 20 Z" fill="currentColor" opacity="0.72"/>
            <path d="M49 13 H59 L67 20 L59 27 H49 L57 20 Z" fill="currentColor" opacity="0.90"/>
            <path d="M64 13 H80 V5 L108 20 L80 35 V27 H64 L72 20 Z" fill="currentColor"/>
          </svg>
        </div>
        <div class="tier-right">
          <!-- Insert Tool 3 SVG .icon-plate from tool-icons.md -->
          <div class="tier-tool-meta">
            <div class="tier-tool-name">Claude Code</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Optional Compact 1-Line Knowledge Takeaway -->
    <div class="tier-why-strip">
      <b>ဘာလို့လဲ?</b> — File များစွာဖတ်၊ Test run ပြီး Error ကိုယ်တိုင်ပြင်နိုင်လို့ပါ။
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}}</span>
    <span class="footer-dots-pill"><i></i><i class="on"></i><i></i><i></i><i></i></span>
    <span class="footer-swipe-pill">ဘေးကိုဆွဲပါ <span class="arr">→</span></span>
  </div>
</div>
</body>
</html>
```

---

## Template 3 — Alternate Middle Slide: 1v1 Deep Spec Battle

Use inside **Mode B (1v1 Model Showdown)** to compare 2 models across 3 concrete criteria with visual red winner bars:
- `.top-meta` (`ROUND 01 / 03`)
- `.battle-header` (Left `.battle-side` + `.vs-circle` + Right `.battle-side.winner`)
- 3 `.spec-row` cards (each with `.spec-label`, `.spec-win-tag`, and `.spec-bars` comparing percentages or scores)
- `.result-pill` at bottom (`✓ Verdict: 1 concrete rule on when to pick which`).

---

## Template 4 — Penultimate Slide: Quick-Reference Summary Matrix (Save Slide)

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <div class="top-meta">
      <div class="idx-badge">
        <div class="idx-num">
          <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="#FFFFFF" stroke-width="3.6" stroke-linecap="round" stroke-linejoin="round"><polyline points="4 12.5 9.5 18 20 6.5"/></svg>
        </div>
        <div class="idx-label">CHEAT SHEET</div>
      </div>
      <div class="cat-chip"><i></i>SAVE FOR LATER</div>
    </div>

    <div class="h-condensed" style="font-size:74px; line-height:1.46;">တစ်ချက်တည်း ကြည့်ဖို့ <span class="h-red">Summary</span></div>
    <div class="body-copy" style="margin-top:6px;">အလုပ်အလိုက် မှန်တဲ့ AI ရွေးသုံးရင် ရလဒ်က ချက်ချင်းကွာသွားမယ်။</div>

    <div class="matrix-card">
      <div class="matrix-head">
        <span class="mh-task">TASK / အလုပ်</span>
        <span class="mh-no">မသုံးနဲ့ ✕</span>
        <span class="mh-yes">ဒါ သုံး ✓</span>
      </div>
      <div class="matrix-row">
        <div class="mr-task"><span class="mr-idx">01</span>Content ရေးဖို့</div>
        <div class="mr-no">ChatGPT</div>
        <div class="mr-yes">Claude</div>
      </div>
      <div class="matrix-row">
        <div class="mr-task"><span class="mr-idx">02</span>Code ရေးဖို့</div>
        <div class="mr-no">ChatGPT</div>
        <div class="mr-yes">Claude Code</div>
      </div>
      <div class="matrix-row">
        <div class="mr-task"><span class="mr-idx">03</span>Research ရှာဖို့</div>
        <div class="mr-no">ChatGPT</div>
        <div class="mr-yes">Perplexity</div>
      </div>
      <div class="matrix-row">
        <div class="mr-task"><span class="mr-idx">04</span>PDF / စာဖတ်ဖို့</div>
        <div class="mr-no">ChatGPT</div>
        <div class="mr-yes">NotebookLM</div>
      </div>
    </div>

    <div class="result-pill" style="margin-top:38px;">
      <span class="dot">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#FFFFFF" stroke-width="3.6" stroke-linecap="round" stroke-linejoin="round"><polyline points="4 12.5 9.5 18 20 6.5"/></svg>
      </span>
      <span>ဒီပုံကို Save ထားပြီး လိုတဲ့အချိန် ပြန်ကြည့်လိုက်ပါ</span>
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}}</span>
    <span class="dots"><i></i><i></i><i></i><i></i><i></i><i class="on"></i><i></i></span>
    <span class="swipe">SAVE ထားလိုက်</span>
  </div>
</div>
</body>
</html>
```

---

## Template 5A — Final Slide: Builder Rule + Save / Share / Follow Trio (Default Preferred CTA)

Clean, high-authority, zero-spam closing slide (verified in `graphics/2026-12-01-ai-tools-4-swaps/html/slide-07.html`):
- `.top-meta` (red Bookmark square + `KEY TAKEAWAY` / `● @{{PRIMARY_HANDLE}}`)
- Clean white editorial quote card with 10px top red bar:
  - Kicker: `● BUILDER RULE • မှတ်ထားရမယ့်အချက်`
  - 3-line bold condensed principle (middle phrase in `#E11D2E` red) + 1 muted subtitle line
- 3-column action trio (`SAVE` highlighted with red border/icon · `SHARE` · `FOLLOW`)
- Sleek dark bottom contact strip (`Agentic Coding Course & Setup → DM` + red pill `{{DM_FUNNEL}}`)

## Template 5B — Final Slide: 1-Letter Quick Poll (`A / B / C / D`)

Bold question (`မိတ်ဆွေရော နေ့တိုင်း ဘယ် Coding Agent အသုံးများဆုံးလဲ?`) + 2×2 crisp choice cards (`A`–`D`) + dark action box (`Comment မှာ A / B / C / D မန့်ခဲ့ဗျာ!`) + subtle Follow & {{DM_FUNNEL}} pills.

## Template 5C — Final Slide: Dark-Invert Direct Offer Card

Bold `#0A0A0A` centerpiece card on the white canvas for BOF posts: red badge `WORK WITH @{{PRIMARY_HANDLE}}` + 3-line bold white/red headline + 2 offer rows (`Agentic Coding Crash Course`, `Custom Agentic AI & Coding Workflow Setup`) + solid `#E11D2E` red CTA bar (`Telegram မှာ တိုက်ရိုက်မေးမယ်` → `{{DM_HANDLE}}`).

## Template 5D — Final Slide: Keyword Comment Freebie CTA (Use Only When Offering a Real Freebie)

Blurred freebie teaser card + red downward arrow + black grunge brush CTA (`CMt မှာ "KEYWORD" လို့ မန့်ခဲ့`) + red-outline `{{DM_FUNNEL}}` pill, strictly character-free.

## Template 5E — Final Slide: Course / DM Capsule Pill + Pop-Out Studio Frame CTA (Occasional Rotation)

Ref-inspired BOF/MOF inquiry closing slide (`ref/2026-12-03-course-dm-pill-cta-ref.md`) — rotate in occasionally when inviting learners to message `"AI"` / `"AGENT"` via TikTok Chat Box & {{DM_FUNNEL}}.
Supports **two approved variants** — **mostly use Variant B (bundled Red & White Waving 3D Astronaut)** for warm scroll-stop inquiries, and occasionally **Variant A (3D Dark Terminal)** for deep technical / Segment B builder decks.

### Template 5E-B — Preferred Default: Bundled Red & White Waving 3D Astronaut (Zero Image-Gen Needed)

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <!-- Top Centered 4-Line Course / DM Inquiry Stack -->
    <div class="cta-pill-top">
      <div class="cta-lead-red">Agentic Coding ကို</div>
      <div class="cta-lead-sub">အခြေခံကနေ စနစ်ကျ လေ့လာချင်တယ်ဆိုရင်တော့</div>
      <div class="cta-capsule-pill">TikTok Chat Box နဲ့ Telegram မှာ " AI " လို့ပို့ထားပြီး</div>
      <div class="cta-lead-foot">သင်တန်းဆက်သွယ် စုံစမ်းနိုင်ပါတယ်။</div>
    </div>

    <!-- Bottom Pop-Out Studio Frame + Bundled Red & White Astronaut Cutout -->
    <div class="cta-char-stage">
      <div class="cta-char-frame">
        <div class="cta-char-wrap">
          <img class="cta-char-img" src="{{PLUGIN_DIR}}/skills/compare_graphic/resources/assets/cta-astronaut-red-white.png" alt="" />
        </div>

        <div class="cta-char-fade"></div>

        <!-- Floating Bottom-Right Frosted Glass Contact Pill -->
        <div class="cta-tele-glass">
          <span class="tg-dot">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none">
              <path d="M21 4L2.8 11.2c-.9.35-.88 1.63.03 1.95l4.6 1.62 1.75 5.45c.28.86 1.38 1.07 1.96.37l2.62-3.14 4.78 3.5c.78.57 1.88.14 2.08-.81L22.5 5.4C22.7 4.44 21.86 3.66 21 4z" fill="#FFFFFF"/>
            </svg>
          </span>
          <span>Telegram - <b>{{DM_HANDLE}}</b></span>
        </div>
      </div>
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}}</span>
    <span class="footer-dots-pill"><i></i><i></i><i></i><i></i><i class="on"></i></span>
    <span class="swipe">DM {{DM_HANDLE}} →</span>
  </div>
</div>
</body>
</html>
```

### Template 5E-A — Builder Alternate: Character-Free 3D Dark Agentic Terminal

Use on deep engineering / Segment B carousels when terminal proof converts better than a character:

```html
<!doctype html>
<html lang="my">
<head>
<meta charset="UTF-8" />
<link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/compare_graphic/resources/compare.css" />
</head>
<body>
<div class="canvas">
  <div class="safe-wrap">
    <!-- Top Centered 4-Line Course / DM Inquiry Stack -->
    <div class="cta-pill-top">
      <div class="cta-lead-red">Agentic Coding ကို</div>
      <div class="cta-lead-sub">အခြေခံကနေ စနစ်ကျ လေ့လာချင်တယ်ဆိုရင်တော့</div>
      <div class="cta-capsule-pill">TikTok Chat Box နဲ့ Telegram မှာ " AI " လို့ပို့ထားပြီး</div>
      <div class="cta-lead-foot">သင်တန်းဆက်သွယ် စုံစမ်းနိုင်ပါတယ်။</div>
    </div>

    <!-- Bottom Pop-Out Studio Frame + Frosted Telegram Pill -->
    <div class="cta-pop-stage">
      <div class="cta-pop-frame">
        <div class="cta-pop-subject">
          <div class="cta-pop-terminal">
            <div class="cta-term-bar">
              <div class="cta-term-dots"><i class="r"></i><i></i><i></i></div>
              <div class="cta-term-title">agentic-coding-course • 2026</div>
              <div class="cta-term-badge">HANDS-ON</div>
            </div>
            <div class="cta-term-cmd">
              <span class="prompt">$</span>
              <span>claude "ship real agentic workflow"</span>
            </div>
            <div class="cta-term-pills">
              <div class="cta-term-item"><span class="chk">✓</span>Coding Agents &amp; CLI</div>
              <div class="cta-term-item"><span class="chk">✓</span>Subagents &amp; Skills</div>
              <div class="cta-term-item"><span class="chk">✓</span>Hooks &amp; Guardrails</div>
              <div class="cta-term-item"><span class="chk">✓</span>MCP &amp; Real Projects</div>
            </div>
            <div class="cta-term-status">
              <span><b>● STATUS:</b> Beginner → Production Builder</span>
              <span>LIVE + HANDS-ON</span>
            </div>
          </div>
        </div>

        <div class="cta-pop-fade"></div>

        <!-- Floating Bottom-Right Frosted Glass Contact Pill -->
        <div class="cta-tele-glass">
          <span class="tg-dot">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none">
              <path d="M21 4L2.8 11.2c-.9.35-.88 1.63.03 1.95l4.6 1.62 1.75 5.45c.28.86 1.38 1.07 1.96.37l2.62-3.14 4.78 3.5c.78.57 1.88.14 2.08-.81L22.5 5.4C22.7 4.44 21.86 3.66 21 4z" fill="#FFFFFF"/>
            </svg>
          </span>
          <span>Telegram - <b>{{DM_HANDLE}}</b></span>
        </div>
      </div>
    </div>
  </div>

  <div class="footer">
    <span>{{PRIMARY_HANDLE}}</span>
    <span class="footer-dots-pill"><i></i><i></i><i></i><i></i><i class="on"></i></span>
    <span class="swipe">DM {{DM_HANDLE}} →</span>
  </div>
</div>
</body>
</html>
```

---

## Template 6 — Compact Closing Slide: Summary Matrix + CTA Bar (For 3–5 Slide Decks)

When the user requests a compact **3, 4, or 5 slide** deck, replace the separate Summary + CTA slides with a single clean closing slide combining `.matrix-card` (2–3 rows) + a bold dark `.teaser-cta-bar` (`CMt မှာ "KEYWORD" လို့ မန့်ခဲ့` + red pill `{{DM_FUNNEL}}`) so the deck stays tight, high-save, and zero-filler.


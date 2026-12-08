# `repo-roundup-graphic` — HTML Slide Templates

> All templates link directly to `repo-roundup.css` using `{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css`.
> Default viewport: **`1080×1350` (`4:5` `facebook` preset)**. For `9:16` (`1080×1920`), add `class="ratio-9-16"` on `<body>`.

---

## Inline GitHub Octocat SVG (Reuse on Slide 1)

```html
<svg width="52" height="52" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
  <path d="M12 .5C5.65.5.5 5.65.5 12c0 5.08 3.29 9.39 7.86 10.91.58.11.79-.25.79-.56 0-.28-.01-1.02-.02-2-3.2.7-3.88-1.54-3.88-1.54-.52-1.33-1.28-1.69-1.28-1.69-1.05-.72.08-.7.08-.7 1.16.08 1.77 1.19 1.77 1.19 1.03 1.76 2.7 1.25 3.36.96.1-.75.4-1.25.73-1.54-2.55-.29-5.24-1.28-5.24-5.69 0-1.26.45-2.29 1.19-3.09-.12-.29-.52-1.46.11-3.05 0 0 .97-.31 3.18 1.18a11.07 11.07 0 0 1 5.79 0c2.21-1.49 3.18-1.18 3.18-1.18.63 1.59.23 2.76.11 3.05.74.8 1.19 1.83 1.19 3.09 0 4.42-2.7 5.39-5.27 5.68.42.36.79 1.07.79 2.15 0 1.55-.01 2.8-.01 3.18 0 .31.21.68.8.56A11.51 11.51 0 0 0 23.5 12C23.5 5.65 18.35.5 12 .5Z"/>
</svg>
```

---

## Template 1A — Slide 1 Cover: Creator Character Reaction (`slide-01a-character.html`)

Use when testing the creator's own character image / reaction portrait as the hero backdrop.

```html
<!doctype html>
<html lang="my">
<head>
  <meta charset="utf-8" />
  <link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css" />
</head>
<body>
  <main class="slide cover-slide cover-character">
    <img class="bg-photo" src="../assets/creator-reaction.png" alt="" />
    <div class="bg-scrim"></div>

    <div class="handle-pill">
      <span class="dot"></span>
      <span>{{PRIMARY_HANDLE}}</span>
    </div>

    <section class="content">
      <div class="cover-stack">
        <div class="kicker-row">
          <span class="gh-icon">
            <!-- Insert GitHub Octocat SVG here -->
          </span>
          <span class="kicker-pill">TRENDING THIS WEEK</span>
        </div>

        <h1 class="cover-title">
          6 GitHub repos<br />
          <span class="accent">blowing up</span><br />
          right now.
        </h1>

        <p class="cover-proof">
          #1 က ၁ ပတ်တည်းနဲ့ <strong>239K stars</strong> ရသွားတယ်
        </p>

        <div class="swipe-btn">
          <span>Swipe ပြီးကြည့်မယ်</span>
          <span class="arrow">→</span>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
```

*(For a Burmese-led headline, add class `mm` to `<h1 class="cover-title mm">`.)*

---

## Template 1B — Slide 1 Cover: Stoic Marble Thinker (`slide-01b-stoic.html`)

Use for the signature Dark Editorial Stoic Marble Thinker cover (or alongside 1A for A/B testing).

```html
<!doctype html>
<html lang="my">
<head>
  <meta charset="utf-8" />
  <link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css" />
</head>
<body>
  <main class="slide cover-slide cover-stoic">
    <img class="stoic-hero" src="../assets/stoic-hero.png" alt="" />
    <div class="bg-scrim"></div>
    <div class="tech-grid"></div>

    <div class="handle-pill">
      <span class="dot"></span>
      <span>{{PRIMARY_HANDLE}}</span>
    </div>

    <section class="content">
      <div class="cover-stack">
        <div class="kicker-row">
          <span class="gh-icon">
            <!-- Insert GitHub Octocat SVG here -->
          </span>
          <span class="kicker-pill">TRENDING THIS WEEK</span>
        </div>

        <h1 class="cover-title">
          6 GitHub repos<br />
          <span class="accent">blowing up</span><br />
          right now.
        </h1>

        <p class="cover-proof">
          #1 က ၁ ပတ်တည်းနဲ့ <strong>239K stars</strong> ရသွားတယ်
        </p>

        <div class="swipe-btn">
          <span>Swipe ပြီးကြည့်မယ်</span>
          <span class="arrow">→</span>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
```

---

## Template 2 — Repo Showcase Slide (`slide-02.html` .. `slide-07.html`)

Swap `.preview-single` with `.preview-dual-offset`, `.preview-dual-mobile`, or `.preview-terminal` depending on the repo's real assets.

```html
<!doctype html>
<html lang="my">
<head>
  <meta charset="utf-8" />
  <link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css" />
</head>
<body>
  <main class="slide repo-slide">
    <img class="bg-photo blurred" src="../assets/repo-01.png" alt="" />
    <div class="bg-scrim"></div>

    <div class="handle-pill">
      <span class="dot"></span>
      <span>{{PRIMARY_HANDLE}}</span>
    </div>

    <section class="content">
      <header class="repo-header">
        <div class="repo-index">01</div>
      </header>

      <div class="repo-owner">owner /</div>
      <h2 class="repo-name">repo-name</h2>
      <p class="repo-desc">
        မိတ်ဆွေရဲ့ AI Agent ကို App တစ်ခုလုံး Binary အဆင့်ထိ Reverse Engineer လုပ်ခိုင်းနိုင်တဲ့ MCP ပါ
      </p>

      <!-- PICK ONE PREVIEW STAGE LAYOUT -->
      <div class="preview-stage">
        <!-- Option A: Single Wide Preview -->
        <div class="preview-single">
          <img src="../assets/repo-01.png" alt="" />
        </div>

        <!-- Option B: Dual Offset Cards
        <div class="preview-dual-offset">
          <div class="card-top"><img src="../assets/repo-04a.png" alt="" /></div>
          <div class="card-bottom"><img src="../assets/repo-04b.png" alt="" /></div>
        </div>
        -->

        <!-- Option C: Dual Mobile Screens
        <div class="preview-dual-mobile">
          <div class="phone-card"><img src="../assets/repo-05a.png" alt="" /></div>
          <div class="phone-card"><img src="../assets/repo-05b.png" alt="" /></div>
        </div>
        -->

        <!-- Option D: CLI Terminal Fallback
        <div class="preview-terminal">
          <div class="term-bar">
            <span class="term-dot red"></span>
            <span class="term-dot"></span>
            <span class="term-dot"></span>
            <span class="term-title">zsh — repo-name</span>
          </div>
          <div class="term-body"><span class="prompt">$</span> npx repo-name init
✓ Connected to local workspace
✓ Ready in 0.4s</div>
        </div>
        -->
      </div>

      <footer class="repo-footer">
        <div class="meta-row">
          <span class="meta-pill">★ 275,523</span>
          <span class="meta-pill surge">+239,477 this week</span>
          <span class="meta-pill license">MIT</span>
        </div>

        <div class="cmd-bar">
          <span class="prompt">$</span>
          <span>npx repo-name setup</span>
        </div>
      </footer>
    </section>
  </main>
</body>
</html>
```

---

## Template 3 — Final Slide: TikTok Profile Follow CTA (`slide-08.html`)

```html
<!doctype html>
<html lang="my">
<head>
  <meta charset="utf-8" />
  <link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css" />
</head>
<body>
  <main class="slide cta-slide">
    <div class="bg-scrim"></div>
    <div class="tech-grid"></div>

    <section class="content">
      <div class="cta-top">
        <span class="kicker-pill">FOLLOW FOR MORE</span>
        <h2 class="cta-headline">
          အသုံးဝင်တဲ့ <span class="accent">GitHub Repos</span> နဲ့<br />
          Agentic AI Tools တွေ မလွတ်ရအောင်
        </h2>
      </div>

      <div class="tiktok-profile-card">
        <div class="profile-avatar">
          <!-- Replace with <img src="../assets/tiktok-avatar.png" alt="{{PRIMARY_HANDLE}}" /> when available -->
          <span class="monogram">PSA</span>
        </div>

        <div class="profile-name">{{CREATOR_NAME}}</div>
        <div class="profile-handle">{{PRIMARY_HANDLE}} • TikTok</div>
        <p class="profile-bio">
          Agentic AI • Coding Agents • Trending GitHub Repos &amp; Dev Tools Breakdowns
        </p>

        <div class="follow-btn">+ Follow on TikTok</div>

        <div class="profile-grid">
          <div class="grid-tile">
            <span class="tag">REPOS</span>
            <span class="label">Weekly Trending GitHub</span>
          </div>
          <div class="grid-tile">
            <span class="tag">AGENTS</span>
            <span class="label">Claude Code &amp; MCP</span>
          </div>
          <div class="grid-tile">
            <span class="tag">COMPARE</span>
            <span class="label">Coding Tools ✕ vs ✓</span>
          </div>
        </div>
      </div>

      <div class="cta-bottom">
        <p class="save-note">
          <span class="accent">Follow</span> နှိပ်ပြီး ဒီ Post ကို <span class="accent">Save</span> ထားလိုက်ပါ
        </p>
        <p class="comment-prompt">
          မိတ်ဆွေ စမ်းကြည့်ချင်တဲ့ Repo နံပါတ်ကို Comment မှာ မန့်ခဲ့ပါ ↓
        </p>
      </div>
    </section>
  </main>
</body>
</html>
```

---

## Template 4 — Final Slide (Facebook Variant): Like • Comment • Share CTA (`slide-08b-facebook-cta.html`)

Use when cross-posting the `4:5` album to Facebook (swap out Slide 8 TikTok Profile CTA for this Facebook-native engagement CTA).

```html
<!doctype html>
<html lang="my">
<head>
  <meta charset="utf-8" />
  <link rel="stylesheet" href="{{PLUGIN_DIR}}/skills/repo-roundup-graphic/resources/repo-roundup.css" />
  <style>
    .cta-headline {
      font-size: 52px;
      line-height: 1.44;
    }
  </style>
</head>
<body>
  <main class="slide cta-slide">
    <div class="bg-scrim"></div>
    <div class="tech-grid"></div>

    <section class="content">
      <div class="cta-top">
        <span class="kicker-pill">LIKE • COMMENT • SHARE</span>
        <h2 class="cta-headline">
          ဒီ <span class="accent">GitHub Repos</span> တွေ အသုံးဝင်ရင်<br />
          သူငယ်ချင်း Dev တွေပါ သိအောင်
        </h2>
      </div>

      <div class="fb-action-card">
        <div class="fb-action-row">
          <div class="fb-action-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M7 10v12"/><path d="M15 5.88 14 10h5.83a2 2 0 0 1 1.92 2.56l-2.33 8A2 2 0 0 1 17.5 22H4a2 2 0 0 1-2-2v-8a2 2 0 0 1 2-2h2.76a2 2 0 0 0 1.79-1.11L12 2a3.13 3.13 0 0 1 3 3.88Z"/>
            </svg>
          </div>
          <div class="fb-action-text">
            <div class="fb-action-title">Like</div>
            <div class="fb-action-sub">နောက်ထပ် Trending Repos တွေ ဆက်တင်ပေးဖို့ Like နှိပ်ထားပါ</div>
          </div>
        </div>

        <div class="fb-action-row highlight">
          <div class="fb-action-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
            </svg>
          </div>
          <div class="fb-action-text">
            <div class="fb-action-title">Comment (01 – 06)</div>
            <div class="fb-action-sub">မိတ်ဆွေ အရင်ဆုံး စမ်းကြည့်ချင်တဲ့ Repo နံပါတ်ကို မန့်ခဲ့ပါ</div>
          </div>
        </div>

        <div class="fb-action-row">
          <div class="fb-action-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="18" cy="5" r="3"/><circle cx="6" cy="12" r="3"/><circle cx="18" cy="19" r="3"/>
              <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"/><line x1="15.41" y1="6.51" x2="8.59" y2="10.49"/>
            </svg>
          </div>
          <div class="fb-action-text">
            <div class="fb-action-title">Share</div>
            <div class="fb-action-sub">ကိုယ့် Dev သူငယ်ချင်းတွေနဲ့ Team ပါ သိအောင် Share ထားလိုက်ပါ</div>
          </div>
        </div>
      </div>

      <div class="cta-bottom">
        <p class="save-note">
          <span class="accent">Like • Comment • Share</span> လုပ်ပြီး ပြန်ကြည့်ဖို့ Save ထားပါ
        </p>
        <p class="comment-prompt">
          Agentic AI &amp; Coding Agent Tools • {{CREATOR_NAME}} ({{PRIMARY_HANDLE}})
        </p>
      </div>
    </section>
  </main>
</body>
</html>
```

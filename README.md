# Agentic Creative Studio

Turn your coding agent (**Antigravity**, **Claude Code**, **Codex**, **Cursor**, or **OpenCode**) into a complete, self-contained **Creative & Marketing Studio** — built for engineers, indie founders, and technical creators who want to ship high-craft social carousels, tool comparisons, repo roundups, copy, scripts, and vertical videos without becoming full-time designers.

> **Bring your own brand, voice, language, and assets.** Zero creator lock-in — run `/studio-setup` after installing to personalize your handles, color palette, typography, audience, and tone in 2 minutes.

---

## What's Included

### 1. Senior Creative Director Operating Manual (`rules/AGENTS.md`)
- Leads with concrete **Option A (Recommended) / B / C** decisions instead of vague creative questions.
- Coaches you on one creative principle per task using engineering analogies.
- Enforces an 8-point **Creative Quality Bar** (1-second hook test, visual QA of rendered PNGs, zero AI-slop copy, single CTA).

### 2. Five Specialist Subagents (`agents/`)
| Agent | What It Owns | Output Folder |
| :--- | :--- | :--- |
| **`marketing-strategist`** | Weekly content calendars, growth plans, launch campaigns, lead funnels | `campaigns/` |
| **`copywriter`** | Scroll-stopping captions, social posts, ad hooks, DM conversion scripts | `copy/` |
| **`script-writer`** | 2-second hook options, humanized short-form scripts, HyperFrames beat sheets | `scripts/` |
| **`graphic-designer`** | HTML/CSS-rendered 4:5 & 9:16 carousels, comparison decks, repo roundups | `graphics/` |
| **`video-producer`** | Content-adaptive 9:16 video editing (`simple` / `specialized` / `motion`) via HyperFrames | `videos/` |

### 3. Fifteen Production Skills (`skills/`)
- **Onboarding**
  - `studio-setup` — Interactive 5-question wizard that generates your `.agents/brand.md`, `.agents/product-marketing.md`, voice/language rules, and workspace folders.
- **Infographics & Carousels (Offline Chrome PNG Rendering)**
  - `social-infographic-designer` — Editorial Red & White + Warm Editorial Paper CSS systems, bundled Unicode fonts, and `render-infographic.sh` (`1080×1350`, `1080×1920`, `1080×1080`).
  - `compare_graphic` — Character-free `✕ vs ✓` crosshair comparisons, 3-Tier Progression Ladders, and rotating CTA slides.
  - `repo-roundup-graphic` — Trending GitHub repository showcase carousels with A/B Slide 1 covers, verified stars/licenses, and copyable install commands.
  - `creative-graphic-studio` — Visual mode router & layout variety orchestrator.
- **Strategy, Copy & Scripts**
  - `creative-workflow-coach` — Beginner-friendly marketing & weekly rhythm coach for builders.
  - `brand-tech-copywriter` — Multi-language / bilingual social & conversion copywriting with anti-AI-slop rules.
  - `short-form-script` — Strict 2-second hooks + spoken humanizer pass (`humanizer-spoken-pass.md`) + HyperFrames cue sheets.
- **Short-Form Video & Motion Pipelines**
  - `education-split-video` — 50/50 split-screen talking-head education video pipeline + starter HyperFrames template.
  - `vo-documentary-video` — Faceless voiceover documentary pipeline with highlight-proof screenshots & active-word captions.
  - `collage-broll` — Editorial halftone paper-collage B-roll generation (3-gate approval workflow).
  - `onetake-motion` — Continuous one-take camera motion explainers (zero slideshow cuts).
  - `lemo-opuscar` — Code-driven Swiss motion graphics & halftone dossier short films.
  - `clawd-animation` — Hand-painted 2D character animation kit (`p5.js` + `p5.brush`).
  - `earshot-sfx` — Local CPU-only leveled sound effects (whooshes, paper slides, pops, UI ticks).

---

## Quick Start

### Option A — Install as an Antigravity Plugin (Recommended)
```bash
agy plugin install https://github.com/lawwho23-stack/agentic-creative-studio
```
Then open your content workspace in Antigravity and run:
```text
/studio-setup
```

### Option B — Clone & Use with Any Coding Agent (Claude Code, Codex, Cursor, OpenCode)
```bash
git clone https://github.com/lawwho23-stack/agentic-creative-studio.git
cd agentic-creative-studio

# Initialize a new creator workspace (or pass an existing folder path)
bash scripts/init-workspace.sh ../my-creative-studio
```
Copy `skills/`, `agents/`, and `rules/` into your workspace's `.agents/` directory (or install as a plugin in `.agents/plugins/agentic-creative-studio/`), open your coding agent in `../my-creative-studio`, and ask:
> *"Run studio-setup to configure my brand, voice, colors, and audience."*

---

## Optional: Install Upstream Third-Party Skills (1 Command)

To keep this repository lightweight and cleanly licensed, the 28 upstream skills from `coreyhaines31/marketingskills`, `heygen-com/hyperframes`, `JimLiu/baoyu-skills`, and `anthropics/skills` are referenced in `skills-lock.json` rather than vendored. Install them all at once whenever you need full HyperFrames video rendering, Baoyu diagrams, or extended marketing frameworks:

```bash
bash scripts/install-upstream-skills.sh
```

---

## Customizing Your Brand & Assets

Running `/studio-setup` creates and personalizes these workspace files (leaving the plugin source untouched so you can pull updates cleanly):

| File | What You Configure |
| :--- | :--- |
| `.agents/brand.md` | Color palette (keep default Editorial Red & White `#E11D2E` or pick your own single accent hex), fonts, safe zones |
| `.agents/product-marketing.md` | Creator/brand name, social handles, niche, target audience segments, content pillars, offers, and DM funnel |
| `.agents/rules/content-style.md` | Primary language(s), bilingual code-switching rules, spoken voice, pronoun rules, anti-AI-slop filters |
| `.agents/rules/short-form-standards.md` | 2-second hook rules, 3 video modes (`simple` / `specialized` / `motion`), caption safe zones |
| `.agents/assets/` | Your own logo, headshot/avatar, custom fonts, or voice samples |
| `.env` | Optional API keys (copy from `.env.example`: `GEMINI_API_KEY`, `ELEVENLABS_API_KEY`, etc.) |

---

## Repository Structure

```text
agentic-creative-studio/
├── plugin.json                     # Antigravity plugin manifest
├── .claude-plugin/plugin.json      # Claude Code plugin manifest
├── rules/                          # Operating manual & customizable style/production rules
├── agents/                         # 5 specialist subagents
├── skills/                         # 15 core skills (including /studio-setup)
├── templates/                      # Starter brand, marketing, and workspace config templates
├── scripts/
│   ├── init-workspace.sh           # Scaffold a fresh creator workspace
│   └── install-upstream-skills.sh  # Optional 1-command upstream skill installer
├── skills-lock.json                # Pinned upstream skill references
├── .env.example                    # API key template
└── LICENSE                         # MIT
```

## License

MIT — fork it, customize it for your brand, and ship consistently.

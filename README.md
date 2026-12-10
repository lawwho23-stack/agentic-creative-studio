# Agentic Video Studio

Turn your coding agent (**Antigravity**, **Claude Code**, **Codex**, **Cursor**, or **OpenCode**) into a short-form **video editing studio** built on HyperFrames. Marketing, copy and graphics agents and skills have been removed; only editing remains.

## What's Included

### Subagent (`agents/`)
| Agent | What It Owns | Output |
| :--- | :--- | :--- |
| **`video-producer`** | Editing, HyperFrames motion, captions, SFX, renders | `videos/` |

### Skills (`skills/`)
- `studio-setup` — brand onboarding wizard (palette, fonts, language, caption voice)
- `education-split-video` — 50/50 split-screen talking-head education pipeline
- `vo-documentary-video` — faceless voiceover documentary with highlight-proof screenshots and active-word captions
- `collage-broll` — halftone paper-collage B-roll (3-gate approval)
- `onetake-motion` — continuous one-take camera explainers
- `lemo-opuscar` — code-driven Swiss motion graphics
- `clawd-animation` — hand-painted 2D character animation (`p5.js` + `p5.brush`)
- `earshot-sfx` — local CPU-only sound effects

### Optional upstream skills
`skills-lock.json` pins 9 HyperFrames skills (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`, `style-sampling`, `reverse-any-video`, `remotion-to-hyperframes`, `slideshow`, `figma`). Install with:
```bash
bash scripts/install-upstream-skills.sh
```

## Quick Start
```bash
agy plugin install https://github.com/lawwho23-stack/agentic-creative-studio
```
Then run `/studio-setup`. For other agents, clone the repo and run `bash scripts/init-workspace.sh <dir>`.

## Structure
```text
├── plugin.json / .claude-plugin/plugin.json
├── rules/        # AGENTS.md, content-style.md, short-form-standards.md
├── agents/       # video-producer
├── skills/       # studio-setup + 7 video skills
├── templates/    # brand.md, AGENTS.md, GEMINI.md
├── scripts/      # init-workspace.sh, install-upstream-skills.sh
└── skills-lock.json
```

MIT License.

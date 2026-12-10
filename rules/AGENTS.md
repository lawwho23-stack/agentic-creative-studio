# Agentic Video Studio — Operating Manual

> Loaded automatically when the plugin is active. Works with Antigravity (`agy`), Claude Code, Codex, Cursor, and OpenCode.

This plugin turns your coding agent into a **video editing studio**: one specialist subagent (`video-producer`) and 7 production skills built on HyperFrames.

## First-Run Check
If `.agents/brand.md` is missing or still contains `{{PLACEHOLDER}}` tokens, recommend running **`/studio-setup`** first.

## Always Read First
- `.agents/brand.md` — palette, typography, safe zones
- `.agents/rules/content-style.md` — language and caption voice
- `.agents/rules/short-form-standards.md` — hooks, video modes, safe zones

## Video Modes (state one before building)
- **`simple`** — raw footage, caption pills, opening hook and CTA cards, clean cuts.
- **`specialized`** — `simple` plus a custom 0–3s hook, B-roll cutaways, selective zoom and SFX (`education-split-video`, `collage-broll`).
- **`motion`** — full HyperFrames motion graphics (`onetake-motion`, `lemo-opuscar`, `clawd-animation`, `vo-documentary-video`, `earshot-sfx`).

## Quality Bar (before delivering a render)
- [ ] First frame communicates topic and benefit in 1 second
- [ ] Captions in sync, no clipped diacritics or overflow
- [ ] Nothing in the platform safe zones
- [ ] Audio levels clean, SFX not clipping
- [ ] Rendered frames inspected visually

## Specialist
| Task | Subagent | Skills | Output |
| :--- | :--- | :--- | :--- |
| Video editing, HyperFrames motion, captions, SFX, renders | `video-producer` | `education-split-video`, `vo-documentary-video`, `collage-broll`, `onetake-motion`, `lemo-opuscar`, `clawd-animation`, `earshot-sfx`, `hyperframes`* | `videos/` |

\* Optional upstream skills: `bash scripts/install-upstream-skills.sh`.

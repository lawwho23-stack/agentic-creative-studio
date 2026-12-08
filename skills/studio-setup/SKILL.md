---
name: studio-setup
description: >-
  Interactive onboarding wizard for Agentic Creative Studio. Run on first use
  (or whenever rebranding) to configure your creator identity, handles, niche,
  audience, voice/language rules, brand color palette, fonts, custom assets,
  and workspace directories so every agent and skill speaks in your brand voice.
---

# Studio Setup — Interactive Brand & Workspace Onboarding

Use this skill whenever a user installs `agentic-creative-studio` for the first time, says "set up my brand / creative studio", or wants to update their brand identity, voice, language, or visual assets.

## Goal
Turn the generic plugin templates into a fully personalized Creative Studio workspace (`.agents/brand.md`, `.agents/product-marketing.md`, `.agents/rules/content-style.md`, `.agents/rules/short-form-standards.md`, `.agents/drive-queue.md`, `AGENTS.md`, `GEMINI.md`) with zero `{{PLACEHOLDER}}` tokens remaining.

---

## Step 1 — Gather Brand & Creator Inputs (Keep it Fast: 5 Questions)

Ask the user for the following (offer sensible defaults so they can skip anything and tweak later):

1. **Creator / Brand Identity**
   - Creator or brand name (e.g., `Alex Rivera` or `Acme Dev`)
   - Primary social handle (e.g., `@alexbuilds`)
   - Primary platforms (e.g., TikTok, Instagram, Facebook, LinkedIn, X)
   - Conversion / DM funnel (e.g., `Telegram DM @alex`, `Link in bio`, `Comment "GUIDE" -> DM`)
2. **Niche, Audience & Offer**
   - Core niche / topics (1 sentence)
   - Who are you talking to? (Beginners, mid-senior devs, founders, etc.)
   - What are you promoting? (Course, SaaS, consulting, newsletter, or pure audience growth)
3. **Language & Brand Voice**
   - Primary language(s) (e.g., `English`, `Bilingual Myanmar Unicode + English`, `Spanish + English`)
   - Tone & vibe (default: *hands-on builder talking peer-to-peer — calm, direct, practical, zero hype*)
   - Audience address / pronoun rule (e.g., `"you"`, or a specific respectful pronoun in your language)
   - Optional: paste 1–2 paragraphs or a past post/transcript of your real writing so `script-writer` and `copywriter` can mirror your exact cadence.
4. **Visual Brand Identity & Assets**
   - Palette choice:
     - **Option A (Recommended Default)**: *Simple Editorial Red & White* (`#FFFFFF` / `#EFEAE4` paper, `#0A0A0A` ink, `#E11D2E` red accent)
     - **Option B (Custom Single Accent)**: Pick 1 primary accent hex (e.g., `#2563EB` cobalt, `#16A34A` forest green, `#EA580C` burnt orange) + light/dark preference
   - Primary font (default: `Inter` for Latin, `Noto Sans Myanmar` bundled for Myanmar Unicode, or any local/Google font)
   - Optional brand assets: Ask if they have a logo, avatar/headshot, or custom fonts to copy into `.agents/assets/`.
5. **Optional Extras**
   - Do you want to configure a cloud publish queue (e.g., Google Drive folder ID)? *(optional)*
   - Do you want to install the optional upstream skills (HyperFrames, MarketingSkills, Baoyu Diagrams, Anthropic Design) via `scripts/install-upstream-skills.sh`?

---

## Step 2 — Scaffold Workspace & Render Personalized Configs

1. Create the standard workspace directories if they don't exist:
   ```bash
   mkdir -p campaigns copy/lead-magnets scripts graphics videos ref .agents/rules .agents/assets
   ```
2. Copy the templates from this plugin's `templates/` and `rules/` directories into the workspace:
   - `templates/brand.md` → `.agents/brand.md`
   - `templates/product-marketing.md` → `.agents/product-marketing.md`
   - `templates/drive-queue.md` → `.agents/drive-queue.md`
   - `rules/content-style.md` → `.agents/rules/content-style.md`
   - `rules/short-form-standards.md` → `.agents/rules/short-form-standards.md`
   - `rules/copy-housekeeping.md` → `.agents/rules/copy-housekeeping.md`
   - `templates/AGENTS.md` → `AGENTS.md`
   - `templates/GEMINI.md` → `GEMINI.md`
   - `.env.example` → `.env.example` (if not already present)
3. Replace every `{{PLACEHOLDER}}` token across the newly created workspace files with the user's real answers.
4. If the user provided a **custom brand accent hex** (instead of `#E11D2E`), write a small `.agents/brand-overrides.css` file overriding `--red`, `--accent`, `--accent-dark`, and `--accent-tint` so every carousel and graphic automatically uses their brand color without modifying plugin source files.
5. If the user provided logo/avatar/voice-sample files, copy them to `.agents/assets/` and reference their paths inside `.agents/brand.md` and `.agents/rules/content-style.md`.

---

## Step 3 — Verify & Hand Off

1. Confirm zero `{{...}}` placeholders remain in `.agents/brand.md`, `.agents/product-marketing.md`, and `.agents/rules/content-style.md`.
2. Summarize the configured studio in 5 short bullet points (Creator, Niche, Language/Voice, Visual Palette, Funnel).
3. Suggest the **first concrete post** to test the setup right away (e.g., *"Want to test your new studio by creating a 5-slide comparison carousel or a 30-second vertical script on your top topic?"*).

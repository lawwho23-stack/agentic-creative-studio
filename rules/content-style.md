# Content Style & Voice Rules

> Customize this file during `/studio-setup` (or edit directly) to lock your language, tone, pronoun rules, and terminology across all agents.

## 1. Language & Script
- **Primary Language**: `{{PRIMARY_LANGUAGE}}` *(e.g. English, Bilingual Myanmar Unicode + English, Bilingual Spanish + English)*
- **Technical Terminology**: Keep domain/tech terms in their natural original form (do not awkwardly translate standard engineering or industry terms).
- **Unicode Hygiene**: If using non-Latin scripts (e.g. Myanmar Unicode, Thai, Japanese, Arabic), always use standard Unicode (never legacy encodings) and enforce `line-height >= 1.44` in HTML/CSS renders so stacked diacritics never clip.

## 2. Brand Voice & Persona
- **Voice**: `{{BRAND_VOICE}}` *(default: hands-on builder talking peer-to-peer — calm, direct, practical, zero hype)*
- **Audience Address / Pronoun Rule**: `{{AUDIENCE_PRONOUN_RULE}}` *(e.g. address viewers as "you" / respectful peer pronoun; never condescend or lecture)*

## 3. Anti-AI-Slop Rules (Mandatory on Every Draft)
- **Kill cliché openers**: Never open with *"In today's fast-paced world..."*, *"Let's dive in"*, or *"Today I'm going to show you..."*.
- **Kill staged contrasts**: Cut *"It's not X, it's Y"* reveals unless directly disproving a real viewer habit.
- **Ban hype buzzwords**: Avoid `game-changer`, `crucial`, `pivotal`, `robust`, `seamless`, `unlock`, `delve`, `revolutionize`.
- **No em-dash clutter in spoken scripts**: Replace `—` / `–` with natural pause punctuation (`.`, `,`, or `...`) when writing spoken scripts.
- **Read-aloud test**: Every line must sound natural when spoken out loud by the creator.

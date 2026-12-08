# Verified Offline SVG App-Icon Library for `compare_graphic`

Use these clean, zero-dependency inline SVGs inside `.icon-plate` (`158×158` on full crosshair slides, or `34×34` on Slide 1 teaser / Slide 6 matrix chips).
**Hard Rule**: Never draw human characters, mascots, cartoon faces, or avatar silhouettes. Stick strictly to authentic app/model icons, terminal symbols, and geometric tool marks.

---

## 1. ChatGPT (OpenAI Knot — White Tile)
```html
<div class="icon-plate" style="background:#FFFFFF; border:1.5px solid #E4E4E7;">
  <svg width="108" height="108" viewBox="0 0 24 24" fill="none">
    <path d="M22.282 9.821a5.985 5.985 0 0 0-.516-4.91 6.046 6.046 0 0 0-6.51-2.9A6.065 6.065 0 0 0 4.981 4.18a5.985 5.985 0 0 0-3.998 2.9 6.046 6.046 0 0 0 .743 7.097 5.98 5.98 0 0 0 .51 4.911 6.051 6.051 0 0 0 6.515 2.9A5.985 5.985 0 0 0 13.26 24a6.056 6.056 0 0 0 5.772-4.206 5.99 5.99 0 0 0 3.997-2.9 6.056 6.056 0 0 0-.747-7.073zM13.26 22.43a4.476 4.476 0 0 1-2.876-1.04l.141-.081 4.779-2.758a.795.795 0 0 0 .392-.681v-6.737l2.02 1.168a.071.071 0 0 1 .038.052v5.583a4.504 4.504 0 0 1-4.494 4.494zM3.6 18.304a4.47 4.47 0 0 1-.535-3.014l.142.085 4.783 2.759a.771.771 0 0 0 .78 0l5.843-3.369v2.332a.08.08 0 0 1-.033.062L9.74 19.95a4.5 4.5 0 0 1-6.14-1.646zM2.34 7.896a4.485 4.485 0 0 1 2.366-1.973V11.6a.766.766 0 0 0 .388.676l5.815 3.355-2.02 1.168a.076.076 0 0 1-.071 0l-4.83-2.786A4.504 4.504 0 0 1 2.34 7.872zm16.597 3.855l-5.833-3.387L15.119 7.2a.076.076 0 0 1 .071 0l4.83 2.791a4.494 4.494 0 0 1-.676 8.105v-5.678a.79.79 0 0 0-.407-.667zm2.01-3.023l-.141-.085-4.774-2.782a.776.776 0 0 0-.785 0L9.409 9.23V6.897a.066.066 0 0 1 .028-.061l4.83-2.787a4.5 4.5 0 0 1 6.68 4.66zm-12.64 4.135l-2.02-1.164a.08.08 0 0 1-.038-.057V6.075a4.5 4.5 0 0 1 7.375-3.453l-.142.08L8.704 5.46a.795.795 0 0 0-.393.681zm1.097-2.365l2.602-1.5 2.607 1.5v2.999l-2.597 1.5-2.607-1.5z" fill="#0A0A0A"/>
  </svg>
</div>
```

## 2. Claude (Anthropic Starburst — Terracotta `#D97757` Tile)
```html
<div class="icon-plate" style="background:#D97757;">
  <svg width="110" height="110" viewBox="0 0 100 100" fill="none">
    <g transform="translate(50,50)" stroke="#FFFFFF" stroke-width="7.2" stroke-linecap="round">
      <line x1="0" y1="-34" x2="0" y2="34"/>
      <line x1="-34" y1="0" x2="34" y2="0"/>
      <line x1="-25" y1="-25" x2="25" y2="25"/>
      <line x1="25" y1="-25" x2="-25" y2="25"/>
      <line x1="-13" y1="-32" x2="13" y2="32" stroke-width="5.2"/>
      <line x1="32" y1="-13" x2="-32" y2="13" stroke-width="5.2"/>
    </g>
    <circle cx="50" cy="50" r="10" fill="#FFFFFF"/>
  </svg>
</div>
```

## 3. Claude Code (Dark Terminal Tile `#111214` + Starburst & Prompt)
```html
<div class="icon-plate" style="background:#111214; flex-direction:column; gap:6px;">
  <svg width="96" height="96" viewBox="0 0 100 100" fill="none">
    <g transform="translate(50,46)" stroke="#D97757" stroke-width="7" stroke-linecap="round">
      <line x1="0" y1="-26" x2="0" y2="26"/>
      <line x1="-26" y1="0" x2="26" y2="0"/>
      <line x1="-19" y1="-19" x2="19" y2="19"/>
      <line x1="19" y1="-19" x2="-19" y2="19"/>
    </g>
    <rect x="24" y="80" width="52" height="8" rx="4" fill="#FFFFFF"/>
  </svg>
</div>
```

## 4. Gemini (4-Point Sparkle — Deep Ink `#0F172A` or Crisp White Tile)
```html
<div class="icon-plate" style="background:#0F172A;">
  <svg width="106" height="106" viewBox="0 0 100 100" fill="none">
    <defs>
      <linearGradient id="gemG" x1="0" y1="0" x2="100" y2="100" gradientUnits="userSpaceOnUse">
        <stop offset="0%" stop-color="#4285F4"/>
        <stop offset="50%" stop-color="#9B72CB"/>
        <stop offset="100%" stop-color="#D96570"/>
      </linearGradient>
    </defs>
    <path d="M50 8 C52 34 66 48 92 50 C66 52 52 66 50 92 C48 66 34 52 8 50 C34 48 48 34 50 8 Z" fill="url(#gemG)"/>
  </svg>
</div>
```

## 5. Cursor (3D Isometric Cube — Pure Black `#0A0A0A` Tile)
```html
<div class="icon-plate" style="background:#0A0A0A;">
  <svg width="104" height="104" viewBox="0 0 100 100" fill="none">
    <polygon points="50,10 86,30 50,50 14,30" fill="#FFFFFF"/>
    <polygon points="50,50 86,30 86,70 50,90" fill="#A1A1AA"/>
    <polygon points="50,50 14,30 14,70 50,90" fill="#52525B"/>
    <polygon points="50,24 72,36 50,72 28,36" fill="#0A0A0A" opacity="0.22"/>
  </svg>
</div>
```

## 6. Perplexity (Deep Slate `#14262B` + Geometric Prism)
```html
<div class="icon-plate" style="background:#14262B;">
  <svg width="102" height="102" viewBox="0 0 100 100" fill="none" stroke="#22B8CF" stroke-width="5.5" stroke-linejoin="round" stroke-linecap="round">
    <line x1="50" y1="12" x2="50" y2="88"/>
    <polygon points="50,18 76,34 76,66 50,82 24,66 24,34"/>
    <polyline points="24,34 50,50 76,34"/>
    <polyline points="24,66 50,50 76,66"/>
    <line x1="16" y1="50" x2="84" y2="50"/>
  </svg>
</div>
```

## 7. NotebookLM (Clean White Tile + Concentric Audio/Doc Arcs)
```html
<div class="icon-plate" style="background:#FFFFFF; border:1.5px solid #E4E4E7;">
  <svg width="122" height="122" viewBox="0 0 100 100" fill="none" stroke="#0A0A0A" stroke-width="7.2" stroke-linecap="round">
    <path d="M12 72 A38 38 0 0 1 88 72"/>
    <path d="M24 72 A26 26 0 0 1 76 72"/>
    <path d="M36 72 A14 14 0 0 1 64 72"/>
    <line x1="8" y1="72" x2="92" y2="72"/>
  </svg>
</div>
```

## 8. Antigravity (Dark Tile `#0A0A0A` + Crisp Minimalist `A` Orbit Mark)
```html
<div class="icon-plate" style="background:#0A0A0A;">
  <svg width="106" height="106" viewBox="0 0 100 100" fill="none">
    <path d="M24 80 L50 18 L76 80" stroke="#FFFFFF" stroke-width="11" stroke-linecap="round" stroke-linejoin="round"/>
    <path d="M33 58 Q50 48 67 58" stroke="#E11D2E" stroke-width="8" stroke-linecap="round"/>
  </svg>
</div>
```

## 9. n8n (Automation Nodes — Dark `#111214` + Coral/Red Connected Nodes)
```html
<div class="icon-plate" style="background:#111214;">
  <svg width="112" height="112" viewBox="0 0 120 100" fill="none" stroke="#EA4B71" stroke-width="7" stroke-linecap="round">
    <path d="M26 50 H52 C60 50 62 32 72 32 H90"/>
    <path d="M52 50 C60 50 62 68 72 68 H90"/>
    <circle cx="20" cy="50" r="10" fill="#111214"/>
    <circle cx="52" cy="50" r="10" fill="#111214"/>
    <circle cx="96" cy="32" r="10" fill="#111214"/>
    <circle cx="96" cy="68" r="10" fill="#111214"/>
  </svg>
</div>
```

## 10. Midjourney (Minimalist Sailboat — Crisp White Tile)
```html
<div class="icon-plate" style="background:#FFFFFF; border:1.5px solid #E4E4E7;">
  <svg width="112" height="112" viewBox="0 0 100 100" fill="none" stroke="#0A0A0A" stroke-width="4.5" stroke-linecap="round" stroke-linejoin="round">
    <path d="M26 66 C34 46 42 28 45 18 C54 32 62 46 66 64"/>
    <path d="M47 26 C62 34 72 48 76 64"/>
    <path d="M26 66 C38 62 56 62 76 64"/>
    <path d="M16 74 C30 70 68 70 84 74 C76 80 62 82 50 82 C36 82 24 80 16 74 Z"/>
    <path d="M14 86 Q32 80 50 86 T86 86"/>
  </svg>
</div>
```

## 11. GitHub Copilot / Code Autocomplete (Strict Geometric `</>` Mark — Zero Face/Character)
```html
<div class="icon-plate" style="background:#111214;">
  <svg width="104" height="104" viewBox="0 0 100 100" fill="none" stroke="#FFFFFF" stroke-width="6.5" stroke-linecap="round" stroke-linejoin="round">
    <polyline points="34 32 16 50 34 68"/>
    <polyline points="66 32 84 50 66 68"/>
    <line x1="56" y1="24" x2="44" y2="76" stroke="#A1A1AA"/>
  </svg>
</div>
```

## 12. OpenAI Codex CLI (Dark Terminal Tile `#111214` + `>_` Prompt)
```html
<div class="icon-plate" style="background:#111214; flex-direction:column; gap:6px;">
  <svg width="96" height="96" viewBox="0 0 100 100" fill="none">
    <polyline points="22 30 46 50 22 70" stroke="#FFFFFF" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
    <line x1="52" y1="70" x2="78" y2="70" stroke="#10A37F" stroke-width="9" stroke-linecap="round"/>
  </svg>
</div>
```

## 13. Windsurf (Deep Slate `#0B1519` + Crisp Geometric Wave Mark)
```html
<div class="icon-plate" style="background:#0B1519;">
  <svg width="104" height="104" viewBox="0 0 100 100" fill="none" stroke="#09B6A2" stroke-width="8" stroke-linecap="round" stroke-linejoin="round">
    <path d="M16 36 C30 22, 46 22, 58 36 C68 48, 78 48, 86 38"/>
    <path d="M14 58 C28 44, 44 44, 56 58 C66 70, 78 70, 86 60" stroke="#FFFFFF"/>
    <path d="M26 78 C40 68, 56 68, 74 78" stroke="#09B6A2" opacity="0.8"/>
  </svg>
</div>
```

## 14. Subagents (Orchestrator → Parallel Worker Nodes — Character-Free)
```html
<div class="icon-plate" style="background:#111214;">
  <svg width="108" height="108" viewBox="0 0 100 100" fill="none">
    <path d="M50 28 V44 M50 44 L24 68 M50 44 V68 M50 44 L76 68" stroke="#71717A" stroke-width="5.5" stroke-linecap="round"/>
    <circle cx="50" cy="22" r="11" fill="#E11D2E"/>
    <circle cx="24" cy="74" r="9.5" fill="#FFFFFF"/>
    <circle cx="50" cy="74" r="9.5" fill="#FFFFFF"/>
    <circle cx="76" cy="74" r="9.5" fill="#FFFFFF"/>
  </svg>
</div>
```

## 15. Skills (Modular Playbook Stack / Plug-In Capability Tile)
```html
<div class="icon-plate" style="background:#FFFFFF; border:1.5px solid #E4E4E7;">
  <svg width="104" height="104" viewBox="0 0 100 100" fill="none" stroke-linejoin="round" stroke-linecap="round">
    <polygon points="50,16 84,33 50,50 16,33" fill="#E11D2E"/>
    <polyline points="16,52 50,69 84,52" stroke="#0A0A0A" stroke-width="7"/>
    <polyline points="16,70 50,87 84,70" stroke="#71717A" stroke-width="6.5"/>
  </svg>
</div>
```

## 16. Hooks (Deterministic Lifecycle Event Trigger Gate)
```html
<div class="icon-plate" style="background:#111214;">
  <svg width="104" height="104" viewBox="0 0 100 100" fill="none" stroke-linecap="round" stroke-linejoin="round">
    <circle cx="50" cy="24" r="9" stroke="#E11D2E" stroke-width="6.5"/>
    <path d="M50 33 V64 C50 76 34 78 30 68 C27 61 31 54 37 52" stroke="#FFFFFF" stroke-width="7.5"/>
    <polyline points="62 46 74 56 62 66" stroke="#E11D2E" stroke-width="6.5"/>
  </svg>
</div>
```

## 17. MCP — Model Context Protocol (Bidirectional Tool Socket)
```html
<div class="icon-plate" style="background:#0A0A0A;">
  <svg width="106" height="106" viewBox="0 0 100 100" fill="none" stroke-linecap="round" stroke-linejoin="round">
    <rect x="14" y="34" width="24" height="32" rx="6" stroke="#FFFFFF" stroke-width="6"/>
    <rect x="62" y="34" width="24" height="32" rx="6" stroke="#E11D2E" stroke-width="6"/>
    <line x1="38" y1="44" x2="62" y2="44" stroke="#FFFFFF" stroke-width="6"/>
    <line x1="38" y1="56" x2="62" y2="56" stroke="#E11D2E" stroke-width="6"/>
    <circle cx="50" cy="50" r="6" fill="#0A0A0A" stroke="#FFFFFF" stroke-width="4.5"/>
  </svg>
</div>
```

## 18. Rules / `CLAUDE.md` / `GEMINI.md` (Spec Guardrail Document)
```html
<div class="icon-plate" style="background:#FFFFFF; border:1.5px solid #E4E4E7;">
  <svg width="102" height="102" viewBox="0 0 100 100" fill="none" stroke-linecap="round" stroke-linejoin="round">
    <rect x="20" y="14" width="60" height="72" rx="10" stroke="#0A0A0A" stroke-width="6"/>
    <line x1="33" y1="34" x2="67" y2="34" stroke="#0A0A0A" stroke-width="6"/>
    <line x1="33" y1="50" x2="58" y2="50" stroke="#71717A" stroke-width="6"/>
    <polyline points="34 67 42 74 58 58" stroke="#E11D2E" stroke-width="6.5"/>
  </svg>
</div>
```

## 19. Generic / New Model Monogram Tile (Fallback for Any Emerging Tool)
Use when comparing a brand-new coding agent or model (e.g., OpenCode, Aider, Devin, Cline, DeepSeek, Qwen, Grok, Kimi, v0, Bolt, Lovable, Manus):
```html
<!-- Dark crisp monogram tile -->
<div class="icon-plate" style="background:#111214; flex-direction:column;">
  <span style="font:900 62px/1 'Inter',sans-serif; color:#FFFFFF; letter-spacing:-0.04em;">v0</span>
  <span style="margin-top:8px; font:700 15px/1 'SF Mono',Menlo,monospace; color:#A1A1AA; letter-spacing:0.12em;">VERCEL</span>
</div>
```

## 20. Standard `✕` and `✓` Icons for Crosshair Headers
```html
<!-- Skip X -->
<span class="mark-x">
  <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.6" stroke-linecap="round">
    <line x1="5" y1="5" x2="19" y2="19"/><line x1="19" y1="5" x2="5" y2="19"/>
  </svg>
</span>

<!-- Pick Check -->
<span class="mark-check">
  <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.8" stroke-linecap="round" stroke-linejoin="round">
    <polyline points="4 12.5 9.5 18 20 6.5"/>
  </svg>
</span>
```

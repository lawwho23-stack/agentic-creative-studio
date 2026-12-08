#!/usr/bin/env bash
set -euo pipefail

# Initialize a new Creative Studio workspace from the plugin templates.
# Usage:
#   bash scripts/init-workspace.sh [target_dir]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_DIR="${1:-.}"

mkdir -p "$TARGET_DIR"/{campaigns,copy/lead-magnets,scripts,graphics,videos,ref,.agents/rules,.agents/assets}

copy_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" ]]; then
    echo "  [skip] $dst already exists"
  else
    cp "$src" "$dst"
    echo "  [copy] $dst"
  fi
}

echo "Initializing Agentic Creative Studio workspace in: $TARGET_DIR"
copy_if_missing "$PLUGIN_ROOT/templates/brand.md" "$TARGET_DIR/.agents/brand.md"
copy_if_missing "$PLUGIN_ROOT/templates/product-marketing.md" "$TARGET_DIR/.agents/product-marketing.md"
copy_if_missing "$PLUGIN_ROOT/templates/drive-queue.md" "$TARGET_DIR/.agents/drive-queue.md"
copy_if_missing "$PLUGIN_ROOT/rules/content-style.md" "$TARGET_DIR/.agents/rules/content-style.md"
copy_if_missing "$PLUGIN_ROOT/rules/short-form-standards.md" "$TARGET_DIR/.agents/rules/short-form-standards.md"
copy_if_missing "$PLUGIN_ROOT/rules/copy-housekeeping.md" "$TARGET_DIR/.agents/rules/copy-housekeeping.md"
copy_if_missing "$PLUGIN_ROOT/templates/AGENTS.md" "$TARGET_DIR/AGENTS.md"
copy_if_missing "$PLUGIN_ROOT/templates/GEMINI.md" "$TARGET_DIR/GEMINI.md"
copy_if_missing "$PLUGIN_ROOT/.env.example" "$TARGET_DIR/.env.example"

echo ""
echo "Done! Next step:"
echo "  Open your coding agent (Antigravity, Claude Code, Codex, or Cursor) in $TARGET_DIR"
echo "  and run /studio-setup (or ask: 'Run studio-setup to configure my brand and voice')."

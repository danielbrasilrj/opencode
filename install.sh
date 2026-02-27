#!/bin/bash
# OpenCode Setup Script
# Run from the opencode/ directory: bash install.sh

set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OPENCODE_DIR="$(dirname "$0")"

echo "=== OpenCode Setup ==="
echo "Project root: $PROJECT_ROOT"
echo ""

# 1. Check if OpenCode is installed
if ! command -v opencode &> /dev/null; then
  echo "Installing OpenCode CLI..."
  if command -v brew &> /dev/null; then
    brew install opencode-ai/tap/opencode
  else
    npm install -g opencode
  fi
  echo "OpenCode installed."
else
  echo "OpenCode already installed: $(opencode --version 2>/dev/null || echo 'ok')"
fi

# 2. Copy config files to project root
echo ""
echo "Copying configuration files..."

cp "$OPENCODE_DIR/opencode.json" "$PROJECT_ROOT/opencode.json"
echo "  -> opencode.json"

cp "$OPENCODE_DIR/AGENTS.md" "$PROJECT_ROOT/AGENTS.md"
echo "  -> AGENTS.md"

# Copy .opencode directory (merge, don't replace)
mkdir -p "$PROJECT_ROOT/.opencode/agents"
mkdir -p "$PROJECT_ROOT/.opencode/skills"
mkdir -p "$PROJECT_ROOT/.opencode/memory"

cp "$OPENCODE_DIR/.opencode/agents/review.md" "$PROJECT_ROOT/.opencode/agents/review.md"
echo "  -> .opencode/agents/review.md"

for skill in "$OPENCODE_DIR/.opencode/skills/"*.md; do
  cp "$skill" "$PROJECT_ROOT/.opencode/skills/$(basename "$skill")"
  echo "  -> .opencode/skills/$(basename "$skill")"
done

# Copy seeded memory files
for mem in "$OPENCODE_DIR/.opencode/memory/"*.md; do
  cp "$mem" "$PROJECT_ROOT/.opencode/memory/$(basename "$mem")"
  echo "  -> .opencode/memory/$(basename "$mem")"
done
echo "  (Seed MEMORY.md with your project knowledge for best results)"

# 3. Add to .gitignore if not already present
echo ""
if ! grep -q "opencode.json" "$PROJECT_ROOT/.gitignore" 2>/dev/null; then
  echo "" >> "$PROJECT_ROOT/.gitignore"
  echo "# OpenCode" >> "$PROJECT_ROOT/.gitignore"
  echo "# opencode.json  # Uncomment to gitignore, or commit for team sharing" >> "$PROJECT_ROOT/.gitignore"
  echo ".opencode/memory/" >> "$PROJECT_ROOT/.gitignore"
  echo "Added OpenCode entries to .gitignore"
fi

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "  1. cd $PROJECT_ROOT"
echo "  2. opencode"
echo "  3. Inside TUI: /connect → GitHub Copilot → Complete device login"
echo "  4. Inside TUI: /models → Verify copilot/claude-sonnet-4-6 is available"
echo "  5. Start coding! Default agent (build) uses Sonnet 4.6"
echo ""
echo "Agent switching:"
echo "  @build     → Sonnet 4.6 (default — features, TDD, bug fixes)"
echo "  @quick     → GPT-4.1 (FREE — tests, bash, git commands)"
echo "  @codex     → GPT-5.3-Codex (big refactors)"
echo "  @architect → Opus 4.6 (deep reasoning — 3x cost, use sparingly)"
echo "  @review    → Sonnet 4.6 (code review, read-only)"
echo ""
echo "Memory:"
echo "  Edit .opencode/memory/MEMORY.md with your project's patterns and gotchas."
echo "  It's loaded into every session automatically."
echo ""
echo "Read SETUP.md for full documentation."
echo "Read COST-ANALYSIS.md for cost comparison."
echo "Read TRIAL-PRESENTATION.md for the full trial report."

# OpenCode Setup Guide

## Prerequisites

1. **GitHub Copilot Business** subscription (company-provided)
2. **OpenCode CLI** installed
3. **Node.js 18+** and any project-specific tooling

## Installation

```bash
# Install OpenCode
brew install opencode-ai/tap/opencode

# OR via npm
npm install -g opencode
```

## First-Time Setup

```bash
# Navigate to your project
cd /path/to/your-project

# Run the setup script (from the opencode/ directory)
cd opencode && bash install.sh

# Launch OpenCode
opencode

# Inside TUI:
#   /connect → Select "GitHub Copilot" → Complete device login
#   /models  → Verify copilot/claude-sonnet-4-6 is available
```

## Model Routing — How It Works

OpenCode defaults to **Sonnet 4.6 (1x premium)** for everyday coding.
Switch agents for specific tasks:

| Command | Agent | Model | Cost |
|---------|-------|-------|------|
| Just start typing | `build` | **Sonnet 4.6** | 1x premium |
| `@architect` | `architect` | **Opus 4.6** | **3x premium** |
| `/refactor <code>` | `codex` | GPT-5.3-Codex | 1x premium |
| `/plan <task>` | `plan` | Sonnet 4.6 | 1x premium |
| `/review <changes>` | `review` | Sonnet 4.6 | 1x premium |
| `/test` or `@quick` | `quick` | GPT-4.1 | **FREE** |
| `@explore` | `explore` | Haiku 4.5 | 0.25x |

### Switching Agents Manually

In the TUI, type `@agent-name` to switch:
- `@build` — Sonnet 4.6 (default coding)
- `@architect` — Opus 4.6 (deep reasoning, expensive)
- `@codex` — GPT-5.3-Codex (heavy code generation)
- `@plan` — Sonnet 4.6 (read-only planning)
- `@review` — Sonnet 4.6 (read-only review)
- `@quick` — GPT-4.1 (free, for simple tasks)
- `@explore` — Haiku 4.5 (cheap exploration)

## Budget Management

**Copilot Business = 300 premium requests/month per user.**

Recommended allocation:
- **~180 requests** → Sonnet 4.6 via `@build` (daily coding)
- **~50 requests** → GPT-5.3-Codex via `@codex` (refactors)
- **~30 requests** → Sonnet 4.6 via `@review` (code reviews)
- **~15 requests** → Sonnet 4.6 via `@plan` (planning)
- **~15 requests** → Opus 4.6 via `@architect` (~5 uses at 3x)
- **Unlimited** → GPT-4.1 via `@quick` (tests, bash, git — FREE)

**At 300 requests:** The company has overflow enabled as a safety net — you can keep using premium agents. But if you want to conserve, switch to `@quick` (GPT-4.1).
**How to know you're running low:** Check GitHub Settings → Copilot → Usage dashboard. Budget alerts trigger at 75% and 90%.
**If you see `"You have exceeded your premium request allowance"`:** Switch to `@quick` and continue working. Report to the trial team.

## Daily Workflow

### Typical Feature Development
```
1. @build (1x)        → Read BACKLOG.md + PRD.md, understand task scope
2. @build (1x)        → TDD: write test → implement → repeat (multiple turns)
3. @quick (free)      → Run tests, check coverage
4. @review (1x)       → Self-review before merge request
```
**Cost: ~3-5 premium requests per feature** (depends on TDD cycles)

**Tip:** Use `@quick` for running tests, git status, formatting — saves premium requests.

### Big Refactor
```
1. @plan (1x)         → Analyze scope, create plan
2. @architect (3x)    → Deep analysis if Sonnet can't handle complexity
3. @codex (1x)        → Execute refactor (bulk code generation)
4. @build (1x)        → Fix tests, adjust edge cases
5. @quick (free)      → Run full test suite
6. @review (1x)       → Review changes
```
**Cost: ~7-8 premium requests per major refactor**

## Skills

Skills are loaded on-demand from `.opencode/skills/`:

```
@.opencode/skills/tdd.md                → ALWAYS before coding
@.opencode/skills/code-review.md        → Quality gate
@.opencode/skills/domain-intelligence.md → Tech decisions
@.opencode/skills/ci-cd-pipeline.md     → CI/deploy changes
@.opencode/skills/testing-strategy.md   → Test architecture
```

## Memory

Memory files in `.opencode/memory/` are loaded every session via `instructions`.
If using the `opencode-agent-memory` plugin, the AI can also update memory autonomously.

Review and curate `.opencode/memory/MEMORY.md` periodically — add gotchas, remove stale info.

## Differences from Claude Code

| Feature | Claude Code | OpenCode |
|---------|------------|----------|
| Default model | Opus 4.6 (Anthropic API) | Sonnet 4.6 (Copilot 1x) |
| Model switching | None (single model) | Agent-based routing (7 agents) |
| Skills | Auto-loaded from CLAUDE.md | On-demand from .opencode/skills/ |
| Memory | Built-in auto memory | Manual + plugin (agent-memory) |
| Cost | ~$120-200/mo per dev (API) | $0-20/mo overflow (Copilot) |
| Orchestration | Automatic (model decides) | Manual (developer decides) |
| TUI | Terminal output only | Full TUI with themes/keybinds |
| Permissions | settings.local.json | Per-agent in opencode.json |

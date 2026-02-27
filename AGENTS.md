# Project Instructions

> Replace this header section with your project's description and tech stack.
> This file is the equivalent of Claude Code's `CLAUDE.md`.
> Do NOT hardcode project structure here — let the LLM discover it via exploration.

## Model Routing — READ THIS

You have access to multiple agents optimized for cost:

| Agent | Model | Cost | Use When |
|-------|-------|------|----------|
| `build` (default) | **Sonnet 4.6** | 1x premium | Everyday coding, features, bug fixes, TDD |
| `quick` | GPT-4.1 | **FREE (0x)** | Bash, simple edits, running tests, file ops |
| `explore` | Haiku 4.5 | 0.25x | Read-only codebase exploration |
| `codex` | GPT-5.3-Codex | 1x premium | Big refactors, legacy rewrites, bulk generation |
| `plan` | Sonnet 4.6 | 1x premium | Architecture, planning, complex reasoning |
| `review` | Sonnet 4.6 | 1x premium | Code reviews, quality analysis |
| `architect` | **Opus 4.6** | **3x premium** | Deep multi-step reasoning, complex cross-module problems |

**Use `@quick` for simple tasks (tests, bash, formatting) to save premium requests.**
**Use `@codex` for large-scale code generation where Codex's specialization shines.**
**Use `@architect` ONLY when Sonnet can't handle the complexity (1 Opus turn = 3 premium requests).**

## Non-Negotiable Rules

1. **TDD always. No exceptions.** Load `@.opencode/skills/tdd.md` before writing ANY code. Vertical slices only — never write all tests then all code.
2. **Bug fix = test first.** Failing regression test → verify fails → fix → verify passes.
3. **Tests for every feature.** Run them before considering done.
4. **Never commit or push** unless explicitly asked.
5. **Before plans/code**: Read `BACKLOG.md` + `PRD.md` (if they exist) to understand priorities, scope, and delivered work. These files drive every new context window.
6. **Before every commit**: Update `BACKLOG.md` (status → done) + `PRD.md` (Delivered Tasks table) if the project uses them.

## Key Patterns

> Replace with your project's patterns and conventions. Examples:
> - Build commands, dependency order
> - ORM/framework-specific gotchas
> - Test setup quirks
> - Environment variable conventions

## Coverage Thresholds

> Replace with your project's coverage targets. Example:
> - statements 80%, branches 75%, functions 80%, lines 80%

## Interaction Style

- EXTREMELY concise. Sacrifice grammar. No polite filler.
- Execute commands without asking. Only confirm truly destructive ops.

## Skill Loading

For multi-file tasks (3+ files or cross-layer changes), load relevant skills from `.opencode/skills/`:
- `tdd.md` — ALWAYS (mandatory before any code)
- `code-review.md` — minimum quality gate on every deliverable
- `domain-intelligence.md` — before any tech recommendation
- `ci-cd-pipeline.md` — for CI/deploy changes
- `testing-strategy.md` — for test architecture decisions

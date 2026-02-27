# OpenCode Trial — Setup Journey, Configuration Guide & Recommendations

**Prepared by:** Daniel Carmo
**Date:** February 27, 2026
**Context:** Company trial of OpenCode as a cost-effective alternative to Claude Code

---

## Table of Contents

1. [Decision Journey](#1-decision-journey)
2. [Final Configuration](#2-final-configuration)
3. [Usage Manual](#3-usage-manual)
4. [Use Cases](#4-use-cases-5-real-scenarios)
5. [Why Manual Orchestration?](#5-why-manual-orchestration-opencode-vs-claude-code)
6. [Memory & Context Persistence](#6-memory--context-persistence)
7. [Skills Over Agents](#7-why-skills-matter-more-than-agents)
8. [Cost Analysis Summary](#8-cost-analysis-summary)
9. [Trial Recommendations](#9-trial-recommendations)
10. [Sources](#10-sources)

---

## 1. Decision Journey

### Step 1: Project Analysis

We started by thoroughly analyzing an existing Claude Code setup on a production TypeScript monorepo (backend API + mobile app + shared package). The project had:

- **27 custom skills** (TDD, code review, domain intelligence, CI/CD, etc.)
- **7 GitHub Actions workflows** (CI, deploy, OTA updates, native builds, web deploy, validation, load tests)
- **Strict TDD enforcement** with coverage gates
- **300+ pre-approved CLI commands** in Claude Code's permission system
- **Persistent memory** across sessions — months of accumulated project knowledge

**Key finding:** The project was heavily optimized for Claude Code with Opus 4.6 as a single "big brain" — no model routing, no agents, just one powerful model handling everything.

### Step 2: Provider & Cost Assessment

**Q: Can we use the Anthropic API directly?**
No. Anthropic API costs ~$120-200/month per developer (Opus 4.6 at $15/1M input, $75/1M output). The company goal is minimal additional cost.

**Q: Can we use a Claude Pro/Max subscription through OpenCode?**
Not viable. As of January 2026, Anthropic blocked third-party tools (including OpenCode) from using Claude subscription OAuth tokens. Claude Pro/Max only works through Claude Code itself.

**Q: Can we use a ChatGPT subscription through OpenCode?**
Not usable. ChatGPT Plus/Pro doesn't provide API access that OpenCode can consume. It works in the ChatGPT app/web, but not through external CLI tools.

**Final provider: GitHub Copilot Business** — the company already pays $19/user/month. OpenCode has official Copilot integration since January 2026.

### Step 3: Model Selection

We researched all models available through GitHub Copilot Business as of February 2026:

| Model | Premium Multiplier | Notes |
|-------|-------------------|-------|
| GPT-4.1 | **0x (FREE)** | Unlimited on paid plans |
| GPT-5 mini | **0x (FREE)** | Unlimited on paid plans |
| Claude Haiku 4.5 | 0.25x | Very cheap |
| Claude Sonnet 4.6 | 1x | Latest Anthropic coding model (GA Feb 17, 2026) |
| GPT-5.3-Codex | 1x | Purpose-built for code (GA Feb 25, 2026) |
| Claude Opus 4.6 | **3x** | Most capable, expensive in premium requests |

**Budget:** Copilot Business includes **300 premium requests/month** per user. Overflow available at $0.04/request.

### Step 4: Initial Strategy — All Free (Rejected)

**First approach:** GPT-5 mini (0x) as default brain. Only use premium models when explicitly needed.

**Concern raised:** GPT-5 mini is a small model. For complex monorepos with framework-specific patterns (decorators, ORM conventions, component lifecycles) and strict TDD discipline — it would likely produce low-quality code requiring constant corrections.

**Decision: Rejected.** Developer time wasted correcting a weak model's output is more expensive than premium requests. The time cost of babysitting outweighs the monetary savings.

### Step 5: Revised Strategy — Sonnet 4.6 Default (Accepted)

**Second approach:** Claude Sonnet 4.6 (1x premium) as default for all real coding work.

**Quality assessment relative to Opus 4.6:**

| Capability | Sonnet 4.6 |
|-----------|-----------|
| Code generation | ~95% of Opus |
| Following complex instructions | ~85% |
| Multi-step reasoning | ~80% |
| Agentic tool use | ~90% |
| TDD discipline/compliance | ~85% |
| Simple tasks | Equal |

**Decision: Accepted.** Sonnet 4.6 offers the best quality-to-cost ratio on Copilot. Well-written skill files (TDD, code-review, domain-intelligence) act as guardrails that compensate for the reasoning gap vs Opus.

### Step 6: Adding Opus as Escalation

**Concern:** Sonnet struggles with deep multi-step reasoning — 10+ step plans, complex cross-module dependency analysis, security implications of architectural changes.

**Decision: Add Opus 4.6 as `@architect` agent** at 3x premium cost, for manual escalation when Sonnet hits a wall. This is a "break glass" option, not a default.

### Step 7: Skills vs Agents

**Decision:** Port 5 essential skills (not all 27) for a lean trial start. Skills encode project knowledge and quality standards. Agents are just model routing — the skills do the real work.

**Recommended starter skills:**
1. **TDD** — mandatory, always-on red-green-refactor workflow
2. **Code Review** — 8-pillar quality gate (correctness, style, security, performance, a11y, maintainability, tests, architecture)
3. **Domain Intelligence** — stack decisions, approved libraries, forbidden patterns
4. **CI/CD Pipeline** — deploy workflows, safety checks, environment strategy
5. **Testing Strategy** — test pyramid, coverage thresholds, mocking rules

### Step 8: Budget Allocation

Final premium request budget (300 included/month per user):

| Agent | Model | Requests | Premium Used |
|-------|-------|----------|-------------|
| build (default) | Sonnet 4.6 | ~180 | 180 |
| review | Sonnet 4.6 | ~30 | 30 |
| codex | GPT-5.3-Codex | ~30 | 30 |
| plan | Sonnet 4.6 | ~15 | 15 |
| architect | Opus 4.6 | ~5 | 15 (3x each) |
| explore | Haiku 4.5 | ~40 | 10 |
| quick | GPT-4.1 | Unlimited | 0 |
| **Total** | | | **~280/300** |

Buffer of ~20 premium requests/month for safety.

### Step 9: Billing, Caps & Fallback Strategy

**How billing works:** The 300 premium requests/month are **included** in the Copilot Business subscription. The setup is designed to stay within 300 with disciplined routing. If a developer does run out, the company has enabled paid overflow ($0.04/request) as a safety net — **developers don't need to worry about billing.** Just keep working.

**Fallback strategy — ensuring developers are never blocked:**

Every agent has a free fallback. If premium runs out and you don't want to consume overflow, switch to `@quick` and continue working.

| Agent | Primary Model | Fallback (premium exhausted) | What the developer does |
|-------|--------------|------------------------------|------------------------|
| `build` | Sonnet 4.6 (1x) | `@quick` GPT-4.1 (0x) | Continue coding — lower quality but unblocked |
| `plan` | Sonnet 4.6 (1x) | `@quick` GPT-4.1 (0x) | Simpler plans, break into smaller steps |
| `review` | Sonnet 4.6 (1x) | `@quick` GPT-4.1 (0x) | Basic review still catches obvious issues |
| `codex` | GPT-5.3-Codex (1x) | `@quick` GPT-4.1 (0x) | Smaller refactor chunks, more manual work |
| `architect` | Opus 4.6 (3x) | `@quick` GPT-4.1 (0x) | Defer complex architecture to next cycle |
| `quick` | GPT-4.1 (0x) | N/A | **Always available — never blocked** |
| `explore` | Haiku 4.5 (0.25x) | `@quick` GPT-4.1 (0x) | Minimal impact — both are lightweight |

**How to know when premium requests run out:**

OpenCode does **not** show a clear in-TUI usage counter or warning. When premium is exhausted, the developer will see one of these:
- **Error message:** `"You have exceeded your premium request allowance"` — the Copilot API returns this and OpenCode displays it
- **Model downgrade:** The response quality suddenly drops noticeably (GPT-4.1 auto-fallback)
- **Retry loop:** In some versions, OpenCode shows a retry message with a long wait time (~2 weeks) — if you see this, switch to `@quick` manually

**To check usage proactively:**
- GitHub → Settings → Copilot → Usage dashboard (shows premium requests consumed this cycle)
- Admin can configure budget alerts at 75% and 90% — these show as GitHub notifications

**Known issue (trial awareness):** OpenCode has reported bugs where [subagent calls](https://github.com/anomalyco/opencode/issues/8030) and [synthetic messages](https://github.com/anomalyco/opencode/issues/8700) can consume premium requests unexpectedly. During the trial, start new sessions often rather than running very long sessions, and monitor the usage dashboard weekly.

**Budget conservation habits to stay within 300:**
1. Use `@quick` (free) for ALL non-creative tasks — tests, git, formatting, file reads
2. Batch premium work — don't waste a Sonnet turn on "run tests"
3. Limit `@architect` to ≤5 uses/month (15 premium at 3x)
4. Start new sessions rather than riding one session for hours (avoids synthetic message bugs)
5. Check usage dashboard weekly — if at 75%+ by mid-month, lean harder on `@quick`

---

## 2. Final Configuration

### Agent Roster

| Agent | Model | Premium Cost | Purpose |
|-------|-------|-------------|---------|
| `build` (default) | Claude Sonnet 4.6 | 1x | Daily coding — TDD, features, bug fixes |
| `quick` | GPT-4.1 | **0x FREE** | Bash commands, running tests, git ops, formatting |
| `explore` | Claude Haiku 4.5 | 0.25x | Read-only codebase exploration |
| `codex` | GPT-5.3-Codex | 1x | Big refactors, legacy rewrites, bulk code generation |
| `plan` | Claude Sonnet 4.6 | 1x | Architecture planning, complex reasoning |
| `review` | Claude Sonnet 4.6 | 1x | Code reviews (read-only, cannot edit files) |
| `architect` | Claude Opus 4.6 | **3x** | Deep multi-step reasoning, last-resort escalation |

### Design Philosophy

**AGENTS.md does NOT hardcode project structure.** The LLM discovers the codebase via exploration — this avoids stale documentation and works equally well on greenfield projects and legacy codebases. What IS hardcoded: non-negotiable rules (TDD, skill loading), interaction style, coverage thresholds, and BACKLOG.md/PRD.md workflow (these files drive every new context window).

### Deliverable Files

```
opencode/
├── opencode.json              # Main config (model routing, agents, tools, MCP, permissions)
├── AGENTS.md                  # Project instructions (equivalent of CLAUDE.md)
├── SETUP.md                   # Installation & daily workflow guide
├── COST-ANALYSIS.md           # Detailed cost comparison vs Claude Code
├── TRIAL-PRESENTATION.md      # This document
├── install.sh                 # One-command setup script
└── .opencode/
    ├── agents/
    │   └── review.md          # Code review agent system prompt
    ├── memory/
    │   └── MEMORY.md          # Template for project knowledge (seed with your own)
    └── skills/
        ├── tdd.md             # TDD red-green-refactor workflow
        ├── code-review.md     # 8-pillar review checklist
        ├── domain-intelligence.md  # Stack decisions, approved/forbidden patterns
        ├── ci-cd-pipeline.md  # CI/CD workflow reference
        └── testing-strategy.md    # Test pyramid, coverage, patterns
```

---

## 3. Usage Manual

### Installation

```bash
# 1. Install OpenCode
brew install opencode-ai/tap/opencode
# OR: npm install -g opencode

# 2. Run setup script (from project root)
cd opencode && bash install.sh

# 3. Launch OpenCode
opencode

# 4. Connect to GitHub Copilot
#    Inside TUI: /connect → GitHub Copilot → Complete device login

# 5. Verify models
#    Inside TUI: /models → Confirm copilot/claude-sonnet-4-6 is available
```

### Switching Agents

In the TUI, type `@agent-name` to switch:

```
@build      → Sonnet 4.6 (default — back to normal coding)
@quick      → GPT-4.1 (free — for tests, bash, simple ops)
@codex      → GPT-5.3-Codex (big refactors, bulk code gen)
@plan       → Sonnet 4.6 (read-only planning mode)
@review     → Sonnet 4.6 (read-only review mode)
@architect  → Opus 4.6 (expensive — deep reasoning only)
@explore    → Haiku 4.5 (cheap codebase exploration)
```

Custom commands (configured in `opencode.json`):

```
/tdd <feature description>    → Starts TDD workflow (build agent)
/review <what to review>      → Code review (review agent)
/refactor <what to refactor>  → Heavy refactor (codex agent)
/plan <what to plan>          → Architecture plan (plan agent)
/test                         → Run tests (quick agent — free)
/coverage <module>            → Coverage check (quick agent — free)
```

### Budget-Conscious Habits

1. **Start every session by reading BACKLOG.md + PRD.md** — these drive context. The LLM needs to know what's been delivered and what's next before planning or coding.
2. **Always use `@quick` for non-creative tasks** — running tests, git status, formatting, simple file reads. This is FREE.
3. **Stay in `@build` (Sonnet) for real coding** — features, TDD cycles, bug fixes. This is where quality matters.
4. **Use `@codex` for bulk operations** — large-scale code generation, migration scripts, repetitive transformations.
5. **Use `@architect` sparingly** — only when Sonnet genuinely can't handle the complexity. 1 turn = 3 premium requests.
6. **Before every commit, update BACKLOG.md + PRD.md** — mark completed tasks and update the delivered tasks table.
7. **Track your usage** — GitHub Settings → Copilot → Usage dashboard.

---

## 4. Use Cases: 5 Real Scenarios

### Use Case 1: Standard Feature Development (TDD)

**Scenario:** Add a new REST API endpoint with authentication, validation, and database access.

```
@build                                          ← Sonnet 4.6 (1x)
> Load TDD skill and implement GET /api/resource endpoint.
> Read BACKLOG.md + PRD.md for requirements first.

  [Sonnet reads BACKLOG.md/PRD.md, loads TDD skill]
  [Writes first test: "should return resource for authenticated user"]
  [Runs test — RED]
  [Implements minimal controller + service + repository]
  [Runs test — GREEN]
  [Writes next test: "should return 401 for unauthenticated request"]
  [RED → GREEN cycle continues...]

@quick                                          ← GPT-4.1 (FREE)
> Run full test suite and coverage check

  [Runs tests, reports results — no premium cost]

@review                                         ← Sonnet 4.6 (1x)
> Review the new endpoint changes

  [8-pillar review: correctness, security, tests, architecture...]
```

**Premium cost:** ~4-6 requests (3-4 build turns + 1 review)
**Free turns:** All test runs via `@quick`

---

### Use Case 2: Big Legacy Refactor

**Scenario:** Refactor a monolithic service module into separate, decoupled services.

```
@plan                                           ← Sonnet 4.6 (1x)
> Plan refactoring the monolithic UserService into separate
> services per domain (auth, profile, preferences).

  [Reads current code, proposes file structure, migration plan]

  → If Sonnet misses circular dependencies or complex interactions:

@architect                                      ← Opus 4.6 (3x)
> The module has circular dependencies between auth,
> profile enrichment, and notification registration.
> Design a clean separation with dependency injection
> that breaks the cycles.

  [Opus analyzes deeply, produces step-by-step refactor plan]

@codex                                          ← GPT-5.3-Codex (1x)
> Execute the refactor: split UserService into AuthService,
> ProfileService, and PreferencesService following the plan.

  [Codex generates bulk code changes across multiple files]

@build                                          ← Sonnet 4.6 (1x)
> Fix failing tests after the refactor. Apply TDD for any
> new behavior introduced.

  [Fixes broken tests, adds new test cases]

@quick                                          ← GPT-4.1 (FREE)
> Run all tests including integration/e2e

@review                                         ← Sonnet 4.6 (1x)
> Review the full refactor
```

**Premium cost:** ~8-10 requests (1 plan + 1 architect(3x) + 1 codex + 2 build + 1 review)
**Why Opus was needed:** Circular dependency analysis across tightly coupled modules is exactly where Sonnet's multi-step reasoning falls short.

---

### Use Case 3: Quick Bug Fix

**Scenario:** Users report an off-by-one error in a pagination endpoint.

```
@build                                          ← Sonnet 4.6 (1x)
> Bug: pagination returns duplicate items at page boundaries.
> Write a failing regression test first, then fix.

  [Writes test that reproduces the off-by-one at page boundary]
  [Runs test — RED (confirms the bug)]
  [Fixes the boundary condition in the query]
  [Runs test — GREEN]

@quick                                          ← GPT-4.1 (FREE)
> Run full test suite to check for regressions
```

**Premium cost:** 1-2 requests
**Note:** Bug fixes are the simplest flow. The TDD skill enforces "test first" discipline even on Sonnet — the skill is the guardrail.

---

### Use Case 4: CI/CD Pipeline Modification

**Scenario:** Add secret scanning to the PR check workflow.

```
@build                                          ← Sonnet 4.6 (1x)
> Load the CI/CD skill. Add a secretlint scanning step
> to the CI workflow that runs on pull requests.
> It should block the build if secrets are detected.

  [Loads skill, reads existing workflow YAML]
  [Adds secretlint step with correct ordering]
  [Validates YAML structure]

@quick                                          ← GPT-4.1 (FREE)
> Validate the workflow YAML syntax
```

**Premium cost:** 1-2 requests
**Why skills matter here:** The CI/CD skill contains the project's exact workflow architecture, existing jobs, environment strategy, and required secrets. Without it, any model would produce a generic snippet that doesn't fit the existing pipeline.

---

### Use Case 5: Codebase Exploration + Architecture Decision

**Scenario:** A new team member needs to understand the auth system and propose adding OAuth support.

```
@explore                                        ← Haiku 4.5 (0.25x)
> Map the complete authentication flow end-to-end.
> List all files, middleware, guards, and token management involved.

  [Haiku traces the flow, returns file list and summary]

@plan                                           ← Sonnet 4.6 (1x)
> Given the current auth flow, design how we would add
> Google OAuth alongside existing authentication.
> Load the domain-intelligence skill for approved patterns
> and forbidden libraries.

  [Loads skill, checks constraints, produces integration plan]

  → If deeper security analysis is needed:

@architect                                      ← Opus 4.6 (3x)
> Analyze security implications of adding OAuth alongside
> the existing auth: token exchange vulnerabilities, account
> linking edge cases, refresh token invalidation strategy,
> and session management conflicts.

  [Opus provides deep security analysis with specific attack vectors]
```

**Premium cost:** ~5 requests (1 explore(0.25x) + 1 plan + 1 architect(3x))
**Escalation pattern:** Explore (cheap scan) → Plan (medium reasoning) → Architect (expensive depth, only if needed).

---

## 5. Why Manual Orchestration? OpenCode vs Claude Code

### The Fundamental Difference

**Claude Code** runs on a **single powerful model** (Opus 4.6). One brain handles everything:

```
You → prompt → Opus 4.6 → result
```

Opus is smart enough to:
- Decide when to plan vs. code vs. review
- Hold complex multi-file context in working memory
- Follow strict TDD discipline without drift
- Self-correct when it goes down the wrong path
- Manage tool calls (bash, file edits, web search) intelligently

**You never think about model routing. The model IS the orchestrator.**

---

**OpenCode** with multi-model routing works differently:

```
You → decide which agent → prompt → Model X → result
       ↑
   YOU are the orchestrator
```

You must:
- **Assess task complexity** before starting (Sonnet task or Opus task?)
- **Switch models manually** when the current one struggles
- **Recognize when to escalate** (Sonnet giving shallow answers? Switch to `@architect`)
- **Optimize for budget** (use `@quick` for free tasks, save premium for real work)
- **Re-provide context** when switching agents (agents don't share conversation history)

### Comparison Table

| Aspect | Claude Code (Opus) | OpenCode (Multi-model) |
|--------|-------------------|----------------------|
| Cognitive load | Low — just describe what you want | Higher — choose the right agent first |
| Context continuity | One conversation, one brain | Context resets when switching agents |
| Quality consistency | Always Opus-level | Varies by agent chosen |
| Error recovery | Opus self-corrects | You must notice and escalate |
| Rule compliance (TDD, etc.) | Follows complex rules reliably | Sonnet may drift on complex sequences |
| Speed of iteration | Fast — no decision overhead | Slightly slower — agent selection adds friction |
| Cost | High ($120-200/mo per dev) | $0 (included in Copilot subscription) |
| Setup complexity | Minimal (one CLAUDE.md file) | Higher (agents, routing, permissions, skills) |

### The Honest Trade-off

**Claude Code with Opus = premium car with automatic transmission.** You focus on driving (coding), the car handles gear shifts (model routing, task assessment, quality control). Expensive but effortless.

**OpenCode with model routing = manual transmission.** You get more control and better fuel economy, but you shift gears yourself. Choose the wrong gear (wrong agent for the task) and you waste time or produce lower-quality output.

**The question for the company:** Is the $120-200/month per developer savings worth the cognitive overhead of manual model routing? For experienced developers who can quickly assess task complexity — probably yes. For junior developers or high-pressure sprints — the overhead may eat into productivity gains.

---

## 6. Memory & Context Persistence

### Why Memory Matters

An AI coding assistant without memory is like a senior developer with amnesia. Every new session, it forgets:
- What files it modified yesterday
- Gotchas it discovered ("this ORM flag silently drops data", "this API returns 200 on errors")
- Architectural decisions made across sessions
- Your preferences and workflow patterns
- Production infrastructure details (URLs, ports, deploy procedures)

Memory is what turns a generic LLM into a **project-specific expert** over time.

### Claude Code's Memory System

Claude Code has evolved a sophisticated 3-layer memory system:

**Layer 1: Static Instructions (`CLAUDE.md`)**
- Loaded into every session automatically
- Project rules, scope guards, non-negotiable patterns
- Committed to git — shared across the team

**Layer 2: Auto Memory (Persistent Learning)**
- Directory at `~/.claude/projects/<project>/memory/`
- Claude **reads and writes** these files autonomously as it works
- `MEMORY.md` (first 200 lines) is loaded into every session automatically
- Supports topic files for detailed notes, linked from MEMORY.md:
  ```
  memory/
  ├── MEMORY.md              ← Always loaded (200-line cap)
  ├── debugging-patterns.md  ← Detailed notes on recurring issues
  ├── deploy-guide.md        ← Production deploy procedures
  └── api-integrations.md    ← External API details and gotchas
  ```
- Claude learns progressively: infrastructure quirks, framework-specific traps, deploy procedures, team conventions
- **Private per developer** — not committed to git

**Layer 3: Session Memory & Compaction**
- As context window fills (~200K tokens), Claude auto-compacts older messages into summaries
- Since v2.1.30 (Feb 2026), session summaries are written **continuously in the background**
- When `/compact` fires, it's instant — the summary is pre-written
- Key architectural decisions and current task state survive compaction
- Important learnings are automatically saved to Auto Memory before compaction discards them

**How these layers interact:**
```
New session starts
  ├── CLAUDE.md loaded (static rules)
  ├── MEMORY.md loaded (accumulated knowledge)
  ├── Session begins with full project context
  │
  ├── ... working, learning, discovering gotchas ...
  │
  ├── Context fills up → auto-compaction
  │   ├── Background summary already ready
  │   ├── Key learnings saved to memory/ files
  │   └── Fresh context window with summary + memory
  │
  └── Session ends
      └── New learnings persisted in memory/ for next session
```

**The result:** After weeks of use, Claude Code "knows" your project deeply. Each session starts smarter than the last. The AI accumulates institutional knowledge — the kind that usually lives only in senior developers' heads.

---

### OpenCode's Memory System

OpenCode has **no built-in persistent memory** across sessions. Out of the box:

- Each session starts fresh — no memory of previous work
- `AGENTS.md` provides static instructions (like `CLAUDE.md`)
- In-session compaction exists (summarizes long conversations), but summaries die with the session
- SQLite stores full session history locally, but it's not injected into new sessions automatically

**This is the single biggest gap between OpenCode and Claude Code.**

Three options exist to close it:

#### Option A: Manual Memory via Instructions (Simple, Free)

Replicate Claude Code's memory approach using manually maintained files:

```
.opencode/
├── memory/
│   ├── MEMORY.md          ← Manually maintained project knowledge
│   ├── gotchas.md         ← Known issues and workarounds
│   └── infrastructure.md  ← Deploy details, URLs, conventions
```

Load them in `opencode.json`:
```json
{
  "instructions": [
    "AGENTS.md",
    ".opencode/memory/MEMORY.md"
  ]
}
```

**Pros:** Free, simple, no plugins, version-controllable, works with any OpenCode version.
**Cons:** YOU must manually update memory files after each session. The AI won't save learnings on its own. Over time this drifts and becomes stale.

#### Option B: opencode-agent-memory Plugin (Automated, Free)

The [opencode-agent-memory](https://github.com/joshuadavidthomas/opencode-agent-memory) plugin gives the AI tools to read and write its own memory blocks — similar to Claude Code's auto memory.

```json
{ "plugin": ["opencode-agent-memory"] }
```

- Creates markdown memory blocks in `.opencode/memory/` (project) and `~/.config/opencode/memory/` (global)
- Three default blocks: `persona` (AI behavior), `human` (your preferences), `project` (codebase knowledge)
- AI gets dedicated tools: `memory_list`, `memory_set`, `memory_replace`
- Memory blocks inject directly into the system prompt every session
- AI can autonomously update its own knowledge base

**Pros:** Closest to Claude Code's auto memory. AI learns over time. Free and open-source.
**Cons:** Plugin maturity is early (2026). Requires OpenCode v1.0.115+. Memory quality depends on the model — Sonnet 4.6 may not be as proactive at recognizing "this is worth remembering" as Opus is.

#### Option C: Supermemory Plugin (Cloud-Backed, Paid)

The [opencode-supermemory](https://github.com/supermemoryai/opencode-supermemory) plugin provides semantic, cloud-backed memory with cross-project sharing.

```bash
bunx opencode-supermemory@latest install
export SUPERMEMORY_API_KEY="sm_..."
```

- On first message each session, injects relevant memories from past sessions via semantic search
- Automatic memory detection (trigger phrases: "remember this", "save this", "don't forget")
- `/supermemory-init` indexes the entire codebase structure and patterns
- When compaction triggers, the session summary is saved as a memory — the next session starts with it
- Semantic retrieval finds relevant memories across all projects

**Pros:** Most powerful option. True cross-session continuity. Cross-project knowledge. Compaction summaries preserved.
**Cons:** Requires external API key and cloud service (supermemory.ai). Privacy concern — memories stored externally. Cost depends on usage tier.

---

### Comparison: Memory Approaches

| Feature | Claude Code | OpenCode Manual | agent-memory Plugin | Supermemory Plugin |
|---------|-----------|-----------------|--------------------|--------------------|
| Auto-learns from sessions | Yes | No | Yes | Yes |
| Persists across sessions | Yes | Yes (manual) | Yes | Yes |
| Loaded every session | Yes (200 lines) | Yes (via instructions) | Yes (system prompt) | Yes (context injection) |
| AI writes its own memory | Yes | No | Yes | Yes |
| Cross-project knowledge | No | No | Yes (global blocks) | Yes (semantic) |
| Compaction-aware | Yes (saves before compact) | No | Partial | Yes (saves summaries) |
| Background summarization | Yes (continuous) | No | No | On compaction only |
| Cost | Included | Free | Free | Paid (API key) |
| Setup complexity | Zero (built-in) | Low | Medium | Medium |
| Maturity | Battle-tested (1+ year) | N/A | Early (2026) | Early (2026) |

### Our Recommendation for the Trial

**Start with Option A (manual) + Option B (agent-memory plugin):**

1. **Seed `.opencode/memory/MEMORY.md`** with knowledge already accumulated — if migrating from Claude Code, port the existing memory files directly. This gives OpenCode a "day 1 advantage" with months of institutional knowledge.

2. **Install opencode-agent-memory** so the AI can update its own knowledge over time as it discovers new patterns and gotchas.

3. **Evaluate after 2 weeks** — is the AI actually saving useful learnings? Is memory quality sufficient with Sonnet 4.6?

4. **If manual + plugin isn't enough** → evaluate Supermemory for cloud-backed semantic memory.

### Migrating Memory from Claude Code

If your team already uses Claude Code, port the accumulated memory:

```
Claude Code: ~/.claude/projects/<project>/memory/MEMORY.md
    → OpenCode: .opencode/memory/MEMORY.md

Claude Code: ~/.claude/projects/<project>/memory/<topic>.md
    → OpenCode: .opencode/memory/<topic>.md
```

Add all memory files to the `instructions` array in `opencode.json`. This transfers months of project-specific learning in one step.

### The Honest Gap

Even with plugins, OpenCode's memory is **not as seamless as Claude Code's**:

1. **Claude Code saves learnings proactively.** Opus recognizes "this is a gotcha worth remembering" and writes it to memory unprompted. Sonnet with the agent-memory plugin will do this — but less reliably and less selectively.

2. **Claude Code's compaction preserves context beautifully.** Continuous background summarization means compaction is instant and nearly lossless. OpenCode's compaction is a one-shot LLM call that may lose nuance.

3. **Claude Code's memory is a first-class feature, not a plugin.** The reading, writing, compaction-awareness, and session continuity are deeply integrated and battle-tested over a year of production use.

4. **OpenCode's memory requires active curation.** Even with plugins, periodically review `.opencode/memory/` files — remove stale entries, correct wrong learnings, add things the AI missed.

**Bottom line:** Memory is where Claude Code's "big brain" advantage is most felt. Opus doesn't just use memory — it actively cultivates it. With OpenCode, expect to be more hands-on, especially in the first few weeks.

---

## 7. Why Skills Matter More Than Agents

### The Core Insight

**Agents are just model routing.** An agent says "use Sonnet for this" or "use Opus for that." It's a technical configuration — which LLM processes your prompt.

**Skills are encoded project knowledge.** A skill says "here's HOW to do TDD in this project, with these patterns, these coverage thresholds, these anti-patterns to avoid."

### What Skills Encode That Agents Can't

| Skill | Knowledge Encoded |
|-------|-------------------|
| **TDD** | Vertical slice workflow, per-cycle checklist, bug fix protocol, anti-patterns (no horizontal slicing) |
| **Code Review** | 8 quality pillars with project-specific rules for security, accessibility, performance |
| **Domain Intelligence** | Approved libraries, forbidden patterns, API conventions, deployment constraints |
| **CI/CD** | Exact workflow structure, required secrets, safety checks, environment strategy |
| **Testing Strategy** | Test pyramid ratios, framework selection, coverage thresholds per module, mocking rules |

**Any model — Sonnet, Opus, Codex — produces better output when given a skill.** The skill is the difference between "write a test" and "write a test following TDD vertical slices, using the project's preferred testing library, mocking at boundaries not internals, targeting the established coverage thresholds, using AAA pattern."

### Why Claude Code's "Big Brain" Doesn't Need Agents

In Claude Code, Opus 4.6 IS the orchestrator. When you say "implement this feature," Opus:

1. Reads the skill files (loaded via `CLAUDE.md` instructions)
2. Plans the approach (no separate "plan agent" needed)
3. Writes tests and code (no separate "codex agent" needed)
4. Self-reviews against the code-review skill (no separate "review agent" needed)
5. Runs tests (no separate "quick agent" needed)

**One brain doing all the jobs, informed by skills.** The skills make Opus smarter. Agents would just add unnecessary switching overhead and context fragmentation.

### The Recommendation

**For OpenCode (multi-model):** Agents are necessary because no single free/cheap model can handle everything well. You NEED routing to avoid burning budget on simple tasks and to escalate for complex ones.

**For Claude Code (single Opus):** Agents add no value. Opus handles all tasks capably. Invest in skills instead — they're the multiplier that turns a good model into a great project-specific assistant.

**For the company, regardless of tool choice:**
- If adopting OpenCode → invest in **both** agents (for cost routing) and skills (for quality)
- If staying with Claude Code → invest in **skills only**, skip agents entirely
- **Skills are portable across tools.** A well-written TDD skill works in OpenCode, Claude Code, Cursor, Windsurf, or any LLM-powered tool. Agents are tool-specific configuration that doesn't transfer.

---

## 8. Cost Analysis Summary

### What's Included

| Item | Cost | Notes |
|------|------|-------|
| GitHub Copilot Business | $19/user/month | Company already pays — includes everything below |
| OpenCode CLI | Free | Open-source |
| GPT-4.1 (`@quick`) | **Free — unlimited** | 0x multiplier, never consumes premium |
| GPT-5 mini | **Free — unlimited** | 0x multiplier, never consumes premium |
| Haiku 4.5 (`@explore`) | 0.25x per request | Included in 300 premium budget |
| Sonnet 4.6 (`@build`) | 1x per request | Included in 300 premium budget |
| GPT-5.3-Codex (`@codex`) | 1x per request | Included in 300 premium budget |
| Opus 4.6 (`@architect`) | 3x per request | Included in 300 premium budget |
| Overflow (safety net) | $0.04/request | Enabled by admin — developers don't need to think about this |

**Bottom line:** The setup is designed to stay within the included 300 requests. Overflow is enabled as a safety net so developers are never blocked mid-task — but the goal is to rarely need it.

### Monthly Cost Per Developer

| Setup | Extra Cost Beyond Subscription | Quality |
|-------|-------------------------------|---------|
| **Claude Code (Opus API)** | $120-200/month | Excellent |
| **OpenCode (this setup)** | **$0/month** (overflow safety net available if needed) | Very Good (~90%) |

### How We Stay Within 300 Premium Requests

The setup is designed so developers **never need to exceed 300** with disciplined routing:

| Agent | Premium per use | Budgeted uses/month | Premium consumed |
|-------|----------------|---------------------|-----------------|
| `build` (Sonnet) | 1x | ~180 | 180 |
| `review` (Sonnet) | 1x | ~30 | 30 |
| `codex` (Codex) | 1x | ~30 | 30 |
| `plan` (Sonnet) | 1x | ~15 | 15 |
| `architect` (Opus) | 3x | ~5 | 15 |
| `explore` (Haiku) | 0.25x | ~40 | 10 |
| `quick` (GPT-4.1) | **0x** | **Unlimited** | **0** |
| **Total** | | | **~280/300** |

Buffer of 20 requests. The key is **using `@quick` aggressively** for every non-creative task (tests, git, formatting, file reads).

### Fallback Plan — What Happens at 300 Requests

When premium requests run out, GitHub automatically downgrades to GPT-4.1 (free). **The developer is not blocked — they switch to `@quick` and keep working:**

| Agent | What happens | Developer action |
|-------|-------------|-----------------|
| `@build`, `@plan`, `@review` | Downgraded to GPT-4.1 | Switch to `@quick` — lower quality but functional |
| `@codex`, `@architect` | Unavailable | Defer complex work or use `@quick` for smaller chunks |
| `@quick` | **Unaffected** | **Always available — the safety net** |
| `@explore` | Falls back to GPT-4.1 | Minimal impact |

**Developers don't need to worry about billing.** The company has overflow enabled as a safety net ($0.04/request). If you exceed 300 and keep using premium agents, it just works — there's no block. But the routing habits above should keep most developers within the included 300.

### Annual Savings (10-Person Team)

| Metric | Claude Code (Opus API) | OpenCode (this setup) | Savings |
|--------|----------------------|----------------------|---------|
| LLM API cost | $18,000/yr | **$0/yr** | **$18,000/yr** |
| Copilot Business | (separate) | $2,280/yr | Already paid |
| **Net additional LLM cost** | **$18,000/yr** | **$0/yr** | **100% reduction** |

### Break-Even Analysis: Cost vs Productivity

If manual model routing overhead costs each developer ~15 minutes/day in decision-making and agent-switching:

- 15 min/day × 22 work days × 10 developers = **55 hours/month** of lost productivity
- At $75/hour loaded cost = **$4,125/month in productivity loss**
- vs. savings of **$1,500/month in API costs**

**Critical insight:** If routing overhead exceeds ~5 minutes/day per developer, the productivity loss erases the cost savings. **This is the #1 metric to track during the trial.**

### Admin Setup (One-Time)

1. **Copilot Business subscription** — already active (no change)
2. **Enable paid overflow** — GitHub org settings → Copilot → Policies → "Additional paid premium requests" → set a reasonable cap per developer (e.g. $20-40/month). This ensures developers are never hard-blocked mid-task.
3. **Enable budget alerts** at 75% and 90% — developers get GitHub notifications to lean on `@quick` more
4. **Monitor usage** — GitHub Settings → Copilot → Usage dashboard (track premium requests per user)

---

## 9. Trial Recommendations

### Phase 1: Setup (Week 1)
- [ ] **Admin:** Enable paid overflow with cap ($20-40/month per developer) as safety net
- [ ] **Admin:** Enable budget alerts at 75%/90% for usage visibility
- [ ] Install OpenCode on 1-3 trial participants' machines
- [ ] Run `install.sh` to deploy configuration
- [ ] Connect GitHub Copilot, verify model access
- [ ] Brief walkthrough of agent switching, skill loading, memory, and fallback strategy
- [ ] Seed memory files from existing Claude Code memory (if applicable)

### Phase 2: Active Trial (Weeks 2-4)
- [ ] Use OpenCode for all daily coding tasks
- [ ] Track: premium requests used, features completed, bugs found in review
- [ ] Track: time spent on agent selection decisions (the critical metric)
- [ ] Track: instances where Sonnet failed and Opus escalation was needed
- [ ] Track: memory quality — is the AI saving useful learnings?
- [ ] Weekly sync: what worked, what didn't, quality observations

### Phase 3: Evaluation (Week 5)
- [ ] Compare velocity (features/week) vs Claude Code baseline
- [ ] Compare quality (bugs found in PR review, test coverage, regressions)
- [ ] Compare cost (actual premium request usage — did developers stay within 300?)
- [ ] Survey: developer satisfaction, cognitive load, tool preference
- [ ] Decision: adopt, modify, or reject

### Key Metrics to Report

| Metric | Target | How to Measure |
|--------|--------|---------------|
| Premium requests/month | < 300 (overflow as safety net) | GitHub Copilot admin dashboard |
| Overflow events/month | Rare (< 2 developers) | Admin dashboard |
| Premium exhaustion bugs | 0 (known OpenCode issue) | Developer reports |
| Agent switch overhead | < 5 min/day | Self-reported by developers |
| Opus escalations/week | < 5 | Count `@architect` uses |
| Test coverage maintained | Same as baseline | CI reports |
| Features delivered/week | Same as Claude Code baseline | Sprint tracking |
| Quality regressions | 0 increase vs baseline | PR review findings |
| Memory usefulness (1-5) | ≥ 3 | Developer survey |

### Honest Recommendation

**OpenCode is a strong choice if:**
- Cost reduction is a top priority for the organization
- Developers are experienced enough to assess task complexity and route models efficiently
- The team is comfortable with a learning curve during the trial period
- Projects don't require constant deep reasoning (Opus-level) for everyday tasks

**Stick with Claude Code if:**
- Developer productivity is the top priority over cost savings
- The team works on complex, interconnected systems that regularly need deep reasoning
- Junior developers need a reliable "just works" tool without routing decisions
- The $120-200/month per developer is acceptable within the budget

**Hybrid approach (best of both worlds):**
- Use **OpenCode** for routine development, bug fixes, and straightforward features (~80% of tasks)
- Keep **Claude Code** available for complex architecture work, critical refactors, and deep debugging (~20% of tasks)
- This captures most of the cost savings while preserving quality where it matters most

---

## 10. Sources

### OpenCode Documentation
- [OpenCode — Official Docs](https://opencode.ai/docs/)
- [OpenCode Models Configuration](https://opencode.ai/docs/models/)
- [OpenCode Providers](https://opencode.ai/docs/providers/)
- [OpenCode Agents](https://opencode.ai/docs/agents/)
- [OpenCode Tools](https://opencode.ai/docs/tools/)
- [OpenCode Rules & Instructions](https://opencode.ai/docs/rules/)
- [OpenCode Configuration Reference](https://opencode.ai/docs/config/)
- [OpenCode MCP Servers](https://opencode.ai/docs/mcp-servers/)
- [OpenCode Context Management & Compaction (DeepWiki)](https://deepwiki.com/anomalyco/opencode/3.8-context-management-and-compaction)

### OpenCode Known Issues (Premium Requests)
- [Subagent calls consume premium requests unexpectedly (Issue #8030)](https://github.com/anomalyco/opencode/issues/8030)
- [Synthetic user messages burn premium requests (Issue #8700)](https://github.com/anomalyco/opencode/issues/8700)
- [Excessive retry backoff on quota exceeded (Issue #13591)](https://github.com/anomalyco/opencode/issues/13591)
- [Non-premium models incorrectly consuming premium (Issue #6816)](https://github.com/anomalyco/opencode/issues/6816)

### OpenCode Memory Plugins
- [opencode-agent-memory — Persistent Memory Blocks (GitHub)](https://github.com/joshuadavidthomas/opencode-agent-memory)
- [opencode-supermemory — Cloud-Backed Semantic Memory (GitHub)](https://github.com/supermemoryai/opencode-supermemory)

### GitHub Copilot
- [GitHub Copilot Supported Models](https://docs.github.com/en/copilot/reference/ai-models/supported-models)
- [GitHub Copilot Premium Requests & Billing](https://docs.github.com/en/billing/concepts/product-billing/github-copilot-premium-requests)
- [GitHub Copilot Plans & Pricing](https://github.com/features/copilot/plans)
- [GitHub Copilot Now Supports OpenCode (Changelog, Jan 2026)](https://github.blog/changelog/2026-01-16-github-copilot-now-supports-opencode/)
- [Claude Sonnet 4.6 GA in Copilot (Changelog, Feb 2026)](https://github.blog/changelog/2026-02-17-claude-sonnet-4-6-is-now-generally-available-in-github-copilot/)
- [GPT-5.3-Codex in Copilot (Changelog, Feb 2026)](https://github.blog/changelog/2026-02-25-gpt-5-3-codex-is-now-available-in-github-com-github-mobile-and-visual-studio/)

### Claude Code
- [Claude Code Memory Documentation](https://code.claude.com/docs/en/memory)
- [Claude Code Auto Memory & PreCompact Hooks](https://yuanchang.org/en/posts/claude-code-auto-memory-and-hooks/)
- [Claude Code Session Memory: Cross-Session Context](https://claudefa.st/blog/guide/mechanics/session-memory)
- [Anthropic Blocks Third-Party Claude Subscription Use (Jan 2026)](https://news.ycombinator.com/item?id=46549823)

### Model Information
- [GPT-5.3-Codex Announcement (OpenAI)](https://openai.com/index/introducing-gpt-5-3-codex/)
- [GPT-5.3-Codex Pricing & Benchmarks](https://llm-stats.com/models/gpt-5.3-codex)

---

*Prepared for the OpenCode company trial. Configuration files and setup scripts in the `opencode/` directory.*

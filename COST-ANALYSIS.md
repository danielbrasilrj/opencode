# Cost Analysis: OpenCode (Copilot) vs Claude Code (API)

## Current Setup — Claude Code with Anthropic API

### Estimated Monthly Usage (Single Developer)
| Activity | Tokens/day | Monthly tokens | Model | Cost/1M tokens | Monthly cost |
|----------|-----------|---------------|-------|---------------|-------------|
| Coding (primary) | ~50K input, ~20K output | 1.5M in, 600K out | Opus 4.6 | $15 in, $75 out | $22.50 + $45.00 |
| Quick tasks | ~20K input, ~10K output | 600K in, 300K out | Opus 4.6 | $15 in, $75 out | $9.00 + $22.50 |
| Exploration | ~30K input, ~5K output | 900K in, 150K out | Opus 4.6 | $15 in, $75 out | $13.50 + $11.25 |

**Estimated Claude Code API cost: ~$120-200/month per developer**

*(Varies heavily with usage intensity. Heavy coding days can exceed $20/day.)*

---

## Proposed Setup — OpenCode with GitHub Copilot Business

### What's Included

| Item | Cost | Notes |
|------|------|-------|
| GitHub Copilot Business | $19/user/month | Company already pays |
| OpenCode CLI | Free | Open-source |
| GPT-4.1 (`@quick`) | Free — unlimited | 0x multiplier |
| GPT-5 mini | Free — unlimited | 0x multiplier |
| 300 premium requests/month | Included | Sonnet, Codex, Opus, Haiku |
| Overflow (safety net) | $0.04/request | Enabled by admin — developers don't need to think about this |
| **Additional API keys** | **$0** | No Anthropic or OpenAI API needed |

### Premium Request Budget (300 included/month)
| Agent | Model | Multiplier | Allocated | Monthly uses |
|-------|-------|-----------|-----------|-------------|
| **build (default)** | **Sonnet 4.6** | **1x** | **~180 requests** | **180 uses** |
| quick | GPT-4.1 | 0x | Unlimited | Unlimited |
| explore | Haiku 4.5 | 0.25x | ~10 requests | ~40 uses |
| codex | GPT-5.3-Codex | 1x | ~30 requests | 30 uses |
| plan | Sonnet 4.6 | 1x | ~15 requests | 15 uses |
| review | Sonnet 4.6 | 1x | ~30 requests | 30 uses |
| architect | Opus 4.6 | 3x | ~15 requests | ~5 uses |
| **Total** | | | **~280/300** | |

**Key:** Use `@quick` (GPT-4.1, FREE) for running tests, git commands, simple edits.
This preserves premium budget for Sonnet 4.6 where quality matters.

---

## What Happens at 300 Requests

### For Developers — You're Never Blocked

The company has enabled paid overflow as a safety net. If you exceed 300 premium requests:
- **Premium agents keep working** — overflow at $0.04/request kicks in automatically
- **No action needed from the developer** — just keep coding
- **`@quick` is always free** regardless of premium status

If you want to conserve, switch to `@quick` (GPT-4.1) — lower quality but fully functional and free.

### How to Know When You're Running Low

OpenCode does **not** show an in-TUI usage counter. Signs that premium is exhausted (if overflow is not enabled):
- Error message: `"You have exceeded your premium request allowance"`
- Sudden quality drop (GPT-4.1 auto-fallback)
- Retry loop with long wait time — switch to `@quick` manually if you see this

**To check usage proactively:** GitHub → Settings → Copilot → Usage dashboard.
Admin budget alerts at 75% and 90% trigger GitHub notifications.

### Known Issue — Premium Request Bugs

OpenCode has reported bugs where subagent calls and synthetic messages can consume premium requests unexpectedly. Mitigations:
- Start new sessions often rather than running very long sessions
- Monitor the usage dashboard weekly
- Report unexpected consumption spikes to the trial team

---

## Cost Comparison

### Per Developer

| Metric | Claude Code (Opus API) | OpenCode (this setup) |
|--------|----------------------|----------------------|
| Monthly extra cost | $120-200 | **$0** (overflow safety net available) |
| Annual extra cost | $1,440-2,400 | **$0** (overflow safety net available) |
| Cost predictability | Variable (token-based) | Fixed (subscription + capped overflow) |

### 10-Person Team (Annual)

| Metric | Claude Code | OpenCode | Savings |
|--------|-----------|----------|---------|
| LLM API cost | $18,000/yr | **$0/yr** | **$18,000/yr** |
| Copilot Business | (separate) | $2,280/yr | Already paid |
| **Net additional LLM cost** | **$18,000/yr** | **$0/yr** | **100% reduction** |

---

## Quality Trade-offs

| Aspect | Claude Code (Opus) | OpenCode (Mixed Models) |
|--------|-------------------|------------------------|
| Reasoning depth | Excellent (Opus) | Good (Sonnet 4.6), Excellent via `@architect` |
| Code generation | Excellent | Good-Excellent (Sonnet + Codex 5.3) |
| Simple tasks | Overkill (Opus for simple) | Right-sized (GPT-4.1, free) |
| Context window | 200K | Varies by model |
| Agentic capability | Best-in-class | Good (multi-agent routing) |
| TDD enforcement | Skill system | Skill system (ported) |
| Budget exhaustion risk | None (pay-per-token) | Mitigated — overflow safety net + `@quick` fallback |

### Honest Assessment
- **Planning/architecture**: Sonnet 4.6 is ~90% of Opus quality — minimal loss
- **Code generation**: GPT-5.3-Codex is competitive with Opus for pure coding
- **Simple tasks**: GPT-4.1 (free `@quick` agent) handles tests/bash/formatting perfectly
- **Code review**: Sonnet 4.6 is excellent for this — arguably better cost/quality ratio
- **Deep reasoning**: Opus via `@architect` available for complex problems (3x cost, use sparingly)
- **Budget exhaustion**: Overflow safety net + `@quick` fallback ensures developers are never blocked
- **Overall**: ~85-90% of Claude Code quality at $0 additional cost

---

## Recommendation for Company Trial

### Phase 1: Trial (1 month, 1-3 developers)
- **Admin:** Enable overflow with cap ($20-40/month per developer) as safety net
- **Admin:** Enable budget alerts at 75% and 90%
- Use proposed setup as-is
- Track premium request usage weekly
- Document quality differences noticed
- Compare delivery speed vs Claude Code

### Phase 2: Evaluation
- If 300 premium/month sufficient → overflow rarely triggered, validate setup works
- If developers regularly hitting 300 → optimize routing habits or adjust overflow cap
- If quality gaps found → identify which tasks need premium models most
- Track: did any developer get blocked? How often was `@quick` fallback used?

### Phase 3: Rollout
- Standardize `opencode.json` config across team
- Share AGENTS.md as team template
- Add company-specific skills to `.opencode/skills/`
- Monitor usage via GitHub Copilot admin dashboard
- Adjust overflow cap based on trial data

---

## Key Metrics to Track During Trial

1. **Premium requests used/month** — target: stay within 300 (overflow as safety net)
2. **Overflow events/month** — how often did developers exceed 300?
3. **Premium exhaustion bugs** — any unexpected consumption from known OpenCode issues?
4. **Tasks completed per day** — compare with Claude Code baseline
5. **Test coverage maintained** — should stay at thresholds
6. **Quality issues in PR reviews** — any increase?
7. **Developer satisfaction** — subjective but important
8. **Time-to-feature** — rough comparison with previous workflow

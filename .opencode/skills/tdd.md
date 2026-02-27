# TDD Skill — ALWAYS LOAD BEFORE WRITING CODE

## Philosophy
Tests verify behavior through public interfaces, not implementation details.
A test that breaks when you refactor internals (without changing behavior) is a BAD test.

## Anti-Pattern: Horizontal Slicing
NEVER write all tests first, then all code. This produces shallow, brittle tests.
Always use **vertical slices** (tracer bullets): one test → one implementation → repeat.

## Workflow

### 1. Planning Phase
- Confirm the interface (function signature, API contract, component props)
- List behaviors to test (happy path, edge cases, error cases)
- Prioritize: start with the simplest meaningful behavior
- Get approval before coding (if task is non-trivial)

### 2. Tracer Bullet (First Slice)
- Write ONE failing test for the simplest behavior
- Run it — verify it FAILS (RED)
- Write MINIMAL code to make it pass (GREEN)
- Run it — verify it PASSES
- Commit checkpoint (if appropriate)

### 3. Incremental Loop (Remaining Behaviors)
For each behavior in priority order:
- Write ONE failing test (RED)
- Verify it fails for the RIGHT reason
- Write minimal code to pass (GREEN)
- Verify ALL tests still pass
- Refactor if duplication or complexity warrants it

### 4. Refactor Phase
- Extract duplication only when it's proven (3+ occurrences)
- Deepen modules: simple interface, rich implementation
- Run ALL tests after each refactor step

## Per-Cycle Checklist
- [ ] Test describes BEHAVIOR, not implementation
- [ ] Test uses PUBLIC interface only
- [ ] Test would SURVIVE a refactor of internals
- [ ] Code is MINIMAL — no speculation, no "while I'm here"
- [ ] No horizontal slicing — each cycle is one vertical slice

## Bug Fix Protocol
1. Write a failing test that reproduces the bug
2. Verify it FAILS
3. Fix the bug with minimal code change
4. Verify the test PASSES
5. Verify ALL other tests still pass
6. Never commit a fix without the regression test

# Code Review Skill — 8-Pillar Checklist

Use this as the quality gate for every deliverable. Minimum: run all 8 pillars.

## Pillars

### 1. Correctness
- Edge cases handled (null, empty, boundary values)
- Error paths tested and graceful
- Async operations: proper await, error handling, cleanup
- No off-by-one errors, no silent failures

### 2. Code Style
- Naming: descriptive, consistent with codebase conventions
- No dead code, no commented-out code
- Single-purpose functions (< 30 lines ideal)
- Consistent formatting (auto-formatter handles this)

### 3. Security
- No hardcoded secrets or API keys
- User input validated at system boundaries
- Parameterized queries (use ORM — don't bypass with raw SQL)
- Auth checks on protected endpoints
- No PII in logs

### 4. Performance
- No N+1 queries (use relations/joins/eager loading)
- Pagination on list endpoints
- Lazy loading for heavy components
- No unnecessary re-renders (memoization where proven needed)
- Assets: CDN, proper sizing, caching headers

### 5. Accessibility
- Keyboard navigation works
- Images have alt text / accessibility labels
- Color is not the sole indicator
- Touch targets >= 44x44 (iOS) / 48x48 (Android)
- Screen reader tested (VoiceOver / TalkBack)

### 6. Maintainability
- Self-documenting code (comments only for WHY, not WHAT)
- Named constants for magic numbers
- No premature abstractions
- Dependencies justified and minimal
- Complex logic has comments explaining intent

### 7. Testing
- New logic has tests (unit at minimum)
- Happy path + error cases covered
- Mocks are realistic (not overly simplified)
- Tests are independent (no shared mutable state)
- Coverage thresholds met

### 8. Architecture
- Follows existing patterns (check similar files first)
- No circular dependencies
- Separation of concerns (controller/service/repository or equivalent)
- Aligned with domain-intelligence skill decisions
- Changes are backwards-compatible or migration provided

## Feedback Format
- **BLOCKER**: Must fix before merge
- **SUGGESTION**: Improvement, not blocking
- **QUESTION**: Needs clarification
- **PRAISE**: Good pattern worth highlighting

# Testing Strategy Skill

## Test Pyramid
- **70% Unit** (Jest / Vitest) — fast, isolated, mock external dependencies
- **20% Integration** (Supertest / HTTP client + test DB) — real database, real HTTP
- **10% E2E** (Playwright / Cypress / Maestro) — full user flows

## Framework Selection

> Customize for your project. Examples:
> - **API unit/integration**: Jest + Supertest + test database (TestContainers or in-memory)
> - **Frontend unit**: Jest + Testing Library (React / React Native)
> - **Frontend E2E**: Playwright (web), Maestro (mobile)
> - **API mocking**: MSW (Mock Service Worker)
> - **Load testing**: k6 / Artillery

## Coverage Thresholds

> Set your project's targets. Example:
> - Statements: 80%, Branches: 75%, Functions: 80%, Lines: 80%
> - Adjust per module: critical paths higher, utilities lower

## Risk-Based Testing Matrix
- **High impact + high change** = unit + integration + E2E
- **High impact + low change** = unit + integration
- **Low impact + high change** = unit tests
- **Low impact + low change** = minimal / skip

## Testing Patterns

### AAA Pattern (Arrange-Act-Assert)
```typescript
it('should return resource by id', async () => {
  // Arrange
  const resource = await createTestResource({ name: 'Test' });

  // Act
  const result = await service.findById(resource.id);

  // Assert
  expect(result.name).toBe('Test');
});
```

### Mocking Rules
- Mock at boundaries (HTTP, database, external APIs)
- Never mock internals (private methods, implementation details)
- Prefer dependency injection over module-level mocking
- Reset mocks between tests (`jest.clearAllMocks()` or equivalent)

### Frontend-Specific
> Customize for your framework. Examples:
> - Use Testing Library (test behavior, not structure)
> - Wrap renders with providers (`renderWithProviders()`)
> - Test user interactions, not component internals

### Backend-Specific
> Customize for your framework. Examples:
> - Use real database for integration tests (TestContainers or similar)
> - Test DTOs and validation independently
> - Test auth guards and middleware in isolation

## CI Integration
1. Unit tests run first (fast feedback)
2. Integration tests second
3. E2E tests last (slowest)
4. Coverage check — fail the build if below thresholds

# Project Memory

> This file is loaded into every OpenCode session via the `instructions` config.
> Seed it with your project's accumulated knowledge — gotchas, patterns,
> infrastructure details, conventions.
>
> If migrating from Claude Code, copy your existing memory files:
>   ~/.claude/projects/<project>/memory/MEMORY.md → here
>
> If starting fresh, populate as you discover patterns during development.
> The opencode-agent-memory plugin can also update this automatically.

## Key Patterns
> Examples:
> - Build order: shared package first, then API, then mobile
> - ORM entity props need specific decorators/flags
> - Test setup requires specific mock ordering
> - Framework-specific import conventions

## Architecture Notes
> Examples:
> - Auth flow: screens, guards, token management
> - Database entities and relationships
> - API URL configuration strategy

## Infrastructure
> Examples:
> - Production API URL, database host
> - CDN location, upload scripts
> - Deploy commands, seed commands
> - Environment variable conventions

## Known Gotchas
> Examples:
> - Platform-specific rendering bugs
> - ORM/framework quirks
> - CI/CD edge cases
> - Library version incompatibilities

## Coverage Thresholds
> Document your coverage targets here so the AI enforces them.

# Domain Intelligence — Stack Decisions & Approved Patterns

Read this skill before making any technology recommendation or architectural decision.

> **Customize this file** for your project. Replace the examples below
> with your actual stack, libraries, and conventions.

## Platform
> Example:
> - Mobile: React Native via Expo
> - Backend: NestJS / Express / Django / Rails
> - Database: PostgreSQL / MySQL / MongoDB
> - Hosting: Railway / AWS / Vercel / Fly.io
> - CDN: Cloudflare / CloudFront / Fastly

## Approved Libraries

### Frontend / Mobile
> List your approved UI, navigation, state, animation, storage libraries.
> Example:
> - Navigation: @react-navigation/native
> - Data fetching: @tanstack/react-query
> - Storage: expo-secure-store (sensitive), async-storage (general)

### Backend
> List your approved framework, ORM, auth, validation, testing libraries.
> Example:
> - Framework: @nestjs/common
> - ORM: typeorm / prisma / drizzle
> - Auth: @nestjs/jwt, @nestjs/passport
> - Validation: class-validator, class-transformer
> - Testing: jest, supertest

### Shared
> What goes in the shared package and how it's built.

## Forbidden Patterns
> List patterns that are NOT allowed in this project. Examples:
> - No Redux — use [preferred state management]
> - No Axios — use built-in fetch or [preferred HTTP client]
> - No Moment.js — use date-fns or Temporal
> - No raw SQL — use ORM query builder
> - No inline styles — use theme tokens
> - No `any` type — use `unknown` and narrow
> - No barrel exports in large modules

## API Conventions
> RESTful vs GraphQL, versioning strategy, DTO patterns,
> auth guards, validation pipes, response formatting.

## Database Conventions
> Entity patterns, migration strategy, CLI commands,
> seeding approach, production vs dev configuration.

## Deployment Rules
> Auto-deploy triggers, environments, health checks,
> rollback procedures, OTA vs native build criteria.

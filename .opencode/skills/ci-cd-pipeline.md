# CI/CD Pipeline Skill

> **Customize this file** for your project's actual workflows.
> Replace the examples below with your CI/CD architecture.

## Pipeline Architecture

> Document your GitHub Actions / GitLab CI / CircleCI workflows here.
> Example structure:
>
> ```
> PR → ci.yml (lint + test + coverage)
>      validate.yml (imports + breaking changes check)
>
> main push → deploy-api.yml (test → deploy → smoke test)
>             deploy-mobile.yml (test → OTA update)
>             deploy-web.yml (build → deploy)
> ```

## Workflows

> List each workflow file with:
> - Trigger conditions (PR, push, manual)
> - What it runs (lint, test, build, deploy)
> - Required secrets
> - Success/failure notifications

## Safety Checks

> Document your pipeline safety mechanisms:
> - Migration safety scanning (detect destructive DDL)
> - Import validation (detect broken imports/types)
> - Native change detection (block OTA if native config changed)
> - Coverage gates (fail if below thresholds)
> - Smoke tests (health check endpoints after deploy)

## Required Secrets

> List all CI/CD secrets and what they're for:
> - `DEPLOY_TOKEN` — deployment platform auth
> - `NOTIFICATION_TOKEN` — deploy notifications
> - etc.

## Environment Strategy

> How branches map to environments:
> - `feature/*` → PR checks only
> - `develop` → auto-deploy to staging
> - `main` → auto-deploy to production
> - Native builds → manual trigger or config change detection

## Key Gotchas

> Known CI/CD quirks and workarounds:
> - Environment variables that only work at build time vs runtime
> - Platform-specific runner requirements
> - Docker/container requirements for local testing

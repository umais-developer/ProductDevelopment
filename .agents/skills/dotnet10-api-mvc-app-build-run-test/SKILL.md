---
name: dotnet10-api-mvc-app-build-run-test
description: Build/run/test-only mode for an existing .NET 10 API + MVC app. No code changes. Use after the orchestrator routes to "build/run/test" or when the user says "build and run".
---

# .NET 10 API + MVC Build/Run/Test Skill

This skill is broken into stage files for clarity.

## Stages

- [Rules](stages/01-rules.md)
- [Steps](stages/02-steps.md)
- [UI quality gate](stages/03-ui-quality-gate.md)
- [UI smoke tests](stages/04-ui-smoke-tests.md)
- [Required artifacts](stages/05-required-artifacts.md)
- [Logging format](stages/06-logging.md)

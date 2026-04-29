---
name: dotnet10-api-mvc-app-scaffold
description: Scaffold a complete, runnable .NET 10 solution with a separated Web API and MVC UI. Use after the orchestrator routes to "scaffold". Performs prerequisite checks, scaffolding, and initial smoke tests.
---

# .NET 10 API + MVC Scaffold Skill

This skill is broken into stage files for clarity.

## Stages

- [Prerequisites](stages/01-prerequisites.md)
- [Solution and project naming](stages/01b-solution-naming.md)
- [Output location rules](stages/02-output-location-rules.md)
- [Required artifacts](stages/03-required-artifacts.md)
- [Build/run and tests loop](stages/04-build-run-tests-loop.md)
- [Architecture quality gate](stages/05-architecture-quality-gate.md)
- [Sentinel requirement](stages/06-sentinel.md)

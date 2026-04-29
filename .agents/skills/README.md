# Skills Overview

This repo includes a small skill suite for building or evolving a .NET 10 solution that separates a Web API and an MVC/SPA host. The skills are staged and work together: a single orchestrator chooses the right subskill, and each subskill follows a consistent set of gates and required artifacts.

## What is included

- dotnet10-api-mvc-app: Orchestrator that inspects intent and routes to the correct subskill.
- dotnet10-api-mvc-app-architect: Reads PRD/requirements, generates USER_STORIES.md, and routes to scaffold or change.
- dotnet10-api-mvc-app-scaffold: Scaffolds a full solution and runs initial checks.
- dotnet10-api-mvc-app-change: Implements specific stories or changes with build/test loops.
- dotnet10-api-mvc-app-build-run-test: Build/run/test only, no code changes.

Each skill is broken into stage markdown files for clarity and repeatability.

## How to use

1. Start with the orchestrator skill: dotnet10-api-mvc-app.
2. Provide your intent clearly:
   - "Build and run" or "test" -> build/run/test skill.
   - "Make changes" or "implement story" -> change skill.
   - "Create new app" or "scaffold" -> scaffold skill.
   - "Here is a PRD" -> architect skill.
3. Follow the prompts and gates defined in the stages for the selected skill.
4. Review required artifacts and quality gates before finishing.

## Where to look

- Orchestrator entry: .agents/skills/dotnet10-api-mvc-app/SKILL.md
- Architect stages: .agents/skills/dotnet10-api-mvc-app-architect/stages/
- Scaffold stages: .agents/skills/dotnet10-api-mvc-app-scaffold/stages/
- Change stages: .agents/skills/dotnet10-api-mvc-app-change/stages/
- Build/run/test stages: .agents/skills/dotnet10-api-mvc-app-build-run-test/stages/

## Reasoning approach (high-level)

- Route first: The orchestrator narrows the task to one subskill to avoid mixing concerns.
- Stage-gated flow: Each subskill uses staged checks (intent, risks, quality gates) to keep work predictable.
- Artifact-driven: Deliverables like USER_STORIES.md, architecture reports, and sentinel files ensure traceability.
- Safety by default: Build/run/test-only mode prevents accidental code edits when the intent is execution-only.

## Notes

- The scaffold skill requires architecture quality gates and a sentinel file before completion.
- The change skill expects a test/build loop and quality checks before finishing.
- The architect skill stops to confirm assumptions before generating stories.

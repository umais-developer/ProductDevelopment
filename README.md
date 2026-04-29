# ProductDevelopment

This repository is a generic skill suite for orchestrating .NET 10 API + MVC/SPA workflows. It does not contain an application by default; it provides structured guidance, quality gates, and required artifacts for creating or modifying projects.

## Contents

- .agents/skills/: Skill suite for the .NET 10 API + MVC workflow.
- .dotnet10/: Generated artifacts from skill execution and quality gates.
- .github/hooks/: Optional quality gate hooks.
- sentinal file/: Sentinel marker used by skill verification hooks.

## Skills documentation

Start here for how the skill suite is organized and used:

- .agents/skills/README.md

## How the skill suite is structured

The suite is organized around an orchestrator and specialized subskills:

- Orchestrator: routes the user to the right flow based on intent.
- Architect: turns PRD or requirements into USER_STORIES.md and routes to next steps.
- Scaffold: generates a new solution and runs required checks.
- Change: implements a story or targeted updates with quality gates.
- Build/Run/Test: execution-only flow with no code changes.

## Skill architecture overview

```mermaid
flowchart LR
	Intent[User intent] --> Orchestrator
	Orchestrator -->|PRD| Architect
	Orchestrator -->|New app| Scaffold
	Orchestrator -->|Change| Change
	Orchestrator -->|Build/Test| BuildRunTest
	Architect -->|Stories + route| Scaffold
	Architect -->|Stories + route| Change
	Scaffold --> Artifacts
	Change --> Artifacts
	BuildRunTest --> Artifacts
	Artifacts[.dotnet10/ artifacts + sentinel]
```

## Outputs and quality gates

- The suite produces structured artifacts under .dotnet10/ (intent, quality, route, architecture reports).
- The sentinel file is required for post-run verification hooks.
- Each flow has staged steps and quality gates defined in its stage files.

## Getting started (example flow)

1. Start with the orchestrator skill.
2. Provide your intent clearly (PRD, scaffold, change, or build/test).
3. Follow the staged prompts; confirm assumptions when asked.
4. Review the generated artifacts under .dotnet10/.

Example prompts you can use:

- "Here is a PRD. Please analyze and generate user stories."
- "Scaffold a new .NET 10 API + MVC app named Foo." 
- "Implement user story #3 from USER_STORIES.md."
- "Build and run the solution."

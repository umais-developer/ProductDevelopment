# Stage 3 — Assumptions and decisions

1. Load `prompts/requirements_assumptions.md` with the raw requirements and intent JSON.
2. Write JSON output to `.dotnet10/architect/assumptions.json`.
3. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/schema.ps1 assumptions .dotnet10/architect/assumptions.json`

If assumptions or questions are present, ask the user the questions, append answers to `.dotnet10/architect/requirements.md`, then rerun Stage 1.

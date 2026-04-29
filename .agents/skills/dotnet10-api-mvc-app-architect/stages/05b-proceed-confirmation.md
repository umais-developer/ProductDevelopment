# Stage 3b — Proceed confirmation

1. Load `prompts/proceed_confirmation.md` with the requirements, intent JSON, and quality JSON.
2. Write JSON output to `.dotnet10/architect/confirmation.json`.
3. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/schema.ps1 confirmation .dotnet10/architect/confirmation.json`

If needs_confirmation is true, ask the user the question. If the answer is no, stop. If yes, continue to Stage 4.

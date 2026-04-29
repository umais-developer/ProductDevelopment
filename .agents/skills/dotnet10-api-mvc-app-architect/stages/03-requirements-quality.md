# Stage 1b — Requirements quality screen

1. Load `prompts/requirements_quality.md` with the raw requirements and intent JSON.
2. Write JSON output to `.dotnet10/architect/quality.json`.
3. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/quality.ps1 .dotnet10/architect/quality.json`

If the script exits non-zero, ask the minimum questions from `needs_user_input`, update `.dotnet10/architect/requirements.md`, then rerun Stage 1.

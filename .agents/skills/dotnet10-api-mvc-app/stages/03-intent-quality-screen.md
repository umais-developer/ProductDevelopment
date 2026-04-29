# Stage 1b — Intent quality screen

1. Load `prompts/quality_screen.md`.
2. Run it with the intent JSON and raw request.
3. Write JSON output to `.dotnet10/quality.json`.
4. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app/verify/quality.ps1 .dotnet10/quality.json`

If the script exits non-zero, halt and report the error to the user.

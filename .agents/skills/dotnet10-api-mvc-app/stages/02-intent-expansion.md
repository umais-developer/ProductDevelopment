# Stage 1 — Intent expansion

1. Load `prompts/intent_expansion.md`.
2. Run it with the user request.
3. Write JSON output to `.dotnet10/intent.json`.
4. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app/verify/schema.ps1 intent .dotnet10/intent.json`

If the script exits non-zero, halt and report the error to the user.

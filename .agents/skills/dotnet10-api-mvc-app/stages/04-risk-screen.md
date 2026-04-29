# Stage 2 — Risk screen

1. Load `prompts/risk_screen.md`.
2. Run it with the intent JSON.
3. Write JSON output to `.dotnet10/screen.json`.
4. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app/verify/screen.ps1 .dotnet10/screen.json`

If the script exits non-zero, halt and report the error to the user.

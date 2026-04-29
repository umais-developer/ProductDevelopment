# Stage 2 — Risk screen

1. Load `prompts/requirements_risk_screen.md` with the intent JSON.
2. Write JSON output to `.dotnet10/architect/screen.json`.
3. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/screen.ps1 .dotnet10/architect/screen.json`

If the script exits non-zero, explain the reason and ask the minimum questions needed to confirm whether to proceed with a .NET 10 API + MVC solution, then update `.dotnet10/architect/requirements.md` and rerun Stage 1.

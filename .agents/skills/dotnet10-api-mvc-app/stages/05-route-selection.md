# Stage 3 — Route selection

1. Load `prompts/route_selection.md`.
2. Run it with the intent JSON.
3. Write JSON output to `.dotnet10/route.json`.
4. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app/verify/schema.ps1 route .dotnet10/route.json`

If the script exits non-zero, halt and report the error to the user.

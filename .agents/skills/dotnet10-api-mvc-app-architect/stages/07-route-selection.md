# Stage 5 — Route selection

1. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/workspace.ps1 .dotnet10/architect/workspace.json`

2. Load `prompts/route_selection.md` with the intent JSON and workspace JSON.
3. Write JSON output to `.dotnet10/architect/route.json`.
4. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/schema.ps1 route .dotnet10/architect/route.json`

If the script exits non-zero, halt and report the error to the user.

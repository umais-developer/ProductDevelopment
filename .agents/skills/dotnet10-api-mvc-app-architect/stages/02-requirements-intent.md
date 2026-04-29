# Stage 1 — Requirements intent

1. If the user provided a file path, read its contents. Otherwise ask for pasted requirements text.
2. Save the raw requirements to `.dotnet10/architect/requirements.md`.
3. Load `prompts/requirements_intent.md` with the raw requirements.
4. Write JSON output to `.dotnet10/architect/intent.json`.
5. Run:

	`pwsh .agents/skills/dotnet10-api-mvc-app-architect/verify/schema.ps1 intent .dotnet10/architect/intent.json`

If the script exits non-zero, halt and report the error to the user.

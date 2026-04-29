# Architecture quality gate (post-scaffold)

1. Run static checks and write results to `.dotnet10/architecture_static.json`:

  `pwsh .agents/skills/dotnet10-api-mvc-app/verify/architecture_static.ps1 .dotnet10/architecture_static.json`

2. Load `prompts/architecture_quality.md` and run it with:
  - the raw request
  - `.dotnet10/architecture_static.json`
3. Write JSON output to `.dotnet10/architecture_quality.json`.
4. Run:

  `pwsh .agents/skills/dotnet10-api-mvc-app/verify/architecture_quality.ps1 .dotnet10/architecture_quality.json`

If any step fails, loop with fixes (auto-fix when possible, otherwise ask the user) until checks pass or the user ends the process.

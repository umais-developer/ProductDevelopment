# Stage 4 — Workspace verification

Run:

`pwsh .agents/skills/dotnet10-api-mvc-app/verify/workspace.ps1 .dotnet10/route.json`

If the script exits non-zero, halt and report the error to the user.

Auto reroute rule:
- If workspace verification fails due to missing solution/src or missing required projects, re-run routing with action set to `scaffold` and proceed with the scaffold subskill after quality checks pass.

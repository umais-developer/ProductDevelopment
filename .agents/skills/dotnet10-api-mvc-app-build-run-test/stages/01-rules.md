# Rules

- Do not modify code.
- If an instance is running, stop it, then rebuild and rerun.
- When updating artifacts, include a timestamp (local date/time) for the run.
- After UI smoke tests, stop the running app and return control (no long-running process left).
- Always report test results with a clear status (Passed/Failed).
- Log every step with a timestamp in `.dotnet10/test.log` (append-only).
- If any step fails, stop and ask the user to address it, then rerun after they confirm the fix.
- This skill can be invoked independently without the orchestrator.
- At the end of the skill, write a sentinel JSON file under `/sentinal file/` with `skillName` and `timestampUtc` so PostToolUse hooks run deterministically.

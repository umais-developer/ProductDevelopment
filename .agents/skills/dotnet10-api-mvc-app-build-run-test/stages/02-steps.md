# Steps

1. Stop running API/Web processes if present.
2. Run `dotnet build`.
3. Run `dotnet test`.
4. Report test results with status:
   - If failed: stop, tell the user to look into the issue and fix it, and halt.
   - If passed: continue.
5. Start the app (`run-local.ps1` or equivalent).
6. Use default UI test credentials unless the user provides alternatives:
   - Email: `testuser@example.com`
   - Password: `Password123!`
7. If the user does not exist, register first; otherwise log in.
8. Open the app in the browser and run the UI smoke tests as requested.
9. Stop the running app after smoke tests complete.

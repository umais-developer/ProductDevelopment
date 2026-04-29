# Build/run and tests loop

- Before building, ensure no running app instances are locking outputs (stop API/Web if running).
- Run `dotnet build`, run tests, start API and Web apps, and iterate on failures until all pass.
- Confirm the UI flow end-to-end for the story (register/login/dashboard for auth).

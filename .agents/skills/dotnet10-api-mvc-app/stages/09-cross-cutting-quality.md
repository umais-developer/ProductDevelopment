# Cross-cutting quality expectations

- If a change affects the UI, require a visual quality gate: Playwright screenshots of key pages, model review against a checklist, and a brief remediation loop for any regressions.
- UI should minimize unnecessary clicks and present a polished Bootstrap theme (Bootswatch allowed; select a theme explicitly).
- Add imagery where it improves comprehension or visual impact (hero/feature sections), but avoid decorative clutter.
- Enforce SOLID and layering rules during change implementations; record any exceptions explicitly.
- If a Web API is used, Swagger UI is mandatory.
- Always include a README that tells the user how to run the app.
- Once started, complete all user stories in scope, even if done in phases, and run UI tests between phases.
- For UI work, verify font and background contrast for accessibility; do not allow low-contrast text.
- Ask the user for color preferences, theme direction, and whether they have a logo before proposing new UI directions.
- Do not invent a brand identity unless the user explicitly requests it.
- At the end of the skill, write a sentinel JSON file under `/sentinal file/` with `skillName` and `timestampUtc` so PostToolUse hooks run deterministically.

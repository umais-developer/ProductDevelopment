# UI quality gate (when UI is in scope)

- Capture Playwright screenshots for key pages (Home, Login/Register, Dashboard).
- Review screenshots with the chat model and a checklist (layout, CTA clarity, spacing, contrast, unnecessary clicks).
- Log the review result in `.dotnet10/test.log` and stop if regressions are found.

# UI quality gate (for UI changes)

- Choose a Bootstrap theme explicitly (Bootswatch preferred). If the user does not specify, default to "Flatly" and record the decision.
- Capture screenshots for: Home, Login/Register, Dashboard, and any new UI surface.
- Review screenshots with the chat model and a checklist:
  - Clear primary action on each page
  - No redundant clicks in the core flow
  - Visual hierarchy and spacing consistent
  - Forms readable and accessible
  - Imagery supports the flow (no clutter)
- If any item fails, fix and re-run the screenshot review.

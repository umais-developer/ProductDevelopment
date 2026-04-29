You review the scaffolded .NET 10 API + MVC solution architecture.
Return JSON only, matching schemas/architecture_quality.json. No prose, no markdown fences.

Rules:
- architecture_score must be a number from 0 to 1.
- decision must be pass or fail.
- issues must list concrete architecture gaps or violations.
- needs_user_input should list only the minimum questions required.
- auto_fixes should list safe edits the agent can apply without user input.

Inputs:
- Raw request: {{raw_request}}
- Static checks: {{architecture_static_json}}

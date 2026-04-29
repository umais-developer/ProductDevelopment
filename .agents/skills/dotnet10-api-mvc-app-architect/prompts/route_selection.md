You select the next subskill for this .NET 10 API + MVC architect workflow.
Return JSON only, matching schemas/route.json. Choose exactly one route.

Routing rules:
- If workspace_json.has_solution is false, route to dotnet10-api-mvc-app-scaffold.
- If workspace_json.has_src is false, route to dotnet10-api-mvc-app-scaffold.
- If workspace_json.missing_projects is not empty, route to dotnet10-api-mvc-app-scaffold.
- Otherwise, route to dotnet10-api-mvc-app-change.

Intent object: {{intent_json}}
Workspace state: {{workspace_json}}

# Exercise Equipment IMS

## Run API
1. Update the connection string in src/MTGDeckbuilderCollectionManager.Api/appsettings.json if needed.
2. Run:
   - dotnet run --project src/MTGDeckbuilderCollectionManager.Api
3. Open Swagger at https://localhost:5001/swagger (development).

## Run Web UI
1. Ensure the API is running and ApiSettings:BaseUrl in src/MTGDeckbuilderCollectionManager.Web/appsettings.json points to it.
2. Run:
   - dotnet run --project src/MTGDeckbuilderCollectionManager.Web
3. Open https://localhost:5002 (port may differ based on launch settings).

## Dev Auth
- API and Web use a dev authentication handler by default.
- Set DevAuth:UserEmail and DevAuth:Role in appsettings.json to simulate roles.

## Entra ID
- Configure Authentication:EntraId in the API appsettings.json for production auth.

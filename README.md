# ProductDevelopment

This repository contains the Break Room Inventory & Request Management System (BRIMS) implementation along with the .agents skill suite used to guide scaffold/change/build workflows.

## Contents

- breakroom-ims-prd.md: Product requirements document for BRIMS.
- .agents/skills/: Skill suite for the .NET 10 API + MVC workflow.
- .dotnet10/: Generated artifacts from skill execution and quality gates.
- src/: Application source (API, Web host, Domain, Contracts, ApiClient).
- sentinal file/: Sentinel marker used by skill verification hooks.

## Skills documentation

If you are using the skill suite, start here:

- .agents/skills/README.md

## Quick context

- The skill orchestrator routes tasks to architect/scaffold/change/build-run-test flows.
- The BRIMS app is a .NET 10 API with a SPA host; SQLite is used for local dev.
- Requirements are captured in breakroom-ims-prd.md.

## Setup and run

Prereqs:

- .NET SDK 10.x

Build:

```sh
dotnet build Brims.slnx
```

Run the API (default: http://localhost:5143):

```sh
dotnet run --project src/Brims.Api
```

Run the Web host (default: http://localhost:5014):

```sh
dotnet run --project src/Brims.Web
```

In the SPA (Overview screen), set the API base to `http://localhost:5143` and sign in with a seeded dev user:

- admin@brims.local
- coordinator@brims.local
- manager@brims.local
- employee@brims.local

Password: `Password123!`

## Architecture overview

```mermaid
flowchart LR
	Web[Brims.Web SPA Host] -->|HTTP| Api[Brims.Api]
	Api --> Db[(SQLite dev DB)]
	Api --> Contracts[Brims.Contracts]
	Api --> Domain[Brims.Domain]
	Web --> ApiClient[Brims.ApiClient]
```

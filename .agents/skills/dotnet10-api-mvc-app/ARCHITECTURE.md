# Architecture

## Overview
- .NET 10 solution: Brims.slnx under repo root
- Projects: Brims.Api (Web API), Brims.Web (React SPA host), Brims.Domain, Brims.Contracts, Brims.ApiClient
- React SPA is served from Brims.Web/wwwroot and calls the API using JWTs
- EF Core with SQLite for local persistence

## Key Decisions
- Layered architecture: Domain entities -> API controllers -> React SPA
- Contracts project owns DTOs for API responses
- JWT auth for dev, Entra ID is feature-flagged for later enablement
- Ranked-choice tabulation delegated to a separate microservice (stubbed for v1)
- Swagger UI enabled for API in development

## Runtime Notes
- API connection string in appsettings.json (SQLite)
- Seeded dev users: employee@brims.local, coordinator@brims.local, manager@brims.local, admin@brims.local (Password123!)
- Web SPA reads API base URL from localStorage key brims_api_base

## Risks
- Ranked-choice microservice is stubbed; production integration needs wiring
- Entra ID integration not enabled in dev
- No rate limits configured for notification/voting integrations (future enhancement)

## Last Run
- 2026-04-29 00:00:00

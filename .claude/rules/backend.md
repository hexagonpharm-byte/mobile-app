---
paths:
  - "backend/**/*.cs"
  - "backend/**/*.csproj"
  - "backend/**/appsettings*.json"
---

# Backend rules (ASP.NET Core 10, EF Core 10, N-Tier)

## Layers and allowed references
- `AppName.Api` (Presentation): controllers, Program.cs, auth setup, OpenAPI. References Business. May reference DataAccess ONLY to register services in Program.cs.
- `AppName.Business` (BLL): services + interfaces, DTOs, validation, business rules. References DataAccess.
- `AppName.DataAccess` (DAL): entities, DbContext, entity configurations, repositories + interfaces, migrations. References nothing above it.
- `AppName.Tests`: xUnit tests for Business services (and API endpoints where useful).
- Controllers never touch DbContext or repositories. Controller -> service -> repository -> DbContext.

## Conventions
- Controllers are thin: validate input, call one service method, map the result to an HTTP response.
- Never return entities from controllers. Return DTOs. Request and response DTOs match `docs/SPEC.md` exactly (names, types, casing).
- All database calls are async (`ToListAsync`, `SaveChangesAsync`, ...) and take a `CancellationToken` where practical.
- Configure entities with `IEntityTypeConfiguration<T>` classes, not attributes scattered on entities.
- Use dependency injection for every service and repository (register as Scoped).
- Errors: use one consistent error shape (ProblemDetails). 400 for validation, 401/403 for auth, 404 for not found, 409 for conflicts. Never leak stack traces or exception messages to clients outside Development.
- Passwords are hashed (ASP.NET Core Identity's PasswordHasher or Identity itself). Never store plain text.
- JWT: signing key from User Secrets; validate issuer, audience, lifetime, and signing key. Protect endpoints with `[Authorize]` unless SPEC says they are public.
- Every new or changed entity -> new migration with a clear name (e.g. `AddOrdersTable`). Review the generated migration before applying it; tell the user what it will change in the database.
- OpenAPI + Scalar UI enabled in Development only.
- Add a unit test for each business rule in SPEC.

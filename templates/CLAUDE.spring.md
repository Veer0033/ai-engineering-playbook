# <Service name>

Spring Boot service in Kotlin. <What it does and who calls it, in one line.>

<!-- Under about 200 lines. Enforce secrets rules in .claude/settings.json (see templates/settings.example.json). -->

## Commands (the gate)

- Build and test: `./gradlew build`
- Tests only: `./gradlew test`
- Run locally: `./gradlew bootRun`
- Static analysis: `<your detekt / ktlint tasks>`

**Done means:** build and tests pass with no new warnings, the migration (if any) ran on a **copy** of the database, and
you started the service and called the changed endpoint, reporting the request and response you saw.

## Rules

- Versions come from the registry or the Spring documentation, never from memory. Say where you looked.
- Configuration and secrets come from environment variables or a secrets manager. Never put a secret in
  `application.yml`, a test, or a log line.
- **Database migrations that have shipped are never edited.** Add a new migration. Test it against a copy of real-shaped data.
- Do not expose JPA entities in API responses. Use separate request and response types.
- Transactions are opened in the service layer. Check the boundary whenever you add or move a method.
- Validate input at the controller boundary (`@Valid`) and use parameterized queries.
- Errors go through the central error handler and return a consistent shape. Do not leak stack traces or internal
  messages to the caller.
- Do not log personal data or credentials.
- Actuator and management endpoints stay restricted. Do not widen exposure to make a test pass.
- Keep the change to what was asked. List other findings at the end.

## Conventions

- Layers: controller -> service -> repository. Constructor injection only.
- Tests: unit tests for services, slice tests for controllers and repositories, and database tests against a real database
  in a container, not an in-memory substitute with different behavior.
- API changes are backward compatible unless the task says otherwise, and the OpenAPI document is updated.

## Known gotchas

- <YYYY-MM-DD: what goes wrong -> what to do instead.>
- <Examples to look for: lazy-loading outside a transaction; N+1 queries introduced by a convenient mapper; a test that passes
  on an in-memory database and fails on the real one.>

## Out of bounds

- Shipped migrations, generated code, `build/`.
- Security configuration and CI configuration, unless the task is about them.

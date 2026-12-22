# Code review checklist for AI-assisted changes

**Evidence: Practice**, with the items marked **(Observed)** each tied to a failure in the
[catalog](04-failure-catalog.md). Use the short form for small PRs and the full list for anything that touches security,
data or build configuration.

**Stance:** review the evidence, not the prose. A fluent PR description proves nothing. Ask what was run and what it
printed.

## Short form (every PR)

- [ ] The PR says whether AI was used, and for what.
- [ ] The gate commands and their results are in the PR, not just "tests pass".
- [ ] Someone ran the changed behavior, and the PR says what they saw.
- [ ] The diff does only what the title says. Behavior changes are listed separately.
- [ ] New or changed tests were seen to fail before the fix.
- [ ] No secrets, no new network destinations, no new dependencies you did not expect.
- [ ] The author can explain every file.

## Full list

### 1. Before reading code

- [ ] The task, the scope line and the gate are stated.
- [ ] The diff is small enough to review properly. If not, ask for it to be split.
- [ ] Mechanical changes (renames, formatting, upgrades) are in separate commits from behavior changes.

### 2. Does it actually work?

- [ ] There is evidence of running the real thing: launched the app, hit the endpoint, ran the migration on a copy
  **(Observed: [F01](04-failure-catalog.md#f01-green-build-dead-app))**.
- [ ] CI builds every shipped variant, not only debug **(Observed: [F07](04-failure-catalog.md#f07-the-variant-nobody-built))**.
- [ ] Shrinking, obfuscation or packaging steps were tried on a device if the change touches them.

### 3. Correctness traps common in generated code

- [ ] Calls to functions, flags or configuration options are checked against current documentation
  ([F08](04-failure-catalog.md#f08-invented-apis-and-options)).
- [ ] No deprecated APIs introduced; no warnings added.
- [ ] Exceptions are not swallowed, and `catch` blocks are no wider than they need to be.
- [ ] No test-only values, debug flags or hardcoded data in the production path.
- [ ] A refactor does not quietly change behavior: defaults, ordering, null handling, rounding, time zones
  **(Observed: [F09](04-failure-catalog.md#f09-behavior-change-outside-the-brief))**.
- [ ] Comments say why, not what, and match what the code does.

### 4. Dependencies and versions

- [ ] Every version came from the registry, with a source stated ([F02](04-failure-catalog.md#f02-versions-and-apis-from-memory)).
- [ ] Upgrades were done in steps, and any pin has a comment saying why and when to revisit
  **(Observed: [F05](04-failure-catalog.md#f05-newest-is-not-compatible))**.
- [ ] New dependencies are justified, maintained, and have an acceptable license.
- [ ] No pre-release versions in production code unless the PR says so and why.

### 5. Tests

- [ ] Tests assert behavior, not the implementation's own structure (mocks that mirror the code prove little).
- [ ] A regression test was run against the broken version and failed with the expected error
  **(Observed: [F03](04-failure-catalog.md#f03-coverage-that-cannot-see-the-failure))**.
- [ ] A failing new test was read before being "fixed": is the test wrong, or the product
  **(Observed: [F04](04-failure-catalog.md#f04-the-test-that-was-wrong))**?
- [ ] Nothing was deleted, skipped or loosened to make a test pass.

### 6. Security and privacy

- [ ] No secrets in code, config, tests, logs or screenshots **(Observed: [F06](04-failure-catalog.md#f06-secrets-in-source-and-logs))**.
- [ ] Logging does not include credentials, tokens or personal data; sensitive headers are redacted.
- [ ] Network configuration did not get looser (cleartext traffic, certificate checks, CORS, open endpoints).
- [ ] Input is validated at the boundary; queries are parameterized.
- [ ] If the change calls a model: what data goes to it, what comes back and is trusted, and what it costs
  ([06-security-and-privacy.md](06-security-and-privacy.md)).

### 7. Maintainability

- [ ] It follows the project's conventions, not a generic style.
- [ ] No dead code, duplicated helpers or unused imports left behind.
- [ ] A significant decision has a short record: what was chosen, what else was considered, why
  ([ADR template](../templates/adr-template.md)).
- [ ] The author can explain every file without the assistant open.

## Stack add-ons

Extend this per stack. Starting points:

- **Android / Compose:** state is hoisted and survives rotation; no work on the main thread; lifecycle-aware collection;
  navigation arguments are typed; the release build with R8 was run; permissions and `targetSdk` changes are intentional.
- **Kotlin Multiplatform:** nothing platform-specific leaked into common code; all targets were built and tested, not only
  Android.
- **Spring Boot:** transaction boundaries are right; entities are not exposed directly in the API; migrations are new
  files, never edited after they ship; configuration and secrets come from the environment.

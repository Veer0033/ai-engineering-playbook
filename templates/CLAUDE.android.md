# <App name>

Android app in Kotlin with Jetpack Compose, Hilt, Room and Retrofit. <What it does, in one line.>

<!-- Under about 200 lines. Enforce secrets rules in .claude/settings.json (see templates/settings.example.json). -->

## Commands (the gate)

- Build debug: `./gradlew assembleDebug`
- Build release with R8: `./gradlew assembleRelease`
- Unit tests: `./gradlew testDebugUnitTest`
- Lint, both variants: `./gradlew lintDebug lintRelease`
- Device tests (needs a running emulator or device): `./gradlew connectedDebugAndroidTest`

**Done means:** debug and release build, unit tests and lint pass with no new warnings, device tests pass if the UI or
navigation changed, **and** you launched the app and report what you saw on each screen you touched.
CI builds every variant. Do not make a change that only works in debug.

## Rules

- Versions live in `gradle/libs.versions.toml`. Do not add a version from memory: read it from Maven Central or
  Google's Maven repository and say which. Upgrade in steps and build after each. A newer library is not necessarily
  compatible with the rest of the toolchain; if you pin something, add a comment saying why.
- `minSdk`, `targetSdk` and `compileSdk` change only with approval. If a library forces a raise, explain which library.
- Never read, print or commit `local.properties`, keystores, `.env` or API keys. Keys come from `local.properties`, an
  environment variable or a Gradle property, and are defined for **all** build types.
- Never ship a provider or API key meant to stay secret in the APK.
- Logging at body level is debug-only, and credential headers are redacted.
- Cleartext traffic stays off.
- Release builds are shrunk with R8. When you add a reflection-based library (Gson, serialization of models), add keep
  rules and run the release build on a device.
- Keep the change to what was asked. List other findings at the end.

## Conventions

- MVVM. ViewModels expose `StateFlow`; composables collect with `collectAsStateWithLifecycle()`.
- Navigation uses `@Serializable` route types, not route strings. No placeholder values in routes.
- Strings live in resources. In composables use `stringResource`, not `LocalContext.current.resources`.
- Hilt for dependency injection; no manual singletons.
- Room schema changes need a migration and a test. Never edit an existing migration.
- Tests: unit tests under `src/test`, UI and launch tests under `src/androidTest`.

## Known gotchas

- <YYYY-MM-DD: a start destination with required arguments and no defaults crashes on launch in newer Navigation versions.
  Use typed routes with optional arguments. A launch test catches this; unit tests do not.>
- <YYYY-MM-DD: `onNodeWithText("X")` throws if the text appears twice, for example a tab label and a field placeholder.
  Use `onAllNodesWithText("X").onFirst()` or a test tag.>
- <YYYY-MM-DD: the newest Kotlin version may be rejected by Hilt or KSP. Check compatibility before bumping.>

## Out of bounds

- `build/`, generated sources, and anything under `.gradle/`.
- Signing configuration and release keystores.
- `.github/workflows/` unless the task is about CI.

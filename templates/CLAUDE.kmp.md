# <App name>

Kotlin Multiplatform project: shared Kotlin module with Android and iOS apps. <What it does, in one line.>

<!-- Under about 200 lines. Gradle task names depend on your targets. Run `./gradlew tasks` and replace the examples. -->

## Commands (the gate)

- Shared unit tests, all targets: `./gradlew allTests` (or `:shared:allTests`)
- Android debug build: `./gradlew :androidApp:assembleDebug`
- iOS framework links: `./gradlew :shared:linkDebugFrameworkIosSimulatorArm64`
- iOS app builds: `xcodebuild -project iosApp/iosApp.xcodeproj -scheme iosApp -destination 'generic/platform=iOS Simulator' build`
- Lint and static analysis: `<your detekt / ktlint / Android lint tasks>`

**Done means:** the shared tests pass on every target you support, **both** apps build, and you ran the changed behavior
on at least Android, saying what you saw. A change that was only built for Android is not done.

## Rules

- `commonMain` must not import `android.*`, `java.*` or `platform.*`. If you need a platform API, use `expect`/`actual` or an
  interface injected from the platform module, and keep the `expect` surface small.
- Dependencies in `commonMain` must support every target. Check the library's supported targets before adding it.
- Versions live in `gradle/libs.versions.toml` and come from the registry, never from memory. Say where you looked.
- Never read, print or commit secrets, keystores or provisioning profiles.
- Do not edit the generated Xcode or Gradle output.
- Keep the change to what was asked. List other findings at the end.

## Conventions

- <Shared code layout: data / domain / presentation, and where the platform entry points are.>
- <State holder and navigation approach.>
- <Dependency injection approach.>
- <Where platform-specific tests live.>

## Known gotchas

- <YYYY-MM-DD: what goes wrong -> what to do instead.>
- <Examples to look for: code that compiles for Android but not iOS; a date or number formatter whose output differs per
  platform; a coroutine dispatcher that exists on one target only.>

## Out of bounds

- Generated frameworks, `build/`, `.gradle/`, `Pods/`.
- Signing and provisioning configuration.

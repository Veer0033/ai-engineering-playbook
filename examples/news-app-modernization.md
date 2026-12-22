# Worked example: modernizing an Android app with Claude Code

A real piece of work, used here to show the playbook's rules at work, including where they were missing. The full
measurements are in the case study that ships with the pull request:
[Veer0033/JetpackComposeNewsApp#1](https://github.com/Veer0033/JetpackComposeNewsApp/pull/1) (file
`docs/modernization-2026.md`).

**What it was:** a small Jetpack Compose news app last touched in 2024, moved to the current Gradle, Android Gradle
Plugin, Kotlin and library versions in one working session on 2026-12-22, using Claude Code (Claude Sonnet 5.5).

## How the work was gated

| Step | Gate that had to pass before the next step | Principle |
|---|---|---|
| Baseline | Build and test the untouched code, record tests, lint, warnings, APK size, and whether every variant compiles | [3](../docs/01-principles.md#3-measure-first-then-change) |
| Version catalog | Output identical to the baseline | [4](../docs/01-principles.md#4-small-steps-one-commit-each) |
| Toolchain upgrade | Build, unit tests, lint | [5](../docs/01-principles.md#5-look-versions-and-apis-up-do-not-recall-them) |
| Run the app on an emulator | The app starts and the main flows work | [1](../docs/01-principles.md#1-verify-by-running-not-by-reading) |
| Fix, then a test that fails on the broken commit | 3 of 3 launch tests fail on the broken commit, pass on the fix | [6](../docs/01-principles.md#6-a-new-test-must-be-seen-to-fail) |
| Security and release pass | Release build compiles and runs under R8 on a device | [1](../docs/01-principles.md#1-verify-by-running-not-by-reading) |

## Where each failure was caught

| What happened | Catalog entry | Caught by |
|---|---|---|
| Build, 6 unit tests and lint passed; the app crashed at launch | [F01](../docs/04-failure-catalog.md#f01-green-build-dead-app) | Running it on the emulator |
| Existing tests could not see the crash | [F03](../docs/04-failure-catalog.md#f03-coverage-that-cannot-see-the-failure) | Running the new test against the broken commit |
| A new test failed on its own bug | [F04](../docs/04-failure-catalog.md#f04-the-test-that-was-wrong) | Reading the failure message |
| Newest Kotlin rejected by Hilt | [F05](../docs/04-failure-catalog.md#f05-newest-is-not-compatible) | The build, one step at a time |
| Release build never compiled; key in source and logs | [F07](../docs/04-failure-catalog.md#f07-the-variant-nobody-built), [F06](../docs/04-failure-catalog.md#f06-secrets-in-source-and-logs) | The baseline, then reading the build |
| Default country changed during an "upgrade" | [F09](../docs/04-failure-catalog.md#f09-behavior-change-outside-the-brief) | Disclosed in the commit message and the PR |

## What was missing, and what this playbook would have added

- **The build rules lived in the conversation.** The app repository had no `CLAUDE.md` of its own, and the session was
  long enough for its history to be compacted ([F13](../docs/04-failure-catalog.md#f13-rules-lost-in-a-long-session)). The Android
  [template](../templates/CLAUDE.android.md) is what that file should have been.
- **Secret handling was by care, not by configuration.** The API key was read and moved by script so it never printed,
  but nothing in the repository's settings stopped an agent from reading `local.properties`. The
  [settings example](../templates/settings.example.json) does.
- **CI had never run** when the pull request was opened. The workflow's commands were the ones run locally, which is
  weaker than a green run.
- **No pull request template existed**, so the "AI use" and "what I ran and saw" sections were written into the PR
  body by hand. The [template](../templates/pull_request_template.md) makes them the default.

## What it does not show

- It is one developer on one small app. It says nothing about team-level effects: review load, learning, cost.
- There is no controlled comparison against doing the same work by hand.
- Every number is from a single run on a single machine.

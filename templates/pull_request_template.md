## What and why

<One or two sentences. Link the ticket or issue.>

## Behavior changes

<List anything that changes what the product does: defaults, ordering, formats, permissions, new network calls.
Write "none" if it is purely mechanical. Mechanical changes (renames, formatting, upgrades) go in separate commits.>

## AI use

- **Tool and model:** <e.g. Claude Code, model name>, or "none"
- **What it drafted:** <code, tests, docs, config>
- **What I wrote or rewrote myself:** <...>
- **Where it was wrong, and how I caught it:** <at least one real example, or "nothing found; here is what I checked">
- [ ] I can explain every file in this PR without the assistant open.

## Gate (paste the real output)

```text
<commands and their summary lines, for example:
./gradlew assembleDebug assembleRelease testDebugUnitTest lintDebug lintRelease
BUILD SUCCESSFUL, 11 tests, 0 failures, lint: 9 findings (was 10)>
```

## What I ran and saw

<Launched the app, called the endpoint, ran the migration on a copy. State what you did and what happened.
"CI is green" is not an answer to this section.>

## Tests

- [ ] New or changed tests were seen to **fail** before the fix, with the expected error.
- [ ] Nothing was skipped, deleted or loosened to get green.

## Security and data

- [ ] No secrets, tokens or personal data in code, config, tests, logs or screenshots.
- [ ] No new network destinations, permissions or dependencies, or they are listed and justified here: <...>
- [ ] If this calls a model: data sent, where it goes, who pays, and what is validated on the way back: <...>

## Decisions

<Significant choices and the alternatives, or a link to an ADR.>

## Not checked

<What you did not verify. Being explicit here is a strength.>

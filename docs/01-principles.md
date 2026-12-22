# Principles

Nine rules for working with AI coding agents. Each one says why it exists and how strong the evidence behind it is.

## Evidence labels

Every claim in this playbook carries one of three labels, so you can tell what was seen from what is advice.

| Label | Meaning |
|---|---|
| **Observed** | It happened in work documented here. A link points to the evidence. |
| **Practice** | Widely recommended engineering practice. Not measured by this playbook. |
| **Proposal** | A suggestion that has not yet been run on a real team. |

## 1. Verify by running, not by reading

A green build, passing unit tests and a clean lint run do not show that the software works. Start the thing and use it.

- **Why:** the agent's own checks can all pass on a broken product. **Observed:** a toolchain upgrade built, passed 6 of 6
  unit tests and lint, and crashed on launch. Only starting the app on an emulator showed it
  ([F01](04-failure-catalog.md#f01-green-build-dead-app)).
- **Do:** make "ran it, here is what I saw" part of the definition of done for every task.

## 2. Name the gate before the task starts

Write down the exact commands that must pass, and have the agent run them, before it begins.

- **Why:** an agent without a gate decides for itself when it is finished. **Practice.**
- **Do:** put the gate in the project's `CLAUDE.md` (see [templates](../templates/)) so every session starts with it.

## 3. Measure first, then change

Record the starting state (tests, warnings, size, timings) on the untouched code before the first edit.

- **Why:** without a baseline, "improved" is an opinion. **Observed:** the baseline run found that the release build did
  not compile at all, which no later comparison would have shown ([F07](04-failure-catalog.md#f07-the-variant-nobody-built)).

## 4. Small steps, one commit each

Keep each change small enough to review in minutes, and commit after each verified step.

- **Why:** a large diff hides the one line that matters, and a failed step is cheap to revert. **Practice.**
- **Observed:** the modernization in [examples/news-app-modernization.md](../examples/news-app-modernization.md) landed as
  four verified commits, which is how the launch crash was traced to one specific commit.

## 5. Look versions and APIs up; do not recall them

Models have a training cutoff and ecosystems move monthly. Anything version-shaped must come from the registry or the docs.

- **Why:** recalled versions are stale and recalled APIs are sometimes invented. **Observed:** every version in the case
  study was read from Maven Central, and the newest Kotlin still failed against Hilt
  ([F05](04-failure-catalog.md#f05-newest-is-not-compatible)). Lookup found the *latest*; only a build found the *compatible*.

## 6. A new test must be seen to fail

A test the agent just wrote is itself unverified code. Run it against the broken version and confirm it fails for the
reason you expect.

- **Observed:** the launch test was run against the crashing commit and failed 3 of 3 with the production error, while
  three older tests passed on the same commit ([F03](04-failure-catalog.md#f03-coverage-that-cannot-see-the-failure)).
  The same session also produced a test with a wrong assertion ([F04](04-failure-catalog.md#f04-the-test-that-was-wrong)).

## 7. Humans own decisions; the agent drafts and executes

Scope, risk, compatibility floors, what ships and what is disclosed are decisions. The agent proposes and explains; a
person decides.

- **Practice.** **Observed:** raising `minSdk` from 21 to 24 was forced by two libraries, and the reason is recorded in the
  commit and case study so a reviewer can disagree with it.

## 8. Keep secrets and client data out of the context

Anything in the prompt, a file the agent reads, or a command's output is sent to a model provider.

- **Practice.** See [06-security-and-privacy.md](06-security-and-privacy.md).
- **Do:** deny reads of secret files in settings, not in prose; rotate anything that leaks rather than deleting it.

## 9. Say exactly how AI was used, including where it was wrong

Disclose AI use in the PR, and report failures and bad results as readily as good ones.

- **Why:** a record of failures is what lets a team tune its guardrails, and overclaiming costs trust the first time it
  is checked. **Practice.**

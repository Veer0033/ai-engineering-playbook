# Prompt patterns

**Evidence: Practice.** Patterns marked **(used in the case study)** were applied in the
[News app modernization](../examples/news-app-modernization.md). Adapt the wording; the structure is what matters.

## 1. Gate first (used in the case study)

State the commands that decide "done" before describing the work.

```text
Done means: ./gradlew assembleDebug testDebugUnitTest lintDebug all pass, with 0 new warnings,
and you have launched the app and tell me what you saw. Run them yourself and paste the summary lines.
Task: <task>
```

Why: the agent cannot declare itself finished on feel ([principle 2](01-principles.md)).

## 2. Baseline, then change (used in the case study)

```text
Before editing anything, build and test the untouched code and record: test count, lint count, warnings,
artifact size, and whether each build variant compiles. Save it to docs/BASELINE.md. Then start.
```

Why: this is how a release build that never compiled was found, before any change could be blamed for it.

## 3. Look it up, cite it (used in the case study)

```text
Do not use version numbers or API names from memory. Read them from the registry or the current docs, and
write the source next to each in your notes. If you cannot find it, say so.
```

Why: [F02](04-failure-catalog.md#f02-versions-and-apis-from-memory), [F08](04-failure-catalog.md#f08-invented-apis-and-options).

## 4. Smallest change that does X

```text
Make the smallest change that makes <test> pass. Do not refactor, rename or fix anything unrelated. List anything
else you noticed at the end instead of changing it.
```

Why: [F09](04-failure-catalog.md#f09-behavior-change-outside-the-brief). Noticed problems go to a list, and a person decides.

## 5. Failing test first, and show it failing (last step used in the case study)

In the case study the test was written after the fix, and the final step below, running it against the broken
commit, is what proved it worked. Writing it first is the stricter version.

```text
Write a test that reproduces <bug>. Run it and show me it fails with <expected error>. Only then fix the code,
and show it passing. Then run the test against the original commit to confirm it fails there too.
```

Why: [F03](04-failure-catalog.md#f03-coverage-that-cannot-see-the-failure) and
[F04](04-failure-catalog.md#f04-the-test-that-was-wrong).

## 6. Independent reviewer: give the code, not the conclusion

When you want a second opinion, give a reviewer the diff and the task, not your verdict on it.

```text
Review this diff against this task. Look for: behavior changes not in the task, invented APIs, swallowed
errors, secrets, missing tests. Do not assume it is correct. Return findings with file and line, most
serious first, and say how sure you are of each.
```

Why: a reviewer handed a hypothesis tends to confirm it.

## 7. Explain before you edit

For unfamiliar code, or anything risky:

```text
Do not change anything yet. Explain how <area> works, which files are involved, and what you plan to change
and why. Then wait.
```

Why: it surfaces a wrong mental model before it becomes a wrong diff, and it keeps the decision with the person.

## 8. Report format

```text
When you finish, report: (1) what you changed, (2) the exact commands you ran and their summary output,
(3) what you did NOT check, (4) any behavior change, (5) anything you are unsure about.
```

Why: [F12](04-failure-catalog.md#f12-the-confident-summary).

## Anti-patterns

- "Make it better" or "clean this up", with no scope and no gate.
- Pasting a secret to show the agent what a config looks like.
- Telling the agent what you expect it to find, then asking it to confirm.
- Letting one session grow until the rules you gave at the start are gone. Put hard rules in `CLAUDE.md`
  ([F13](04-failure-catalog.md#f13-rules-lost-in-a-long-session)).

# <Project name>

<One or two sentences: what this is, who uses it, the main technology.>

<!-- Keep this file under about 200 lines. Move detail into files and import them with @path/to/file.
     Rules that must never be broken belong in .claude/settings.json (permission rules, hooks), not only here:
     this file is context the model may follow, not enforcement. -->

## Commands (the gate)

- Build: `<command>`
- Unit tests: `<command>`
- Lint / static analysis: `<command>`
- Run the product: `<command>`

**Done means:** every command above passes, there are no new warnings, **and** you have run the changed behavior
yourself and say what you saw. Report the exact commands and their summary output.

## Rules

- Take versions and API names from the registry or current documentation, never from memory. Say where you looked.
- Never read, print, log or commit secrets: `.env`, `local.properties`, keystores, tokens, API keys.
- Keep the change to what was asked. If you notice something else, list it at the end instead of changing it.
- Behavior changes (defaults, ordering, formats, permissions) are listed separately from mechanical changes.
- Do not weaken a test, skip it or delete it to get green. If a new test fails, decide whether the test or the product is
  wrong before changing either.
- Do not run commands that change anything outside this repository (global config, other accounts, services) without asking.
- Small steps. After each verified step, stop and say so before starting the next.

## Conventions

- <Architecture and layering in two or three lines.>
- <Naming, formatting, where tests live.>
- <How errors are handled and logged. What must never be logged.>

## Known gotchas

Add an entry every time the assistant is surprised, with the date. Each entry should be a rule, not a story.

- <YYYY-MM-DD: <what goes wrong> -> <what to do instead>>

## Out of bounds

- <Paths the assistant must not edit: generated code, migrations that have shipped, CI configuration, vendored code.>
- <Areas that need a person's decision first: authentication, payments, data migrations.>

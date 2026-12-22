# Templates

Copy what you need, then edit. Placeholders are in `<angle brackets>`.

| File | Copy to | For |
|---|---|---|
| [`CLAUDE.generic.md`](CLAUDE.generic.md) | `CLAUDE.md` in the repository root | Any project |
| [`CLAUDE.android.md`](CLAUDE.android.md) | `CLAUDE.md` | Android with Kotlin and Compose |
| [`CLAUDE.kmp.md`](CLAUDE.kmp.md) | `CLAUDE.md` | Kotlin Multiplatform |
| [`CLAUDE.spring.md`](CLAUDE.spring.md) | `CLAUDE.md` | Spring Boot services in Kotlin |
| [`settings.example.json`](settings.example.json) | `.claude/settings.json` | Permission rules and the hook wiring |
| [`hooks/block-protected-paths.sh`](hooks/block-protected-paths.sh) | `.claude/hooks/` (make it executable) | Blocks edits to secrets, CI config, shipped migrations, lock files |
| [`hooks/test-block-protected-paths.sh`](hooks/test-block-protected-paths.sh) | alongside the hook | Tests the hook's logic |
| [`pull_request_template.md`](pull_request_template.md) | `.github/pull_request_template.md` | AI-use disclosure and gate evidence |
| [`ai-task-log.md`](ai-task-log.md) | wherever the pilot keeps notes | Per-task log |
| [`adr-template.md`](adr-template.md) | `docs/adr/` | Decision records |

## Tailor each one

- Replace every command with one that works in your project, and run it.
- The `CLAUDE.md` files are starting points of well under 200 lines. Delete what you do not need; add a **Known gotchas** line
  each time the assistant surprises you.
- Review the `deny` list in `settings.example.json` against the secret files your project really has.

## What was checked, and what was not

Configuration details were read from the official Claude Code documentation (`code.claude.com/docs`: permissions,
permission modes, settings, hooks, memory) on 2026-12-22. Re-check them, because this tooling changes quickly.

| Item | Status |
|---|---|
| Rule syntax: `Bash(...)` with a trailing space and asterisk as the wildcard, `Read(**/.env)`-style paths, evaluation order deny, ask, allow | Documented |
| `./gradlew ...` as a Bash rule | **Inferred** from the documented text-matching rules. The docs do not show a `./` example |
| How compound shell commands (`a && b`) are matched against allow rules | **Not confirmed.** Check before relying on an allow list |
| Hook shape (`PreToolUse`, matcher group, handler) and exit code 2 as "block" | Documented |
| Two matcher groups (`Edit`, `Write`) instead of one for both | Chosen because multi-tool matcher syntax was **not confirmed** |
| `.tool_input.file_path` for Edit and Write | Field name documented. The full stdin envelope was only shown for Bash. **Test in a real session** |
| The hook script's logic | Tested: 14 sample tool calls, all as expected (`hooks/test-block-protected-paths.sh`) |
| A path deny stops `cat` through the shell | **No.** Per the docs, only a sandbox or a hook does. See [06](../docs/06-security-and-privacy.md) |
| The `CLAUDE.md` templates | Every command in the Android template was run on a real project (the News app). The KMP and Spring templates have **not** been run against a real project, and their task names are examples |

# AI task log

One row per task, filled in as you go. The point is real numbers and real stories, including the failures. Review the log at
the weekly retro and turn each surprise into a [failure-catalog](../docs/04-failure-catalog.md) entry and a guardrail.

| Date | Task (one line) | Type | Tool / model | Time to a reviewable PR | Retries or corrections | What review found | Verdict |
|---|---|---|---|---|---|---|---|
| YYYY-MM-DD | <what> | test / refactor / upgrade / bugfix / docs / other | <...> | <e.g. 40 min> | <e.g. 3> | <e.g. invented a config option> | kept / reworked / dropped |

**Type** helps you see which kinds of task the tool suits. **Time** is wall-clock to a PR a reviewer could read, including
your own checking. **Verdict:** *kept* (merged mostly as drafted), *reworked* (merged after significant changes), *dropped*
(faster by hand).

## Per-task note (optional, for anything that surprised you)

```text
Task:
What I asked for:
What it did instead / what went wrong:
How I caught it:
Rule or guardrail to add (CLAUDE.md, settings, hook, CI, checklist):
```

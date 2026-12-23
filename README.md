# AI Engineering Playbook

[![Docs](https://github.com/Veer0033/ai-engineering-playbook/actions/workflows/docs.yml/badge.svg)](https://github.com/Veer0033/ai-engineering-playbook/actions/workflows/docs.yml)

**How an engineering team adopts AI coding tools safely: templates, checklists and a rollout plan, with every rule traced
to a failure that happened or labelled as untested.**

For tech leads and engineering managers who are introducing Claude Code, Cursor, Codex or similar tools to a team and want
guardrails that are enforced, not just written down.

> **Status: v0.1 draft, December 2026.** The failure catalog and templates come from one real piece of work (see the
> [worked example](examples/news-app-modernization.md)). The [rollout plan](docs/02-rollout-plan.md) is a proposal that has
> not yet been run end to end on a team. Nothing here is a measured productivity claim.

## Why it exists

AI assistants write code that looks finished. In the one piece of work documented here, a toolchain upgrade built clean,
passed every unit test and lint, and crashed the moment the app started. The team-level question is not "should we use it"
but "what makes it safe to rely on". This repository is a working answer, kept honest by labelling the evidence.

## What is inside

| | |
|---|---|
| [Principles](docs/01-principles.md) | Nine rules, each with why, and how strong the evidence is |
| [Rollout plan](docs/02-rollout-plan.md) | Pilot, guardrails, expand, review: roles, exit criteria, stop conditions, risk register |
| [Review checklist](docs/03-code-review-checklist.md) | A short form for every PR and a full list for risky ones |
| [Failure catalog](docs/04-failure-catalog.md) | 13 named failure modes: symptom, how it was caught, the guardrail |
| [Metrics](docs/05-metrics.md) | What to measure, what not to, and a reporting template |
| [Security and privacy](docs/06-security-and-privacy.md) | Data classes, accounts, enforcement in settings and hooks, prompt injection, leak response |
| [Prompt patterns](docs/07-prompt-patterns.md) | Eight patterns with example wording |
| [Templates](templates/) | `CLAUDE.md` for generic, Android, Kotlin Multiplatform and Spring Boot; settings and hook examples; PR template; task log; ADR |
| [Worked example](examples/news-app-modernization.md) | The playbook applied to a real Android modernization, including what was missing |
| [TIL log](til/2026-12.md) | Dated entries from daily work, each ending in a rule |

## Evidence labels

Every claim is one of: **Observed** (it happened in work documented here, with a link), **Practice** (widely recommended,
not measured here) or **Proposal** (not yet run on a real team). See [principles](docs/01-principles.md#evidence-labels).

## Use it in 30 minutes

1. Copy the closest [`CLAUDE.md` template](templates/) into your repository root and fill in the commands. Keep it under
   about 200 lines.
2. Copy [`settings.example.json`](templates/settings.example.json) to `.claude/settings.json` and the
   [hook](templates/hooks/block-protected-paths.sh) to `.claude/hooks/`. Run the hook's
   [test script](templates/hooks/test-block-protected-paths.sh), then confirm in a real session that a blocked edit is
   refused.
3. Add the [PR template](templates/pull_request_template.md) to `.github/`.
4. Make "done" mean "ran the product and says what it saw", not "CI is green".
5. Start a [failure catalog](docs/04-failure-catalog.md) for your team and add to it every time the tool surprises you.

## Built with AI

- **Tool:** Claude Code (Claude Sonnet 5.5), in one working session on 2026-12-22, alongside the Android modernization it
  draws from.
- **What the assistant drafted:** every document and template here.
- **What was checked, not assumed:**
  - the Claude Code configuration facts (permission rule syntax, settings precedence, permission modes, hook semantics) were
    read from the current official documentation by a separate research agent, and anything it could not confirm is flagged;
  - the hook script has a test of 14 sample tool calls that passes;
  - the example settings file is valid JSON;
  - the failure catalog entries marked Observed trace to specific commits and findings in the linked pull request.
- **A real miss, caught on re-reading:** a prompt pattern was first labelled "used in the case study" when the case study
  had only done its last step. It was corrected before commit.
- **Not yet done:** a line-by-line read by the repository owner, and a run of the rollout plan on a real team. Treat both as
  open.

## Team rollout note

If I introduced this to a team tomorrow I would start with Phase 0 of the [rollout plan](docs/02-rollout-plan.md): write the
data policy and collect a baseline *before* anyone installs anything, and put a skeptic in the pilot.

## What I learned, and what is next

- The most useful guardrail was the cheapest one: a test that starts the real product.
- Next: run the plan on a real team and replace the Proposal labels with measurements; add Kotlin Multiplatform and Spring
  examples as worked, not just templated; keep the TIL log going.

## Contributing

Issues and pull requests are welcome, especially failure-catalog entries with evidence. Read [CLAUDE.md](CLAUDE.md) for
the rules of this repository.

## License

MIT. See [LICENSE](LICENSE).

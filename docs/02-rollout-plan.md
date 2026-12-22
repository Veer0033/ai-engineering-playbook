# Rollout plan: pilot, guardrails, measure, expand

**Evidence: Proposal.** This plan has not yet been run end to end on a team by its author. The phases, durations and exit
criteria are a starting point to adjust, and the numbers in it are targets, not findings. It assumes one team of roughly 5
to 15 engineers.

## Goals and non-goals

| Goals | Non-goals |
|---|---|
| Use AI tools safely: no leaked secrets or client data | Mandating usage or setting usage quotas |
| Know whether it helps, with a baseline to compare against | Replacing code review |
| Turn each failure into a shared rule | Ranking individuals by AI output |
| Make the safe path the easy path | A big-bang launch |

## Roles

| Role | Does |
|---|---|
| Sponsor | Accepts the risk, owns budget, can stop the rollout |
| Owner | Runs the plan, keeps the failure catalog and metrics |
| Champions (2 to 3 per team) | Volunteers who try things first and help colleagues |
| Security / privacy reviewer | Signs off the data policy and the tool configuration |
| A skeptic | A respected engineer who is not keen, invited into the pilot to find what the enthusiasts miss |

## Phase 0: Prepare (1 week)

Decide before anyone starts:

- Which tools and plans are approved, on **organization-managed accounts**. No personal accounts for work code.
- **Data rules:** which repositories are in scope, what may never enter a prompt (see
  [06-security-and-privacy.md](06-security-and-privacy.md)), and what the provider terms say about retention and training.
  Have the legal or security owner confirm this. This playbook is not legal advice.
- Budget and spend alerts.
- The disclosure rule: AI use is stated in the pull request.
- **Baseline metrics** from the last quarter of normal work (see [05-metrics.md](05-metrics.md)).

**Exit:** a one-page policy, baseline numbers, and a short list of pilot repositories.

## Phase 1: Pilot (3 weeks)

- 2 to 4 volunteers, including the skeptic, on 1 or 2 repositories that already have decent tests.
- **Good pilot tasks:** writing tests, mechanical refactors behind a gate, dependency upgrades, documentation,
  reproducing bugs.
- **Keep out of the pilot:** authentication, payments, cryptography, and data migrations that touch production data.
- Install the [CLAUDE.md template](../templates/), the settings deny rules and the
  [PR template](../templates/pull_request_template.md) before the first task.
- Everyone keeps a [task log](../templates/ai-task-log.md): task, time, retries, what review found, verdict.
- A 30-minute retro each week. Every surprise becomes an entry in the
  [failure catalog](04-failure-catalog.md), with a guardrail.

**Exit criteria:**

- No secret or client data reached a provider.
- Every AI-assisted PR has the disclosure and the gate output.
- Every failure in the catalog has a guardrail, or a reason it does not.
- Each volunteer was asked whether they would keep using it, and the answers are written down, including the skeptic's.
- A baseline-versus-pilot comparison is written up with its caveats.

## Phase 2: Guardrails (2 weeks)

Turn the pilot's failures into enforcement, not reminders. `CLAUDE.md` is advisory; settings and hooks are not.

- Settings: deny reads of secret files, ask before commits, deny pushes from the agent (or require approval).
- A hook for protected paths such as CI configuration, migrations and lock files (examples in
  [templates](../templates/)).
- CI builds **every shipped variant** and runs at least one smoke test that starts the real product.
- The PR template and the [review checklist](03-code-review-checklist.md) become mandatory.
- Managed settings on work machines that disable the most permissive permission mode, which the Claude Code docs support.

**Exit:** the guardrails are in the repositories, and a new joiner can set up from the README in about an hour
(a target, not a measured result).

## Phase 3: Expand (3 weeks)

- A 90-minute onboarding session (agenda below).
- Teams opt in. Champions help the first week; office hours run weekly.
- Keep one shared repository of `CLAUDE.md` files and templates, and review the failure catalog monthly.

## Phase 4: Review, then every quarter (1 week)

- Compare against the baseline. Decide to continue, adjust or stop.
- Publish an internal write-up that includes the negative results.
- Re-baseline, because the work and the tools both change.

## Stop conditions

Pause and fix before continuing if any of these happen:

- A secret or client data reaches a provider. Rotate first, then investigate.
- The same failure happens twice with no guardrail.
- Rework (follow-up fix commits on AI-assisted changes) rises against the baseline.

## Risk register

| Risk | Early signal | Mitigation |
|---|---|---|
| Secret or client data in a prompt | Secret scanner hit; unexplained file reads | Deny rules, scanning in CI, rotation runbook, approved accounts only |
| Review fatigue on large diffs | Review times shrink while diffs grow | Small-step rule, diff size limit, checklist |
| Green CI hides a broken product | Incidents where CI passed | Smoke test on the real entry point; build every variant ([F01](04-failure-catalog.md#f01-green-build-dead-app), [F07](04-failure-catalog.md#f07-the-variant-nobody-built)) |
| Juniors learn less | They cannot explain their own PRs | "Explain every file" rule, pairing, no-AI practice tasks |
| Cost grows unnoticed | Spend alerts | Budget per team, monthly review |
| IP and license questions | Unclear provider or dependency terms | Legal review in Phase 0, dependency license check in review |
| Metrics get gamed | Usage numbers rise while outcomes do not | Measure outcomes, not usage ([05-metrics.md](05-metrics.md)) |
| Resentment or uneven adoption | Opt-outs, quiet skepticism | Opt-in, a skeptic in the pilot, no usage quotas |

## Onboarding session (90 minutes)

1. 10 min: what it is good at, and what went wrong in the pilot (read three entries from the failure catalog).
2. 15 min: the data rules and the settings, live.
3. 25 min: a guided task using the gate-first pattern from [07-prompt-patterns.md](07-prompt-patterns.md).
4. 20 min: review an AI-assisted PR together with the checklist.
5. 15 min: how to add a failure-catalog entry and a `CLAUDE.md` rule.
6. 5 min: where to ask for help.

## A note for skeptics

Do not oversell it. Say what is known (it drafts quickly and sometimes confidently wrong), what is not (long-run
effect on quality and on learning), and what has been set up to find out: a baseline, a pilot with a skeptic in it, and
stop conditions.

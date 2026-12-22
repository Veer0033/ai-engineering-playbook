# Metrics: what to measure, and what not to

**Evidence: Practice.** The metric definitions follow common delivery-metrics practice. The author has not yet collected them
on a team, so no numbers appear here.

## Rules of measurement

1. **Baseline first.** Collect at least the last quarter of normal work before the pilot starts.
2. **Measure outcomes, not usage.** Usage tells you who is trying it. Outcomes tell you whether it helps.
3. **Report ranges and sample sizes.** Medians, the number of items, and the period.
4. **Report the bad news.** A metric that only ever improves is probably not being measured honestly.
5. **Expect confounders.** Volunteers are not a random sample, novelty fades, and the work changes from quarter to quarter.
   A before-and-after comparison is evidence, not proof.

## Outcome metrics

| Metric | Definition | Watch for |
|---|---|---|
| PR cycle time | Median time from PR opened to merged | Faster can mean shallower review |
| Review time | Median time from review requested to approval | Falling while diff size rises |
| Diff size | Median lines changed per PR | Growth means harder reviews ([principle 4](01-principles.md#4-small-steps-one-commit-each)) |
| Change failure rate | Share of merged changes followed by a rollback, hotfix or incident within 7 days | The most important quality signal |
| Rework rate | Follow-up fix commits touching the same files within 14 days, per merged PR | A rise says speed is being bought with defects |
| Escaped defects | Bugs found after release, per release | Compare like-for-like release sizes |
| Green-but-broken incidents | Times CI passed and the product was broken ([F01](04-failure-catalog.md#f01-green-build-dead-app)) | Each one points at a missing smoke test |
| Time to first merged PR | For new joiners | Useful for onboarding; check they can explain their code |

## Cost

- Spend per team per month, and per merged PR.
- Seats in use versus paid for.

## Diagnostics (not goals)

- Share of PRs that disclose AI use. This shows whether the rule is followed. It is **not** a target to raise.
- Weekly active users.

## Pulse survey (monthly, five questions, anonymous)

1. How often did the assistant save you time this month? (never ... often)
2. How often did it cost you time through wrong output? (never ... often)
3. How confident are you that you can explain the AI-assisted code you shipped?
4. Did anything about the rules or tools get in your way? (free text)
5. Would you keep using it if it were optional? (yes / no / unsure)

Question 3 is the one to watch for juniors.

## Do not measure

| Anti-metric | Why not |
|---|---|
| Lines of code written | Rewards volume; AI makes volume cheap |
| Acceptance rate of suggestions on its own | Measures agreement, not value |
| Number of prompts or sessions | Measures activity |
| Per-person "AI productivity" rankings | Invites gaming and resentment, and the noise is larger than the signal |

## Per-task trial log

For a few weeks, have pilot users record each task with the [task log template](../templates/ai-task-log.md): what the
task was, how long it took, how many retries, what review found, and a verdict. It is cheap, gives concrete stories for
the failure catalog, and tells you which task types the tool suits.

## Reporting template

```text
Period:            <dates>           Team / repos: <...>        n (PRs): <...>
Baseline period:   <dates>           n (PRs): <...>
Metric             Baseline (median, range)   Now (median, range)   Note / caveat
PR cycle time
Change failure rate
Rework rate
...
What got worse:    <always fill this in>
What we changed:   <rules, guardrails, catalog entries>
```

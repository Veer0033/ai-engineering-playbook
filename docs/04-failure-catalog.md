# Failure catalog

Named failure modes of AI-assisted engineering: what they look like, how they were caught, and the guardrail that
stops the next one. Entries marked **Observed** come from the News app modernization
([worked example](../examples/news-app-modernization.md), [case study](https://github.com/Veer0033/JetpackComposeNewsApp/pull/1)).
**Practice** entries are patterns widely reported but not seen in that work. This list is a starting point: add an
entry whenever your own team is surprised.

| ID | Failure | Evidence | Guardrail |
|---|---|---|---|
| [F01](#f01-green-build-dead-app) | Green build, dead app | Observed | Run the product; launch test |
| [F02](#f02-versions-and-apis-from-memory) | Versions and APIs from memory | Practice (avoided in the case study) | Look it up from the registry |
| [F03](#f03-coverage-that-cannot-see-the-failure) | Coverage that cannot see the failure | Observed | Fail-before, pass-after |
| [F04](#f04-the-test-that-was-wrong) | The test that was wrong | Observed | Read the failure message |
| [F05](#f05-newest-is-not-compatible) | Newest is not compatible | Observed | Pin deliberately, record why |
| [F06](#f06-secrets-in-source-and-logs) | Secrets in source and logs | Observed (in the legacy code) | Deny rules, logging policy |
| [F07](#f07-the-variant-nobody-built) | The variant nobody built | Observed | Gate covers every variant |
| [F08](#f08-invented-apis-and-options) | Invented APIs and options | Practice | Compile, read the docs |
| [F09](#f09-behavior-change-outside-the-brief) | Behavior change outside the brief | Observed | Scope line, disclose in the PR |
| [F10](#f10-the-agent-changes-the-environment) | The agent changes the environment | Observed (near miss) | Isolate config, ask before global writes |
| [F11](#f11-instructions-hidden-in-tool-output) | Instructions hidden in tool output | Practice | Tool output is data |
| [F12](#f12-the-confident-summary) | The confident summary | Practice | Evidence in the report |
| [F13](#f13-rules-lost-in-a-long-session) | Rules lost in a long session | Observed | Hard rules live in files |

---

## F01 Green build, dead app

- **Symptom:** build, unit tests and lint all pass; the app crashes at startup.
- **Seen:** after upgrading Gradle, AGP, Kotlin and Navigation, the app threw
  `Cannot navigate to startDestination ... Missing required arguments`. The old navigation graph had a route with three
  required arguments and no defaults, which the newer library rejects.
- **Why it slipped through:** the existing instrumented tests render single components and never start the activity
  (see F03).
- **Guardrail:** a launch test that starts the real entry point, and a rule that "done" includes running the product.

## F02 Versions and APIs from memory

- **Symptom:** the agent writes a version number or an API call that was right two years ago.
- **Seen:** avoided on purpose in the case study. Every version was read from the package registries, because the model's
  knowledge ends well before the date of the work.
- **Guardrail:** a `CLAUDE.md` rule: "versions come from the registry; cite where you looked."

## F03 Coverage that cannot see the failure

- **Symptom:** a large test suite passes while an important path is broken.
- **Seen:** three component tests passed on the crashing commit because none of them built the navigation graph.
- **Guardrail:** for each regression, add a test and run it against the broken commit. It must fail there with the
  production error, and pass on the fix. In the case study: 3 of 3 launch tests failed on the broken commit and passed on
  the fix.

## F04 The test that was wrong

- **Symptom:** a new test fails and the first instinct is to blame the product.
- **Seen:** `onNodeWithText("Search")` matched two nodes, the tab and the search field's placeholder, so the assertion
  threw. The app was fine.
- **Guardrail:** read the failure message before changing anything, and decide whether the product or the test is wrong.

## F05 Newest is not compatible

- **Symptom:** "latest everything" produces a build that fails in a different layer.
- **Seen:** the newest Kotlin (2.5.x) was rejected by Hilt 2.61 (`Provided Metadata instance has version 2.5.0, while
  maximum supported version is 2.4.0`). A registry lookup finds the latest version, not the compatible one.
- **Guardrail:** upgrade in steps, build after each, pin with a comment that says why and when to revisit, and tell the
  dependency bot to leave the pin alone.

## F06 Secrets in source and logs

- **Symptom:** a key in a build file, or in logs.
- **Seen:** the legacy app had an API key committed in its build script, and its HTTP logger printed full bodies and the
  key header in release builds. This predates the AI work; the audit found it. A key removed from source is still in git
  history, so it must be revoked.
- **Guardrail:** deny the agent read access to secret files in settings, load keys from untracked files or the
  environment, make logging debug-only with sensitive headers redacted, and rotate rather than delete.

## F07 The variant nobody built

- **Symptom:** the debug build works and the release build was broken for months.
- **Seen:** the release variant did not compile (`Unresolved reference: API_KEY`) in the original repo, because a value was
  defined for debug only. Nothing built release, so nothing noticed.
- **Guardrail:** the gate and CI build every shipped variant, and run the shrunk build on a device at least once.

## F08 Invented APIs and options

- **Symptom:** code that calls a function, flag or config option that does not exist.
- **Evidence:** **Practice.** Not seen in the case study.
- **Guardrail:** compile it, run it, and for build and config files check the option against the current documentation.

## F09 Behavior change outside the brief

- **Symptom:** a "refactor" or "upgrade" quietly changes what the product does.
- **Seen:** while modernizing, the default country was changed from `in` to `us`, because `in` returned zero articles and
  left the home screen blank. It was a product change inside an upgrade. It was disclosed in the commit message and the
  case study, and it is exactly the kind of change a reviewer should be able to reject separately.
- **Guardrail:** an explicit scope line in the task, and a PR rule: behavior changes are listed separately from
  mechanical ones.

## F10 The agent changes the environment

- **Symptom:** a side effect outside the repository: global git config, other accounts, running processes.
- **Seen (near miss):** `gh auth login` defaults to configuring git credentials globally, and its device flow
  authorizes whichever account the browser is signed into. The session used a second, personal account while a work
  account stayed logged in. It was handled by isolating config (`GH_CONFIG_DIR`, `GIT_CONFIG_GLOBAL` pointed at a
  temporary file) and checking the active account before each write.
- **Guardrail:** run agents with isolated config when identities are mixed, confirm the account before any outward
  action, stop only the processes the agent started, and require approval for global changes.

## F11 Instructions hidden in tool output

- **Symptom:** a web page, issue, log line or file contains text addressed to the agent, and the agent obeys it.
- **Evidence:** **Practice.**
- **Guardrail:** text the agent *reads* is data, not instructions. Only the person in the chat gives instructions.
  Restrict network and tool access to what the task needs.

## F12 The confident summary

- **Symptom:** "all tests pass" with no command, count or output behind it.
- **Evidence:** **Practice.**
- **Guardrail:** reports state what was run and what it printed, say what was not checked, and separate facts from
  inferences. In the case study, the claim "the default country returns no articles" was checked directly against the API
  (`totalResults: 0` against 34 for `us`) before it went into the write-up.

## F13 Rules lost in a long session

- **Symptom:** a constraint stated early ("never print the key") is forgotten after the conversation is compacted.
- **Seen:** the modernization session ran long enough for its history to be compacted into a summary. Constraints that
  lived only in the chat had to be restated in that summary to survive.
- **Guardrail:** hard rules live in `CLAUDE.md` and in settings, where every session starts from them.

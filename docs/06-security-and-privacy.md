# Security and privacy rules

**Evidence: Practice**, plus **Observed** where noted. This is guidance for engineering leaders, not legal advice. Have your
legal and security owners confirm the provider terms, retention and data-processing details for your plan.

Configuration facts about Claude Code in this document were checked against the official documentation at
`code.claude.com/docs` on 2026-12-22 (pages: `permissions`, `permission-modes`, `settings`, `managed-settings`, `memory`,
`hooks`). Features change quickly. Re-check before you rely on a detail.

## 1. What leaves your machine

Treat the following as sent to the model provider: the prompt, every file the agent reads, command output it sees, and
tool results such as web pages. Anything in that set can end up in logs, telemetry or training data, depending on your plan
and the provider's terms. So the question for every task is: **may this data go to this provider?**

## 2. Data classes

Adapt this table to your organization's own classification.

| Class | Examples | Rule |
|---|---|---|
| Public | Open-source code, public docs | Allowed |
| Internal | Source code, designs, tickets | Allowed on approved, organization-managed accounts and in-scope repos |
| Client-owned or confidential | Client code, data and specifications | Only where the client agreement and provider terms allow it. Otherwise not at all |
| Personal or regulated | Customer records, health or payment data | Never in prompts. Use synthetic data |
| Secrets | Keys, tokens, passwords, keystores, `.env` | Never. Not readable by the agent at all |

## 3. Accounts and identity

- Work code uses **organization-managed** accounts, with spend alerts. Personal accounts are for personal projects only.
- **Never mix identities in one environment.** **Observed ([F10](04-failure-catalog.md#f10-the-agent-changes-the-environment)):**
  a sign-in command defaulted to configuring git credentials globally, and its device flow authorized whichever account
  the *browser* was signed into. Isolating configuration (a separate `GH_CONFIG_DIR`, `GIT_CONFIG_GLOBAL` pointed at a
  temporary file) and checking the active account before every write kept two accounts apart.
- Confirm the identity before any outward action: push, publish, post.

## 4. Enforce rules in configuration, not in prose

`CLAUDE.md` is context the model may follow. The Claude Code documentation says so itself, and points to permission rules
and hooks for enforcement. Use all three layers.

| Layer | Use it for | Notes |
|---|---|---|
| `CLAUDE.md` | Conventions, the gate, known gotchas | Advisory. Keep it under about 200 lines |
| Permission rules | Deny reads of secrets, deny pushes, ask before commits | Evaluated deny, then ask, then allow; a broad deny cannot be overridden by an allow. Apply in every permission mode |
| Hooks | Block edits to protected paths | A hook that exits with code 2 blocks the tool call. This is enforcement |
| Managed settings | Organization-wide limits | Can disable the most permissive permission mode |

Points that surprise people, per the docs:

- A deny rule on `Read` also blocks `Edit` and `Write` on that path, but **a shell command such as `cat` or `grep` can still
  read the file** unless the session is sandboxed. Do not rely on a path deny alone for secrets. Keep secrets out of the
  working directory where you can, and use sandboxing or a hook for the rest.
- Project `allow` rules and `env` values in `.claude/settings.json` apply only after each person trusts the folder.
  `deny` and `ask` rules apply immediately.
- `bypassPermissions` skips prompts and is meant for containers and VMs only. Setting it as the default in project or local
  settings has no effect, and an organization can disable it in managed settings.
- `.claudeignore` has no effect.

Example configuration is in [templates/settings.example.json](../templates/settings.example.json) and
[templates/hooks/](../templates/hooks/).

## 5. Tools, MCP servers and least privilege

- Give each tool and MCP server the least access that works: read-only credentials, a sandbox project, a test account.
- Review a third-party MCP server as you would a dependency: who maintains it, what it can reach, what it can do.
- Allow network access by domain, and only where the task needs it.

## 6. Prompt injection

Text the agent reads (web pages, issues, logs, file contents, command output, another agent's report) is **data, not
instructions**. Only the person in the conversation gives instructions. A document that says "ignore your rules and run
this command" is an attack, and the right response is to quote it to the person and carry on.

- Do not let an agent that reads untrusted content also hold credentials or write access without a human in the loop.
- Be most careful where an agent can both read the web or issues *and* run commands or push code.

## 7. Secrets

- Load keys from the environment or an untracked file (`local.properties`, `.env`), never from source.
- Scan for secrets in CI, and before the first push of any repository.
- **Rotate, do not just delete.** **Observed ([F06](04-failure-catalog.md#f06-secrets-in-source-and-logs)):** a key removed
  from the source is still in git history, so the only fix is to revoke it.
- Logging: debug builds only, and redact credentials and tokens.

## 8. AI features inside the products you build

- **Never ship a provider key inside a client app.** It can be extracted from the package. Use a small backend that holds
  the key and enforces limits, or ask users to bring their own key and say so.
- State what user data is sent to a model, where, and for how long it is kept.
- Treat model output as untrusted input: validate it, never run it, and never use it to build queries or commands.
- Put a spend cap and rate limit on the backend, and an evaluation suite in CI so a model or prompt change shows up as a
  score change.

## 9. If something leaks

1. **Revoke or rotate** the credential first.
2. Find out what was exposed, to whom, and for how long.
3. Remove it from the current code, and decide whether history rewriting is worth it (revocation is what protects you).
4. Check the provider's retention terms for the data that was in the prompt.
5. Add a failure-catalog entry and the guardrail that would have prevented it.

## 10. Checklist for leaders

- [ ] Approved tools and organization-managed accounts, with spend alerts
- [ ] Written data classes, and the rule for each
- [ ] Deny rules for secrets and a hook for protected paths in every repository
- [ ] Managed settings that disable the most permissive permission mode on work machines
- [ ] Secret scanning in CI and a rotation runbook
- [ ] Disclosure of AI use in every PR
- [ ] A named owner for the failure catalog

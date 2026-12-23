# AI Engineering Playbook: rules for working in this repository

A documentation repository. Quality here means accuracy and honesty about evidence, not volume.

## Checks (run before every commit)

- Markdown lint: `npx --yes markdownlint-cli2 "**/*.md"`
- Hook tests: `./templates/hooks/test-block-protected-paths.sh`
- Settings file is JSON: `jq -e . templates/settings.example.json`
- Internal links and anchors resolve (CI runs `lychee --offline --include-fragments`).

## Rules

- **Evidence labels are required.** Each claim is **Observed** (with a link), **Practice** or **Proposal**. Do not upgrade a
  label without evidence.
- **No numbers without a source.** No invented statistics, percentages or "studies show". If it was not measured, do not
  give a figure. Targets must be called targets.
- **Check configuration facts against current documentation** (`code.claude.com/docs`) and date the check. Flag anything
  unconfirmed.
- **No employer or client material.** No code, data, prompts, protocols, device specifications, product names or internal
  processes from any employer or client. Examples are generic or come from public, personal work.
- **No secrets or personal data.** No keys, emails, phone numbers or internal URLs, even as examples. Use obvious
  placeholders.
- **Failures belong in the catalog.** When something surprises you, add an entry (symptom, how it was caught, guardrail) and
  a dated line in `til/`.
- Plain, specific language. Say what was run and what it printed. Say what was not checked.
- Relative links between documents.

## Out of bounds

- Do not publish anything without the owner's explicit approval. The repository is MIT licensed (see `LICENSE`); do not change it.
- Do not edit `.github/workflows/` unless the task is about CI.

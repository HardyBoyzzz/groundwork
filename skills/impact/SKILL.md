---
name: impact
description: Read-only impact analysis that maps what a change touches, what could break, caching and rate-limit risks, failure boundaries, and rollback plans — from a description, spec, issue, or branch. Runs the code sweep in an `impact-analyst` subagent so file dumps stay out of the main session. Use when the user asks for the impact or risk of a change.
---

# Impact (Subagent Sweep)

Map what a change touches and what it could break by reading the code, not by guessing. Read-only: don't modify code, data, or external systems.

The sweep runs in the **`impact-analyst` subagent**, so the main session gets the report, not the hundreds of lines of code it read to get there. The trace checklist lives in [references/trace.md](references/trace.md); the report format in [references/report_template.md](references/report_template.md).

## Step 1: Pin Down the Change

1. Identify the change: a description, a spec, an issue, or a branch/diff.
2. **Fetch issues yourself** through an available connector or CLI, and pass the issue text along. The subagent may not have your connectors.
3. **For a branch, compute the diff yourself** — the subagent has no shell:
   - `git diff --stat <base>...<branch>` and `git log --oneline <base>..<branch>`
   - the full `git diff <base>...<branch>`: inline if it's a few hundred lines or less; otherwise write it to a file in your temp/scratch directory (never inside the repo) and pass the path
   - which ref the working tree has checked out, so the subagent knows whether the files it reads are before or after the change
4. If the change is too vague to locate in code, ask one question before delegating.

## Step 2: Delegate to the Subagent

Invoke the `impact-analyst` subagent with a prompt containing:

- the change: spec path, issue text, the branch diff from Step 1, or the description as the user gave it
- the absolute path to this skill's `references/trace.md`
- the project root

**No subagent available** (e.g. Antigravity, or `impact-analyst` isn't installed): run the trace yourself from `trace.md`.

## Step 3: Present and Save

1. Present the report in chat: size and the item that drives it first, then the rollback plan and top risks.
2. Offer to save as `impact_<name>.md` per [shared/planning-config.md](../shared/planning-config.md). Never overwrite; version the name.
3. If a spec exists, offer to paste the **Spec feed** rows into its verification section.

Done means every touched area is confirmed with a code reference or labeled inferred, and the gaps are listed.

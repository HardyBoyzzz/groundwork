---
name: stress-test
description: Audit an idea or spec for blind spots, failure modes, untestable claims, and missing edge cases before writing code. Runs the review in an independent, fresh-context subagent so the reviewer doesn't share the author's blind spots. Supports Idea Stress-Testing (pre-mortems, value traps, retention risks) and Spec Auditing (testability, caching contracts, failure recovery). Use when the user says "pressure-test this", "stress-test this idea", or "review this spec".
---

# Stress-Test (Subagent Review)

Audit an idea or spec before it drives issues or code. The review runs in the **`stress-tester` subagent**, a fresh context that sees the artifact, not the conversation that produced it. Same principle as the close gate: no self-grading.

The checks live in [references/checks.md](references/checks.md); report formats in [references/idea_review_template.md](references/idea_review_template.md) and [references/review_template.md](references/review_template.md).

## Step 1: Resolve the Target

1. Find the artifact to review (named by the user, or the latest idea/spec in the planning folder per [shared/planning-config.md](../shared/planning-config.md)).
2. If it only exists in the conversation, save it to the planning folder first. The reviewer reads files, not chat.
3. Note the mode (A: idea, B: spec) per `checks.md` to pick the output filename.

## Step 2: Delegate to the Subagent

Invoke the `stress-tester` subagent with a prompt containing **only**:

- the target's absolute path, and paths of any source artifacts it links
- the absolute path to this skill's `references/checks.md`
- the project root

Do **not** pass your own summary, reasoning, rationale for decisions, or which parts you think are weak. Anything the reviewer needs must already be in the artifact; if it isn't, that's a finding.

**No subagent available** (e.g. Antigravity, or `stress-tester` isn't installed): run the checks yourself from `checks.md`, and state at the top of the report that it is a same-context review, not an independent one.

## Step 3: Save and Present

1. Save the returned report as `idea_review_<name>.md` (Mode A) or `spec_review_<name>.md` (Mode B) per [shared/planning-config.md](../shared/planning-config.md). Never overwrite; version the name.
2. Present the verdict and Blockers in chat. Don't rewrite or soften the reviewer's findings. If you disagree with one, say so separately and why.

## Next Step

- **Idea Stress-Test complete** &rarr; Fold hardening recommendations into `idea_<name>.md` or proceed to `blueprint`.
- **Spec Audit complete (Build-ready)** &rarr; Recommend `backlog` (if splitting) or build directly.
- **Spec Audit needs another pass** &rarr; Return to `blueprint` with the findings list as input; re-run `stress-test` on the revised version.

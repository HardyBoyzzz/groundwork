# Groundwork

A planning system for Claude Code and Google Antigravity: eight skills that take you from "I have an idea" to verified, shipped work — through clarity, decisions, structure, and debriefs.

Groundwork exists because agents build fast and plan poorly. These skills make the agent interview you properly, read your code before asking questions, prove every spec is verifiable, and split work into slices it can actually finish — then close the loop with a debrief.

## The Chain

```
clarify ──→ shape ──→ blueprint ──→ stress-test ──→ backlog ──→ build ──→ debrief
 (stuck?)   (idea)    (decisions)   (pressure-test)  (structure)          (learn)
                                          └── impact (size the change, before building)
```

- **Small task:** `shape` → task brief → build
- **A feature:** `shape` → `blueprint` → `impact` → `backlog` → build
- **A big project:** `clarify` → `shape` → `blueprint` (PRD + engineering) → `stress-test` → `backlog` → build each → `debrief`

`/groundwork` sizes the work and routes you; every skill recommends its own next step.

## The Eight Skills

| Skill | When | Output |
|---|---|---|
| `/groundwork` | "plan this", "where do I start" | sized route through the chain |
| `/clarify` | "I'm stuck", "help me think through X" | `decision_<name>.md` |
| `/shape` | "I have an idea" | `idea_<name>.md` or task brief |
| `/blueprint` | "write a spec / PRD" | `blueprint_<name>.md` or `prd_<name>.md` |
| `/stress-test` | "pressure-test this spec" | `spec_review_<name>.md` / `idea_review_<name>.md` (independent subagent review) |
| `/backlog` | "turn this spec into issues" | GitHub / Linear / Jira issues |
| `/impact` | "what's the impact of this change?" | `impact_<name>.md` + rollback plan (code sweep in a subagent) |
| `/debrief` | "what did we learn?" | `debrief_<name>.md` + updated artifacts |

## Design Principles

1. **Get clear before deciding.** Interview skills ask one question at a time and push back on scope creep.
2. **Read before asking.** Specs read the code and existing artifacts first; you're only asked what nothing else can answer.
3. **Verify before building.** Every blueprint defines observable success and how it will be proven, through the real user path.
4. **Structure before volume.** Work is split into vertical slices that each fit a build session.
5. **Confirm or infer — never guess silently.** Every factual claim is tagged with its evidence.
6. **Close the loop.** Debriefs compare shipped work to the blueprint and feed lessons back into the templates.

## What Makes It Different

- **Spec pressure-testing** — `/stress-test` audits a blueprint for gaps, contradictions, and untestable claims before issues are cut, in a fresh-context `stress-tester` subagent so the reviewer doesn't share the author's blind spots
- **Product mode** — a PRD path with metrics, rollout, and sign-offs alongside engineering blueprints
- **Jira support** — epics, stories, subtasks, and spikes, not just GitHub/Linear
- **Impact with rollback** — `/impact` maps what a change touches and writes the rollback plan, feeding verification rows back into the blueprint; the code sweep runs in an `impact-analyst` subagent so it doesn't flood your session
- **Debriefs** — closes the loop; lessons update the templates themselves
- **Shared config** — one `skills/shared/planning-config.md` drives folders, naming, tracker, and labels
- **Orchestrator** — `/groundwork` sizes the work and routes the chain

## Install

Groundwork skills use the open Agent Skills format (`SKILL.md`), so the same files work in Claude Code and Google Antigravity — only the destination folder differs.

### Claude Code

```bash
git clone https://github.com/YOUR_USERNAME/groundwork.git
cd groundwork
./install.sh          # macOS/Linux
.\install.ps1         # Windows PowerShell
```

Or paste into a Claude Code conversation:

```
Clone https://github.com/YOUR_USERNAME/groundwork, copy the skills/ folders
into ~/.claude/skills, and confirm each skill is installed.
```

### Google Antigravity

```bash
cd groundwork
./install-antigravity.sh      # macOS/Linux
.\install-antigravity.ps1     # Windows PowerShell
```

These copy the skills into `~/.gemini/config/skills` (global, all projects). To scope Groundwork to one project instead, copy `skills/*` into `<project>/.agents/skills/`. Antigravity also offers "Bring over my setup from other Agentic Developer Tools" during onboarding, which can import the skills from your Claude Code setup directly.

### Point Groundwork at ai-scrum-team (optional)

The build phase hands work to `ai-scrum-team`. Tell Groundwork where your copy lives:

```bash
export AI_SCRUM_TEAM_HOME="$HOME/path/to/ai-scrum-team"                          # macOS/Linux (add to your shell profile)
```
```powershell
[Environment]::SetEnvironmentVariable("AI_SCRUM_TEAM_HOME", "C:\path\to\ai-scrum-team", "User")   # Windows
```

Without it, Groundwork checks the project's `AGENTS.md` / `CLAUDE.md` for an `ai-scrum-team:` path, then asks once.

### Verify

- Claude Code: start a session and type `/shape` or say "I have an idea"
- Antigravity: run `/skills` to list loaded skills, then try `/groundwork`

## Repository Layout

```
skills/         one folder per skill: SKILL.md + references/
                plus shared/planning-config.md — folders, naming, tracker, labels
agents/         Claude Code subagents (stress-tester, impact-analyst), installed to ~/.claude/agents
examples/       a sample chain: idea → blueprint → backlog item
docs/           how the system works
```

## Using With Your Projects

Artifacts are written to your project's planning folder (`plans/` by default). Commit them — issue bodies link back to the blueprint's blob URL. Every blueprint defines verification before code is written; every build ends when those checks pass.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Skill improvements that come out of debriefs are welcome — that loop is the point.

## License

[MIT](LICENSE)

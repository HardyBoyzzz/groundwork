# Impact Trace Checklist

Single source of truth for the impact trace. Used by the `impact-analyst` subagent, and by the `impact` skill directly when no subagent is available.

## Locate the Change

The change can be a description, a spec, an issue, or a branch/diff (diffed against its base by the `impact` skill before delegating). Find the code it will modify with code search (symbols, routes, commands, tables, configs).

## Trace Outward

From each touched spot, follow what depends on it:

- **Callers and dependents** — what imports, calls, renders, queries, or schedules the touched code: routes, jobs, CLIs, UI, scripts.
- **Data & Schema** — schema changes, migrations, backfills, writes to existing records. Anything that changes or deletes existing data is the hardest to undo.
- **Contracts** — API and response shapes, exports and file formats, events and webhooks, CLI flags, env vars, config, URLs.
- **Data Lifecycle & Caching** — does the change invalidate server caches, break ISR revalidation cycles, trigger cache stampedes, or alter data freshness contracts?
- **Rate-Limits & Upstream Quotas** — does the change increase fan-out to external/free APIs, trigger IP throttling, or increase database connection overhead?
- **Failure Boundaries & Degradation** — if the modified component fails, does it degrade gracefully (e.g. cached fallback, boundary toast) or cascade into a white-screen crash for neighboring features?
- **Untested neighbors** — behavior sharing code with the change that no test exercises; check what tests actually call, not file names.
- **Outside the repo** — external services, cost, permissions, deploy or migration order, feature flags.

Stop at boundaries the change can't reach, and say where you stopped.

## Report

Use [report_template.md](report_template.md). Mark every item **confirmed** (file and line or symbol) or **inferred** (with the reason); list what you couldn't check.

Lead with the size and the one item that drives it, then:

- **Rollback plan** — how to undo the change, and what can't be undone (data writes, published contracts).
- **Failure & Cache Risks** — specific caching, rate-limit, and cascading failure warnings.
- **Spec feed** — at-risk behaviors the spec's verification section should cover, ready to paste.
- **Next step** — build directly, write a spec first, split into issues, or add tests for untested neighbors first.

Done means every touched area is confirmed with a code reference or labeled inferred, and the gaps are listed.

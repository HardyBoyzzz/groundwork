# Stress-Test Checks

Single source of truth for the stress-test lenses. Used by the `stress-tester` subagent, and by the `stress-test` skill directly when no subagent is available.

## Mode Detection

- **Mode A: Idea Stress-Test** — target is an `idea_<name>.md`, task brief, or conceptual proposal.
- **Mode B: Spec Audit** — target is a spec-class artifact (`blueprint_project.md`, `blueprint_<name>.md`, `prd_<name>.md`).

---

## Mode A: Idea Stress-Test Lenses

1. **The Pre-Mortem (6 Months Later):** Fast-forward 6 months. The product launched, but users churned or the creator abandoned it. Identify the top 3–4 specific failure modes that killed it.
2. **Value Trap & False Precision Risk:** Challenge mechanical scoring, naive algorithms, or oversimplified rules that could produce misleading outcomes or destroy user credibility.
3. **Retention & Stagnation Trap:** Probe the repeat-use loop. Does the screen look identical on Day 3 as Day 1? If data changes slowly (e.g. megacaps or quarterly filings), why would anyone return daily?
4. **External Dependency Brittleness:** Scrutinize upstream providers, free API limits, scraping fragility, and platform risk. What breaks when a provider rate-limits or changes its headers?
5. **The "Why Not Just..." Substitute Check:** Challenge differentiation against existing substitutes (free tools, spreadsheets, default platforms). Why will users actually switch and stay?
6. **Hardening Recommendations:** Produce concrete, tactical solutions for each identified trap (e.g., sector-relative benchmarks, dynamic momentum toggles, snapshot fallbacks, disclaimer framing).

Report format: [idea_review_template.md](idea_review_template.md).

---

## Mode B: Spec Audit Checks

Cite spec sections and relevant code for every finding.

1. **Testability:** Every success criterion has a concrete verification method that an agent or human can execute. Flag vague adjectives ("fast", "seamless", "robust") without measurable thresholds.
2. **Completeness:** Verification, NFRs, assumptions, milestones, and data contracts are explicitly present. Missing sections are findings, not blanks to fill silently.
3. **Data Contract & Caching Architecture:** Does the spec specify data freshness tolerances, caching layers (ISR, stale-while-revalidate, edge cache), and rate-limit defenses?
4. **Failure Modes & Fallback Boundaries:** Does the spec define graceful degradation for upstream API throttles, timeouts, missing/N/A metrics, and invalid user inputs without crashing?
5. **Sealed Rabbit Holes:** Are deceptively complex traps explicitly identified and walled off from v1?
6. **Trade-Off Fidelity:** Does the architecture strictly honor the user's priority order (e.g., Zero Cost > Time to Market > Freshness > Polish)?
7. **Consistency & Code Grounding:** Verify claims against actual files, schemas, and routes. Mark each claim **confirmed** (with file:symbol) or **contradicted** (with evidence).

Report format: [review_template.md](review_template.md).

---

## Verdicts

- **Ideas:** Viability Score (1–10) and the primary strategic risk.
- **Specs:** `Build-ready`, `Build-ready after listed fixes`, or `Needs another pass`.

Findings are grouped **Blocker** / **Should fix** / **Nit**, each citing the exact section and a suggested fix.

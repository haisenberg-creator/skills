# User Preferences

## Wiki Location

- On 2026-12-14, the user agreed to keep the Chief of Staff wiki in `.agents/wiki/` inside `haisenberg-creator/skills` (alongside `.agents/adr/` and `.agents/skills/`).

## Audit Scope

- On 2026-12-14, the user requested a full-repo audit of all ~66 skills in `haisenberg-creator/skills` covering three dimensions:
  1. Repo and manifest compliance (`AGENTS.md`, READMEs, `.claude-plugin/plugin.json`, docs sync, `ask-matt`, invocation config, em-dashes, link scripts).
  2. Overlap, redundancy, and pruning candidates across upstream and fork buckets.
  3. Skill authoring quality against `writing-for-agents`, fresh-context subagent rules, stale references, and bloat.
- On 2026-12-14, the user deferred a dedicated security and safety hygiene audit pass.

## Remediation Cadence

- On 2026-12-14, the user decided to delegate all proposed remediation tracks (Track 1 mechanical fixes, Track 2 ADR 0003 re-bucketing, Track 3 design portfolio cleanup and trigger tuning, plus tooling) in order, starting with Track 1.

## Related Pages

- [Wiki Index](./index.md)
- [Repo Compliance Baseline](./repo-compliance-baseline.md)
- [Portfolio Overlap and Triggers](./portfolio-overlap-and-triggers.md)
- [Skill Quality Findings](./skill-quality-findings.md)

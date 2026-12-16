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
- On 2026-12-16, after a 3-round grilling session, the user confirmed the Track 3 implementation plan:
  - Vendored design skills (`impeccable`, `taste-skill`, `emil-design-eng`, `landing-page-design`, `redesign-skill`) keep their bodies as shipped except for frontmatter, `agents/openai.yaml`, and in-place bug/contradiction/stale-ref fixes; user-invoked vendored monoliths stay unsplit, while `landing-page-design` remains a model-invoked exception with a narrowed trigger and bug fixes.
  - Retire `visual-prototype` and `redesign-skill` to `skills/deprecated/` (reversible); keep 6 model-invoked design skills (`impeccable`, `landing-page-design`, `build-awwwards-quality-sites`, `video-to-superprompt`, `gsap`, `threejs`) and 9 user-invoked design skills (`taste-skill`, `emil-design-eng`, `precision-prototype`, `3d-ultra-realistic-water`, `3d-underwater-god-rays`, `progressive-blur`, `design-first-ui-prompting`, `animation-on-scroll`, `pick-ui-library`).
  - Align `taste-skill` frontmatter `name: taste-skill`, keep `## The Design Flow` in `skills/engineering/ask-matt/SKILL.md`, and add a `Source` column to `skills/design/README.md`.
  - Centralize web-app Playwright gating in `skills/custom/verification-tiers/SKILL.md` (decided once at `to-spec`/`to-tickets` planning via `Verify: Journey` vs `Verify: tests only`).
  - Tighten `security-guidance` (security-only, ask before editing, dynamic default branch) and `commit-and-push` (drop "ship" trigger).

## Related Pages

- [Wiki Index](./index.md)
- [Repo Compliance Baseline](./repo-compliance-baseline.md)
- [Portfolio Overlap and Triggers](./portfolio-overlap-and-triggers.md)
- [Skill Quality Findings](./skill-quality-findings.md)

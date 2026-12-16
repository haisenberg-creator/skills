# Portfolio Overlap and Triggers

Source: Read-only Skill Overlap and Pruning Auditor subagent (`a03b70b8-961d-429d-b25a-954e937f1178`) run on 2026-12-14 against `haisenberg-creator/skills@d6d60fc`.

## Invocation Balance at `haisenberg-creator/skills@d6d60fc`

On 2026-12-14, 38 of 66 skills were model-invoked and 28 were user-invoked (`disable-model-invocation: true`). In `skills/design/`, 14 of 16 skills were model-invoked, creating heavy always-loaded description weight and multi-way trigger collisions.

## High-Overlap Clusters (2026-12-14)

1. **General Frontend, Landing Page, Redesign, and Polish (6-way CRITICAL collision)**:
   - `design/impeccable`, `design/taste-skill` (`design-taste-frontend`), `design/landing-page-design`, `design/redesign-skill` (`redesign-existing-projects`), `design/build-awwwards-quality-sites`, and `design/emil-design-eng` all ran as model-invoked skills at `haisenberg-creator/skills@d6d60fc`.
   - `landing-page-design` carried a hyper-greedy trigger claiming "ANY landing page, marketing site, web UI, page section, component, or prototype, even when the user does not mention design".
   - The cluster prescribed contradictory stacks (`motion/react` vs GSAP+Lenis vs vanilla blur keyframes; Solar vs Phosphor/Heroicons; `transition-all 700ms` vs `transform`/`opacity <300ms`).
2. **UI Prototyping and Variant Exploration (4-way HIGH overlap)**:
   - `engineering/prototype` (`UI.md`), `design/visual-prototype`, `design/impeccable` (`live`/`generate`), and `engineering/precision-prototype` overlapped on UI prototyping at `haisenberg-creator/skills@d6d60fc`.
   - `design/visual-prototype` duplicated `engineering/prototype/UI.md` and `impeccable` `live`/`generate`, while `engineering/precision-prototype` provided a distinct single-design iframe bake-to-code workbench.
3. **Batch Ticket Orchestration (2-way HIGH duplicate)**:
   - Fork-added `engineering/execute-tickets` duplicated upstream `engineering/implement-spec` at `haisenberg-creator/skills@d6d60fc`. The only unique behavior in `execute-tickets` was routing subagents using a ticket's `Required skills` field.
4. **Pre-Commit and Guardrails (2-way HIGH collision caused by `misc/` sync)**:
   - Because `sync-skills.ps1` copied `skills/misc/` into `.agents/skills/` at `haisenberg-creator/skills@d6d60fc`, frozen `misc/setup-pre-commit` collided with fork-only `custom/setup-guardrails`, and `misc/git-guardrails-claude-code` blocked `git push` in direct opposition to `engineering/commit-and-push`.
5. **Verification, TDD, and Bug Diagnosis (3-way MEDIUM collision)**:
   - `custom/verification-tiers` triggered broadly on bugs and features while mandating Playwright Journeys via `verify-web-app`, overlapping `engineering/tdd` and `engineering/diagnosing-bugs` and misfiring on non-web repositories.
6. **Motion and 3D Primitives (6 model-invoked skills)**:
   - `design/animation-on-scroll` overlapped `gsap`, `build-awwwards-quality-sites`, and `impeccable`; single-effect skills (`3d-ultra-realistic-water`, `3d-underwater-god-rays`, `progressive-blur`) added permanent prompt weight despite narrow triggers.

## ADR 0003 Bucket Isolation Drift (2026-12-14)

As of `haisenberg-creator/skills@d6d60fc`, five fork-added skills sat outside `skills/custom/` and `skills/design/`, weakening merge isolation against `mattpocock/skills`:

- `skills/create-github-release/` (stray root; candidate for `skills/custom/`)
- `skills/engineering/commit-and-push/` (candidate for `skills/custom/`)
- `skills/engineering/precision-prototype/` (candidate for `skills/design/` or `skills/custom/`)
- `skills/in-progress/grill-with-ui/` (candidate for `skills/custom/`)
- `skills/engineering/execute-tickets/` (candidate to fold `Required skills` routing into `implement-spec`, then retire)

## Candidate Consolidation Direction (Pending User Decision)

- Anchor general frontend design around `impeccable` plus tightly scoped specialists (`landing-page-design` narrowed to conversion copy/marketing offers, `build-awwwards-quality-sites` for explicit cinematic/GSAP sites), while retiring `redesign-skill` and `visual-prototype` and flipping heavy/niche skills (`taste-skill`, `emil-design-eng`, `3d-*`, `progressive-blur`, `precision-prototype`, `design-first-ui-prompting`) to user-invoked.
- Stop syncing `skills/misc/` into `.agents/skills/` so frozen upstream skills stay clean for merges without colliding at runtime.

## Track 1 Remediation Update (2026-12-14)

- **Superseded (Cluster 4 `misc/` live collision)**: On 2026-12-14 (working tree on top of `haisenberg-creator/skills@d6d60fc`), `sync-skills.ps1` was updated to exclude `misc/` and `deprecated/` and re-synced `.agents/skills/` (62 active skills, 0 `misc/` skills present), resolving the live `setup-pre-commit` vs `setup-guardrails` and `git-guardrails-claude-code` vs `commit-and-push` trigger collisions.
- **Still open for Track 2/3**: ADR 0003 re-bucketing of 5 fork-added skills, folding/retiring `execute-tickets`, and Track 3 design portfolio consolidation and trigger tuning.

## Track 2 Remediation Update (2026-12-14)

Source: Track 2 Re-Bucketing Engineer subagent (`4f0922db-6303-4ec9-b30a-01ec914d0afc`), committed at `haisenberg-creator/skills@c217673` on 2026-12-14:

- **Superseded (Cluster 3 `execute-tickets` duplicate)**: `Required skills` subagent routing was folded into `skills/engineering/implement-spec/SKILL.md` (Step 4), and `skills/engineering/execute-tickets/` was deleted.
- **Superseded (ADR 0003 bucket isolation drift)**: All 5 fork-added skills were isolated from upstream buckets (`create-github-release`, `commit-and-push`, `grill-with-ui` moved to `skills/custom/`; `precision-prototype` moved to `skills/design/`; `execute-tickets` retired). Upstream `engineering/` (20) and `in-progress/` (9) returned to 100% upstream skill membership.
- **Still open for Track 3**: Design skill saturation (Cluster 1, 2, 6), `verification-tiers` web-app scoping (Cluster 5), and `taste-skill`/`redesign-skill` folder-vs-name alignment.

## Track 3 Remediation Update (2026-12-16)

Sources: Track 3a (`04acd16`), Track 3b (`cd663fb`), and Track 3c (`ccacce4`) on 2026-12-16:

- **Superseded (Cluster 1 and 6 design collision)**: Active `skills/design/` dropped from 17 to 15 (`visual-prototype` and `redesign-skill` moved to `skills/deprecated/`), with **6** model-invoked skills (`impeccable` for general UI/redesign/polish, `landing-page-design` narrowed to conversion marketing landings, `build-awwwards-quality-sites` for explicit cinematic sites, `video-to-superprompt`, `gsap`, `threejs`) and **9** user-invoked specialists (`taste-skill`, `emil-design-eng`, `precision-prototype`, `pick-ui-library`, `design-first-ui-prompting`, `animation-on-scroll`, `progressive-blur`, `3d-ultra-realistic-water`, `3d-underwater-god-rays`). `ask-matt` `## The Design Flow` was rewritten to match.
- **Superseded (Cluster 5 Playwright gating)**: `skills/custom/verification-tiers/SKILL.md` now gates Playwright Journeys (`verify-web-app`) strictly to repos serving a browser UI. Planning skills (`to-spec`, `to-tickets`) emit `Verify: ... + Journey` vs `Verify: ... | tests only` once, and `implement`, `implement-spec`, and `code-review` honor that `Verify:` line.
- **Superseded (Cluster 7/8 trigger bleed)**: `skills/custom/security-guidance/SKILL.md` triggers only on explicit security/OWASP/hardening requests (excluding general `code-review`), asks before editing code, and detects the default branch dynamically; `skills/custom/commit-and-push/SKILL.md` dropped `"ship"` so `create-github-release` owns release triggers.

## Related Pages

- [Wiki Index](./index.md)
- [Repo Compliance Baseline](./repo-compliance-baseline.md)
- [Skill Quality Findings](./skill-quality-findings.md)

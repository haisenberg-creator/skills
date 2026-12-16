# Repo Compliance Baseline

Source: Read-only Repo Compliance Auditor subagent (`2bc9f7d8-177e-42bf-b917-039e68a4d691`) run on 2026-12-14 against `haisenberg-creator/skills@d6d60fc` (merge-base with `mattpocock/skills@dc4eb4d`).

## Inventory at `haisenberg-creator/skills@d6d60fc`

On 2026-12-14, `haisenberg-creator/skills@d6d60fc` held 66 skills across 6 populated buckets plus 1 stray top-level directory (`skills/create-github-release/`):

- `skills/engineering/`: 23 skills (20 upstream, 3 fork-added: `commit-and-push`, `execute-tickets`, `precision-prototype`).
- `skills/productivity/`: 7 skills (all upstream).
- `skills/in-progress/`: 10 skills (9 upstream, 1 fork-added: `grill-with-ui`).
- `skills/misc/`: 4 skills (all upstream, frozen per `SCOPE.md`).
- `skills/deprecated/`: 0 skills.
- `skills/custom/`: 5 skills (all fork-only per ADR 0003).
- `skills/design/`: 16 skills (all fork-only per ADR 0003).
- `skills/create-github-release/`: 1 stray fork-only skill outside any bucket.

At `haisenberg-creator/skills@d6d60fc`, 10 upstream `SKILL.md` files carried semantic fork edits under ADR 0003 (`ask-matt`, `code-review`, `grill-with-docs`, `implement`, `implement-spec`, `retro`, `setup-matt-pocock-skills`, `to-spec`, `to-tickets`, `grilling`).

## Critical Compliance Failures (2026-12-14)

1. **UTF-8 BOMs broke frontmatter validation**: As of `haisenberg-creator/skills@d6d60fc`, `node scripts/check-frontmatter.mjs` failed with exit code 1 because 12 `skills/design/*/SKILL.md` files began with a UTF-8 BOM (`0xFEFF`).
2. **Stray top-level skill**: As of `haisenberg-creator/skills@d6d60fc`, `skills/create-github-release/SKILL.md` sat directly under `skills/` instead of a bucket folder.
3. **`execute-tickets` manifest and routing drift**: As of `haisenberg-creator/skills@d6d60fc`, `skills/engineering/execute-tickets` lived in the promoted `engineering/` bucket (30 promoted skills on disk) but was absent from `.claude-plugin/plugin.json` (29 entries), top-level `README.md` (29 entries), and `skills/engineering/ask-matt/SKILL.md`.
4. **Incomplete promoted docs pages**: As of `haisenberg-creator/skills@d6d60fc`, `docs/engineering/commit-and-push.md` missed `## Common questions` and contained a forbidden `Quickstart` install command plus a broken upstream GitHub source link; `docs/engineering/execute-tickets.md` missed `## Common questions`, `## It's working if`, and the `ask-matt` link.
5. **Missing fresh-context subagent instruction**: As of `haisenberg-creator/skills@d6d60fc`, `skills/in-progress/grill-with-ui/SKILL.md` dispatched a background draw subagent without instructing a fresh context window. (In fork-only `skills/design/impeccable/reference/`, `layout.md`, `typeset.md`, and `live.md` also omitted explicit fresh-context wording.)
6. **User-invoked Codex parity gap**: As of `haisenberg-creator/skills@d6d60fc`, three skills set `disable-model-invocation: true` without an `agents/openai.yaml` (`policy.allow_implicit_invocation: false`): `skills/in-progress/software-factory` (upstream), `skills/design/pick-ui-library`, and `skills/design/visual-prototype`.
7. **Windows sync script and preset drift**: As of `haisenberg-creator/skills@d6d60fc`, `sync-skills.ps1` copied all 66 skills (including all 4 `misc/` skills) into `<repo>/.agents/skills/` as raw copies rather than symlinks, diverging from `scripts/link-skills.sh` (which excluded `misc/` and `deprecated/`). In `presets.json`, the `default` preset omitted `custom/setup-guardrails`, `custom/verification-tiers`, and `custom/verify-web-app` even though `default` engineering skills called them directly.

## Secondary Warnings (2026-12-14)

- **Folder vs frontmatter `name` mismatches**: As of `haisenberg-creator/skills@d6d60fc`, `skills/design/taste-skill/SKILL.md` declared `name: design-taste-frontend` and `skills/design/redesign-skill/SKILL.md` declared `name: redesign-existing-projects`, causing inconsistent references across `ask-matt`, `to-tickets`, `execute-tickets`, and `presets.json`.
- **Missing `agents/openai.yaml` on model-invoked skills**: 12 additional skills lacked `agents/openai.yaml` (`engineering/commit-and-push`, `engineering/precision-prototype`, stray `create-github-release`, and 9 skills in `design/`).
- **Missing bucket README**: `skills/custom/README.md` did not exist at `haisenberg-creator/skills@d6d60fc`.
- **Em-dashes (`U+2014`)**: Zero remained in any `SKILL.md`, `README.md`, `docs/engineering/*`, `docs/productivity/*`, or `.agents/adr/*` at `haisenberg-creator/skills@d6d60fc`. Eleven occurrences remained in fork-added docs/templates (`docs/agents/domain.md`: 4, `docs/agents/issue-tracker.md`: 5, `.agents/rules/pro-max-design.md`: 1, `skills/engineering/setup-matt-pocock-skills/pro-max-design.template.md`: 1), plus 104 upstream-inherited in `CHANGELOG.md` and 12 in `skills/design/` JS/HTML/JSON demo/script files.
- **Manifest and install block minor drift**: `README.md` Copilot install block diverged in whitespace from `.agents/install-block.md`; `.claude-plugin/marketplace.json` dropped upstream's top-level `"description"`; `docs/productivity/wait-what.md` omitted `## Common questions` (upstream-inherited).
- **Validation tooling friction**: On 2026-12-14, `claude` CLI was unavailable on the Windows host, so `claude plugin validate . --strict` could not run; `node scripts/sync-plugin-version.mjs --check` passed at version `1.3.2`.

## Track 1 Remediation Update (2026-12-14)

Sources: Track 1A subagent (`96dd5dc8-bb16-44d8-8bdf-5b7eb7d0b086`) and Track 1B subagent (`476ec7eb-288d-4d87-b308-8b7e90d64852`), committed at `haisenberg-creator/skills@2e3580e` on 2026-12-14:

- **Superseded (BOM failure #1)**: All 12 `skills/design/*/SKILL.md` UTF-8 BOMs were stripped; `node scripts/check-frontmatter.mjs` exited `0` (`All SKILL.md frontmatter parses.`).
- **Superseded (Fresh-context gap #5)**: Explicit fresh-context wording was added to `skills/in-progress/grill-with-ui/SKILL.md` and `skills/engineering/wayfinder/SKILL.md:77`.
- **Superseded (Codex user-invoked parity #6)**: `agents/openai.yaml` files with `policy.allow_implicit_invocation: false` were added for `in-progress/software-factory`, `design/pick-ui-library`, `design/visual-prototype`, and `create-github-release` (now user-invoked). Model-invoked `agents/openai.yaml` files were also added for `engineering/commit-and-push` and `engineering/precision-prototype`.
- **Superseded (Windows sync and preset drift #7)**: `sync-skills.ps1` was updated to exclude `deprecated`, `misc`, and `node_modules`, and re-run to sync 62 active skills to `.agents/skills/` (0 `misc/` leaked). `presets.json` `default` received `setup-guardrails`, `verification-tiers`, and `verify-web-app`.
- **Discovered invariant (`presets.json` + `cli/index.js`)**: On 2026-12-14, Track 1B verified that `cli/index.js` (`findSkillSourceDir`) matches `presets.json` entries by bare skill directory name (`entry.name === skillName`), not bucket-prefixed paths.
- **Superseded (Missing `skills/custom/README.md` and 11 fork em-dashes)**: Created `skills/custom/README.md` and rewrote all 11 em-dashes in `docs/agents/domain.md`, `docs/agents/issue-tracker.md`, `.agents/rules/pro-max-design.md`, and `pro-max-design.template.md`.
- **Still open for Track 2/3**: Stray `skills/create-github-release/` placement, `execute-tickets` manifest/docs/router drift, `docs/engineering/commit-and-push.md` compliance, `taste-skill`/`redesign-skill` folder-vs-name mismatches, and `marketplace.json` description.

## Track 2 Remediation Update (2026-12-14)

Source: Track 2 Re-Bucketing Engineer subagent (`4f0922db-6303-4ec9-b30a-01ec914d0afc`), committed at `haisenberg-creator/skills@c217673` on 2026-12-14:

- **Superseded (Stray skill #2)**: Moved `skills/create-github-release/` to `skills/custom/create-github-release/`. Zero stray folders remained under `skills/`.
- **Superseded (`execute-tickets` drift #3 and promoted docs failures #4)**: Folded `Required skills` subagent routing into `skills/engineering/implement-spec/SKILL.md`, deleted `skills/engineering/execute-tickets/` and `docs/engineering/execute-tickets.md`, moved `commit-and-push` and `grill-with-ui` to `skills/custom/`, moved `precision-prototype` to `skills/design/`, and deleted fork-only `docs/engineering/commit-and-push.md` and `docs/engineering/precision-prototype.md`.
- **Superseded (Manifest and README parity)**: `.claude-plugin/plugin.json`, top-level `README.md`, `skills/engineering/README.md` (20), `skills/productivity/README.md` (7), and `docs/{engineering,productivity}/` reached 1-to-1 parity across all 27 promoted upstream skills. Top-level `"description"` was restored in `.claude-plugin/marketplace.json`.
- **Bucket inventory after Track 2 (65 total, 61 synced to `.agents/skills/`)**: `engineering/` 20, `productivity/` 7, `in-progress/` 9, `misc/` 4, `deprecated/` 0, `custom/` 8, `design/` 17. All bucket `README.md` files and `presets.json` matched on disk 1-to-1.
- **Still open for Track 3 and tooling**: `taste-skill`/`redesign-skill` folder-vs-name mismatches, design portfolio consolidation and trigger tuning, unconditional Playwright gating for non-web repos, and a unified `scripts/audit-skills.mjs` compliance script.

## Track 3 Remediation Update (2026-12-16)

Sources: Track 3a (`28b8ecaa-842e-480e-9d6f-07e47145c3fa`, `ef28a776-4557-44b9-a717-8da85ca68a34`) committed at `haisenberg-creator/skills@04acd16`, Track 3b (`e92fd844-d9a9-44bb-80a6-a454cd3d0485`) committed at `haisenberg-creator/skills@cd663fb`, and Track 3c (`db34531e-9a50-41f0-8478-1e2e4275af5e`) committed at `haisenberg-creator/skills@ccacce4` on 2026-12-16:

- **Superseded (folder vs frontmatter name mismatch)**: Renamed `taste-skill` frontmatter `name:` to `taste-skill` and updated `skills/engineering/to-tickets/SKILL.md` (`design-taste-frontend` -> `taste-skill`); retired `redesign-skill` and `visual-prototype` into `skills/deprecated/` (`skills/deprecated/README.md` updated).
- **Superseded (`skills/design/` `agents/openai.yaml` parity)**: All 15 remaining active `skills/design/` skills carry matching `agents/openai.yaml` files (6 model-invoked, 9 user-invoked with `allow_implicit_invocation: false`). Added a `Source` provenance column to `skills/design/README.md`.
- **Bucket inventory at `haisenberg-creator/skills@ccacce4`**: 65 total skills across buckets (`engineering/` 20, `productivity/` 7, `in-progress/` 9, `misc/` 4, `deprecated/` 2, `custom/` 8, `design/` 15), with **59** active skills synced in `.agents/skills/` (0 `misc/`, 0 `deprecated/`, 0 stale retired folders).
- **Still open for Track 4 / future**: Unified `scripts/audit-skills.mjs` compliance script, plus upstream `in-progress/chief-of-staff` cross-bucket links and `grill-with-ui` 502-line progressive disclosure (if desired later).

## Related Pages

- [Wiki Index](./index.md)
- [Portfolio Overlap and Triggers](./portfolio-overlap-and-triggers.md)
- [Skill Quality Findings](./skill-quality-findings.md)

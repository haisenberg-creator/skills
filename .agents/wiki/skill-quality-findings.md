# Skill Quality Findings

Sources:

- Core Skill Quality Auditor subagent (`54127e52-5829-4220-b910-fb0b7a8d6975`) covering `engineering/`, `productivity/`, `in-progress/`, and `misc/` on 2026-12-14 against `haisenberg-creator/skills@d6d60fc`.
- Fork Skill Quality Auditor subagent (`badef75a-dde5-4e19-8273-9110f17752aa`) covering `custom/`, `design/`, and stray `create-github-release/` on 2026-12-14 against `haisenberg-creator/skills@d6d60fc`.

## Runtime-Breaking Bugs Identified at `haisenberg-creator/skills@d6d60fc`

1. **`skills/design/taste-skill/SKILL.md:699,743,756,1000`**: A blind em-dash replacement corrupted the anti-em-dash rule into banning commas (`, `), instructing the agent to fail Pre-Flight Check if any comma appears in user-visible output.
2. **`skills/create-github-release/SKILL.md:85,95,103`**: Step 4 runs `gh release create <tag> --generate-notes --draft` and Step 5 runs `gh release create <tag> ...` again on the same tag, guaranteeing failure; Step 4 also requires notes saved to a file without writing one, and the skill omits `disable-model-invocation: true` despite publishing public releases.
3. **`skills/engineering/grill-with-docs/SKILL.md:3,7,9`**: Fork-added line 9 forbids using write tools or editing files, directly contradicting line 3 and line 7 (`domain-modeling`), whose purpose is writing `GLOSSARY.md` and ADRs.
4. **`skills/engineering/commit-and-push/SKILL.md:12-18`**: Step 1 runs `git pull --rebase` before staging and committing local changes, which fails on dirty working trees unless `--autostash` is passed or commits happen first.
5. **`skills/engineering/execute-tickets/SKILL.md:27`**: Instructs a subagent to invoke `implement`, which sets `disable-model-invocation: true` and cannot be invoked by a subagent via the Skill tool per `.agents/invocation.md`.
6. **`skills/custom/run-local-mobile/SKILL.md:24-28,34,37,50`**: Hardcodes Antigravity-only `IsDaemon: true`, skips starting a LAN-bound server if localhost-only is occupied, passes invalid `--host 0.0.0.0` to Next.js in Step 3, and picks the first non-internal IPv4 interface (often a WSL/Hyper-V/Docker virtual adapter on Windows).
7. **`skills/design/animation-on-scroll/SKILL.md:48-51,107`**: Documents `once = false` replay mode, but the observer callback never removes `.animate` on exit; lacks `prefers-reduced-motion` handling so elements can freeze invisible.
8. **`skills/design/3d-underwater-god-rays/SKILL.md:67,73`**: Unescaped `|` characters in math expressions break the constants markdown table.

## Severe Bloat and Structural Outliers (2026-12-14)

Median `SKILL.md` length in core upstream buckets was 66.5 lines at `haisenberg-creator/skills@d6d60fc`. Top monoliths needing progressive disclosure or trimming:

- `skills/design/taste-skill/SKILL.md`: 1,309 lines (90.7 KB, ~22k tokens), multiple internal contradictions, nonexistent `skills/taste-skill/blocks/` reference (`:919`).
- `skills/design/emil-design-eng/SKILL.md`: 685 lines (28.1 KB), promo greeting trap (`:8-14`), no trigger branches in `description`, contradicts `<300ms` rule with 400ms toasts.
- `skills/in-progress/grill-with-ui/SKILL.md`: 502 lines, references legacy `CONTEXT.md` (`:386`), omits fresh-context subagent rule, Claude/POSIX-coupled (`Monitor`, `TaskStop`, `nohup`).
- `skills/design/landing-page-design/SKILL.md`: 409 lines, hyper-greedy `description`, recommends `transition-all duration-700`, omits `prefers-reduced-motion`, broken companion claim with `redesign-skill`.
- `skills/design/progressive-blur/SKILL.md`: 286 lines (122-line duplicated top/bottom CSS, missing `-webkit-` prefixes, 5.6 MB demo images).
- `skills/engineering/pr/SKILL.md`: 170 lines (112 lines of inline visual examples).
- `skills/productivity/teach/SKILL.md`: 140 lines (contradicts itself on self-contained HTML vs external `./assets/`, and on whether lessons will be revisited).

## Broken References, Recursion, and Portability Traps (2026-12-14)

- **Cross-bucket relative paths**: `skills/in-progress/chief-of-staff/SKILL.md:21-24` used `../retro/SKILL.md`, `../to-spec/SKILL.md`, `../to-tickets/SKILL.md`, and `../implement-spec/SKILL.md`, which break in-repo because `../` resolves to `skills/in-progress/` rather than `skills/engineering/` and bypass `disable-model-invocation`.
- **Nested subagent recursion**: `skills/engineering/wayfinder/SKILL.md:77,115` spawned a subagent to invoke `research`, which itself spawns a background agent; line 77 also omitted fresh-context wording.
- **Wrong names in router**: `skills/engineering/ask-matt/SKILL.md:89-90` and `setup-matt-pocock-skills/SKILL.md:34` referenced folder names `/taste-skill` and `/redesign-skill` instead of frontmatter names `design-taste-frontend` and `redesign-existing-projects`.
- **Nonexistent sibling skills**: `3d-ultra-realistic-water` (`shaders-cursor-ripples`), `3d-underwater-god-rays` (`3d-sky-rays`, `3d-wood-lighting-scorecard`), `visual-prototype` (`review-animations`, `improve-animations`).
- **Hardcoded local paths and binary downloads**: `3d-underwater-god-rays/demo/build.mjs:17-20` (`../../../../../HTML Pages/tanco-assets`), `3d-ultra-realistic-water/demo/build.mjs:15` (`../../../pirate-ship-sunset.html`), `impeccable/SKILL.md` (892-char description, 67 `.agents/skills/impeccable` refs, 41 `$impeccable` Codex refs, untested Windows `.cmd` that auto-downloads `.exe` from GitHub).
- **Orphaned companion files**: `design-first-ui-prompting/` (`ARTICLE.md`, `REFERENCES.md`), `gsap/` (`REFERENCES.md`), and `threejs/` (`REFERENCES.md`) were never linked from their `SKILL.md`.
- **Unconditional web-app coupling**: Fork edits in `implement`, `implement-spec`, `to-spec`, `to-tickets`, and `code-review` unconditionally required Playwright Journeys (`verify-web-app`, `e2e/.evidence/`), even in non-web repositories.
- **Windows/POSIX gaps**: `video-to-superprompt` (`/tmp/video-frames`, `$VIDEO`, assumes `ffmpeg`), `wizard`, `diagnosing-bugs`, `claude-handoff`, `misc/git-guardrails-claude-code` (undeclared `jq`), and `misc/migrate-to-shoehorn` (`grep -r` without path).

## Bucket Grades and `in-progress/` Maturity Pulse (2026-12-14)

- `productivity/` (7 skills): Grade A- (cleanest bucket; only `teach` has internal contradictions).
- `engineering/` (23 skills): Grade B (upstream core strong; defects concentrated in fork-added skills and fork edits).
- `custom/` (5 skills): Grade B+ (`verify-web-app` and `setup-guardrails` strong; `run-local-mobile` has 4 bugs).
- `in-progress/` (10 skills): Grade B-. Promotion-ready: `perfect-docs`, `setup-ts-deep-modules` (fix "four" vs "five" rules), `software-factory` (add `agents/openai.yaml`). Solid: `writing-fragments`, `writing-beats`, `writing-shape` (deduplicate `## Grounding`). Early/WIP: `loop-me`, `claude-handoff`, `chief-of-staff`, `grill-with-ui`.
- `design/` (16 skills): Grade C (high variance; 3D shaders and `pick-ui-library` solid, while `taste-skill`, `landing-page-design`, `emil-design-eng`, and `animation-on-scroll` carry severe bugs or bloat).
- `misc/` (4 skills): Grade C+ (appropriately frozen per `SCOPE.md`).

## Track 1 Remediation Update (2026-12-14)

Sources: Track 1A subagent (`96dd5dc8-bb16-44d8-8bdf-5b7eb7d0b086`) and Track 1B subagent (`476ec7eb-288d-4d87-b308-8b7e90d64852`), committed at `haisenberg-creator/skills@2e3580e` on 2026-12-14:

- **Superseded (all 8 runtime-breaking bugs)**:
  1. `skills/design/taste-skill/SKILL.md`: Fixed corrupted comma-ban wording on lines 699, 743, 749, 756, 1000 and clarified curly vs straight quotes on line 366.
  2. `skills/create-github-release/SKILL.md`: Replaced double `gh release create` with `gh api .../generate-notes` written to a temp file and single release creation; added `disable-model-invocation: true` and `Call the Skill tool with "commit-and-push"`.
  3. `skills/engineering/grill-with-docs/SKILL.md`: Narrowed line 9 read-only guard to forbid application/project code edits while allowing `GLOSSARY.md` and ADR edits via `domain-modeling`.
  4. `skills/engineering/commit-and-push/SKILL.md`: Reordered Steps 1-4 so audit, stage, and commit precede `git fetch` / `git pull --rebase`.
  5. `skills/engineering/execute-tickets/SKILL.md`: Replaced invalid subagent call to user-invoked `implement` with direct workflow instructions.
  6. `skills/custom/run-local-mobile/SKILL.md`: Removed Antigravity-only `IsDaemon: true`, fixed `LOCALHOST_ONLY` vs LAN probe, fixed Next.js `-H 0.0.0.0`, and filtered virtual NICs on Windows (verified live on host `Wi-Fi` adapter).
  7. `skills/design/animation-on-scroll/SKILL.md`: Fixed `once = false` replay removal of `.animate` and added `@media (prefers-reduced-motion: reduce)` safeguard.
  8. `skills/design/3d-underwater-god-rays/SKILL.md`: Escaped `\|` pipes in constants table rows (lines 67 and 73).
- **Still open for Track 2/3**: Monolith bloat (`taste-skill`, `emil-design-eng`, `grill-with-ui`, `landing-page-design`), `chief-of-staff` cross-bucket relative links, `wayfinder` nested `research` recursion, nonexistent sibling refs, and unconditional Playwright coupling in non-web repos.

## Track 3 Remediation Update (2026-12-16)

Sources: Track 3a (`04acd16`) and Track 3b/3c (`cd663fb`, `ccacce4`) on 2026-12-16:

- **Superseded (vendored contradictions and traps)**: Fixed `impeccable` truncated description; fixed `landing-page-design` (`transition-[transform,opacity]`, `prefers-reduced-motion`, hyphen ban clarification, `impeccable` companion ref, list formatting); fixed `taste-skill` (`name: taste-skill`, `transition: all` -> `transform`/`opacity`, `window.matchMedia` in GSAP skeletons, aligned scroll-cue and header rules, removed missing `blocks/` path); fixed `emil-design-eng` (removed `animations.dev` promo refusal trap, aligned 250ms toast with `<300ms` rule, updated `framer-motion` import to `motion/react`). Vendored monoliths (`taste-skill`, `emil-design-eng`) were switched to user-invoked so size is opt-in.
- **Superseded (owned design quality fixes)**: Collapsed `progressive-blur` duplicated CSS with `-webkit-` prefixes; replaced `gsap` global `ScrollTrigger.getAll()` kill with `gsap.context()` and `gsap.matchMedia()`; added GPU disposal, `document.hidden`, resize guard, and reduced-motion to `threejs`; removed nonexistent sibling skill refs and hardcoded author paths in `3d-ultra-realistic-water` and `3d-underwater-god-rays` `demo/build.mjs`; linked `REFERENCES.md` in `gsap`, `threejs`, and `design-first-ui-prompting` and deleted stale `ARTICLE.md`; added cross-platform temp dir and `ffmpeg`/`ffprobe` checks to `video-to-superprompt`; clarified `build-awwwards-quality-sites` `Aura.build` and Skill-tool usage.
- **Superseded (unconditional Playwright coupling)**: Gated `verify-web-app` Journeys to browser-UI repos via `verification-tiers`, `to-spec`, `to-tickets`, `implement`, `implement-spec`, and `code-review`.
- **Still open (non-design / upstream)**: `grill-with-ui` 502L progressive disclosure, `chief-of-staff` cross-bucket `../` links, `wayfinder` nested `research` recursion, and `teach` internal contradictions.

## Related Pages

- [Wiki Index](./index.md)
- [Repo Compliance Baseline](./repo-compliance-baseline.md)
- [Portfolio Overlap and Triggers](./portfolio-overlap-and-triggers.md)

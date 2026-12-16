---
name: verification-tiers
description: Select a verification tier and enforce the test budget (0, 1, or 1 to 3 tests), adding a Playwright Journey proof only for web apps with a browser UI. Use when planning specs or tickets, deciding what tests or runtime verification a change needs, or following a Verify contract.
---

# Verification Tiers

Every change owes runtime proof, not an unbounded pile of unit tests. Separate **Tests** (unit and integration tests, capped by the **Test budget**) from **Journeys** (Playwright scripts that drive a **Feature map** entry in the real browser, updated in place and never counted against the test budget).

## Browser UI Rule

Playwright Journeys (`Call the Skill tool with "verify-web-app"`) apply **only when the repository serves a browser UI** (a web app with rendered pages/routes) and the change affects UI or user flows.

For CLIs, backend libraries, scripts, docs/skills repos, or changes with no browser UI, the tier's automated unit/integration tests are the proof (`tests only`, or `0 tests` with typecheck, lint, or manual/command check for Tier 1).

## The Three Tiers

Pick the lowest tier that proves the change works:

| Tier   | Label                   | When to use                                                                           | Test budget                                                                                                                                                                            | Runtime proof                                                                                                 |
| ------ | ----------------------- | ------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| Tier 1 | `tier 1 (runtime-only)` | Visual, layout, copy, styling, or simple wiring with no branching domain logic        | **0 new tests**                                                                                                                                                                        | Typecheck + lint + existing tests (+ Playwright **Journey** when `+ Journey` applies, else manual/lint check) |
| Tier 2 | `tier 2 (regression)`   | Bug fix in logic, state, API boundary, or edge case                                   | **1 failing regression test** at the public behavior seam (red before green), or **0** with the reason documented in the completion report when no testable seam can reproduce the bug | Typecheck + lint + existing tests (+ Playwright **Journey** when `+ Journey` applies)                         |
| Tier 3 | `tier 3 (seam)`         | Feature with real branching logic, state machine, auth, data mutation, or calculation | **1 to 3 behavior tests** at the highest public seam                                                                                                                                   | Typecheck + lint + existing tests (+ Playwright **Journey** when `+ Journey` applies)                         |

## The `Verify:` Line

Tickets and verification plans declare the contract on one line, choosing `+ Journey` or `| tests only` based on the Browser UI Rule:

- **Web app with browser UI (`+ Journey`):**
  - **Tier 1:** `**Verify:** Tier 1 (runtime-only, 0 tests) + Journey · journey: <feature> · proof: <observable end state>`
  - **Tier 2 and Tier 3:** `**Verify:** Tier <2|3> (<regression: 1 test|seam: 1-3 tests>) + Journey · seam: <public interface under test> · journey: <feature> · proof: <observable end state>`
- **Non-web repo or no browser UI (`tests only`):**
  - **Tier 1:** `**Verify:** Tier 1 (runtime-only, 0 tests) | tests only (manual/lint check) · proof: <typecheck/lint/command check>`
  - **Tier 2 and Tier 3:** `**Verify:** Tier <2|3> (<regression: 1 test|seam: 1-3 tests>) | tests only · seam: <public interface under test> · proof: <passing seam test + typecheck/lint>`

When a ticket declares `seam:`, treat that seam as pre-agreed with the user for `tdd`. Do not pause to re-confirm it.

## When No `Verify:` Line Exists

- **Interactive session** (direct user request or `/implement` without a ticket): before writing any test or production code, check whether the repository serves a browser UI, output a 2-line **Verification Plan** (the `Verify:` line using `+ Journey` or `| tests only`, plus one sentence on why that tier fits) and wait for the user's confirmation.
- **Unattended run** (`implement-spec` on a ticket missing `Verify:`): check whether the repository serves a browser UI, pick the lowest tier that proves the ticket's acceptance criteria (with `+ Journey` or `| tests only`), record the chosen `Verify:` line in your completion report, and proceed without blocking.

## Hard Guardrails

- **Stop at the budget.** Once the tier's test budget (0, 1, or 1 to 3) is reached, write no more unit or integration tests. Never write tests per touched file.
- **Test behavior at the seam.** Assert observable outputs at the named public interface using independent expected values. Do not mock internal collaborators or write tautological assertions that mirror the implementation.
- **Honor the proof mode.** When `Verify:` includes `+ Journey`, unit tests never substitute for running the feature's Playwright **Journey**: Call the Skill tool with "verify-web-app". When `Verify:` specifies `tests only` (or `0 tests` / manual/lint check for Tier 1), do not call `verify-web-app`; the tier's automated tests and checks are the proof.

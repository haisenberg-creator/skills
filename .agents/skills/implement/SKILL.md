---
name: implement
description: "Implement a piece of work based on a spec or set of tickets."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

If the ticket or spec includes a `Verify:` line, honor its tier, test budget, `seam:`, and proof mode directly. Only call the Skill tool with "verification-tiers" if no `Verify:` line was specified (to check whether the repository serves a browser UI and confirm a 2-line verification plan with the user).

For Tier 2 (`regression`) and Tier 3 (`seam`), call the Skill tool with "tdd" using the declared `seam:` as pre-agreed, and stop once the tier's test budget is reached. For Tier 1 (`runtime-only`), skip `tdd`.

Run typechecking and lint regularly, single test files regularly, and the full test suite once at the end.

If `Verify:` calls for a Journey (`+ Journey`), call the Skill tool with "verify-web-app" to run the feature's Playwright Journey and capture screenshot proof in `e2e/.evidence/`. Otherwise (`tests only`), skip `verify-web-app`; the passing automated tests and checks are the proof.

Once done, commit your work to the current branch.

Then call the Skill tool with "code-review" to review the work. Commit any fixes on top.

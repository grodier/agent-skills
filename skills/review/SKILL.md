---
name: review
description: Review a diff before a PR is opened, or anyone's PR when asked: does it work and match the ask, then design, tests, comments and repo conventions.
version: 0.1.0
---

Judge a change against what was asked and how this codebase should grow. Bugs found by the built-in code review stay there; this review owns fit, design and craft. Load `plain-language` for the findings.

## Inputs

- **The diff**: the working branch against its base, or the named PR.
- **The ask**: the linked issue and its acceptance checks, and the spec it belongs to. Without one, take the PR description as the ask and say so.
- **The conventions**: the doc named by the repo's `## Agent skills` block, plus its glossary and ADRs.

Run in a fresh subagent when called from a build, so the reviewer sees only these.

## Axes, in order

Stop deeper axes from burying a failure on an earlier one.

1. **Works and matches the ask.** Each acceptance check is met and its evidence is real (test exists and asserts it; screenshot shows it). Nothing out of scope slipped in. Behaviour the ask implies but didn't state is handled or flagged.
2. **Design.** Logic sits behind a public interface that can be tested without its internals. Dependencies are passed in rather than reached for (inversion of control, dependency injection) where that makes testing or change easier. Repetition is removed where the copies would change together, and left where they would drift apart. Say what should be refactored, now or as a follow-up, and why.
3. **Tests.** Each test goes through the public interface and would fail if the behaviour broke and survive a refactor that kept it. Expected values come from an independent source, never recomputed from the code (a **tautology**). Tests pinned to markup, class names or private helpers are findings.
4. **Comments and docs.** Comments only on public API, saying why, never what. No narration of the change, no history, no restating the code. New docs only where a reader would otherwise be stuck; the PR holds the rest.
5. **Conventions.** Every rule in the conventions doc, glossary terms used for names, ADRs respected or explicitly superseded.

## Findings

Each finding: file and line, what is wrong, why it matters, and a disposition:
- **fix**: must change before merge.
- **consider**: worth changing; the author decides.
- **check**: mechanical enough for a linter or test; name the rule. `/retro` collects these.

Lead with a one-line verdict: ready, ready after fixes, or rethink (with the reason).

Done when every axis has been applied to every changed file, and each finding carries a disposition. On another person's PR, post comments only when the user asks; otherwise reply with the findings.

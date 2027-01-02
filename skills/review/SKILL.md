---
name: review
description: Review a diff before a PR is opened, or anyone's PR when asked: does it work and match the ask, then design, tests, comments and repo conventions, with separate passes for comments and for over-engineering.
version: 0.9.0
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
2. **Design.** Organisation, naming and over-engineering get their own pass, below. This axis owns interfaces and dependencies: logic sits behind a public interface that can be tested without its internals. Dependencies are passed in rather than reached for (inversion of control, dependency injection) where that makes testing or change easier. Repetition is removed where the copies would change together, and left where they would drift apart. Say what should be refactored, now or as a follow-up, and why.
3. **Tests.** Each test goes through the public interface and would fail if the behaviour broke and survive a refactor that kept it. Expected values come from an independent source, never recomputed from the code (a **tautology**). Tests pinned to markup, class names or private helpers are findings.
4. **Comments and docs.** Comments get their own pass, below; leave them to it. New docs only where a reader would otherwise be stuck; the PR holds the rest.
5. **Conventions.** Every rule in the conventions doc, glossary terms used for names, ADRs respected or explicitly superseded. A glossary line the diff touches still only defines its term; one that describes how the app works is a fix.

## Comment pass

Run in its own fresh subagent, alongside the review, given only the diff and the output of `scripts/added-comments.sh <base>`, which lists every comment line the diff adds. Judge each listed comment, grouping lines that form one comment. The default is **cut**. Keep a comment only if all three hold:

1. It tells the reader something the declaration, its types and its names don't: on exported API, what a caller must know to use it; anywhere, a constraint, a trap or a reason. Being on exported API is no reason by itself.
2. No rename or restructure would make it unnecessary.
3. It doesn't restate the code next to it. "Create saves r with its Title and Link, and returns ErrDuplicateTID if the space already has that TID" restates it.

Report every comment as **cut** (a fix finding) or **keep** with the rule-1 reason in a few words. Comments the repo's tools require, such as Go package comments, are keeps, cut to one true sentence unless a caller needs more. Done when every listed line has a verdict.

## Design pass

Run in its own fresh subagent, alongside the review and the comment pass. Give it the diff, the ask, [DESIGN.md](DESIGN.md) and the repo's conventions doc. It judges code organisation, naming, maintainability and over-engineering: is this the simplest change that meets the ask, and will the next person find it easy to read and change?

1. List every type, function, method, field, file, template, style rule set and helper the diff adds or renames.
2. List what the diff leaves behind: an existing item whose job the diff shrinks, such as a helper that now only returns a constant or passes one call through, and an existing thing of the same kind as a new one that gets its data or behaviour another way.
3. The default for each is **unneeded**. Keep one only if all three hold:
   - the ask needs it, or it removes more than it adds;
   - a simpler form wouldn't do. Write the simplest form you can think of in the code's own terms (the literal, the field on the domain type, the existing helper, no wrapper) and say why it fails here. If you can't say why, it doesn't fail;
   - its name says what it is to someone who hasn't seen the diff. Test it: from a call site alone, write what you'd guess the item does. If the guess isn't its job, the name fails. Then ask whether the name would still be right after the next feature the ask or its spec plans; if not, it fails too. When the diff renames something because a feature was added, check that the new name won't need the same again.
4. Apply every rule in DESIGN.md and the conventions doc. A rule applies only where its reason holds for this case.

Report each item as **keep: `<simpler form>` fails because `<reason>`**, or as a finding. A keep without a simpler form tried counts as a finding. Also list the DESIGN.md rules that fired, by number, for `/retro`. Done when every listed item has a verdict.

## Findings

Each finding: file and line, what is wrong, why it matters, and a disposition:
- **fix**: must change before merge.
- **consider**: worth changing; the author decides.
- **check**: mechanical enough for a linter or test; name the rule. `/retro` collects these.

A finding that would add a type, method, field or layer says what it removes, or why the simpler form fails (DESIGN.md rule 8).

Lead with a one-line verdict: ready, ready after fixes, or rethink (with the reason).

Done when every axis has been applied to every changed file, the comment pass has a verdict for every added comment, the design pass has a verdict for every added item, and each finding carries a disposition. On another person's PR, post comments only when the user asks; otherwise reply with the findings.

---
name: plain-language
description: Writing guide for anything a person reads. Load before writing a PR description, issue, spec, commit message, doc, code comment, review finding, or explanation.
version: 0.3.0
---

Write for one busy reader, often on a phone, who knows the project but not this session. They should finish knowing what happened and what, if anything, they must do.

## Core

- **Outcome first.** The first sentence says what changed, what you found, or what you need.
- **Every sentence adds something** the reader lacks. Cut the rest whole rather than trimming words.
- **Name the thing.** "The feed list loads twice" over "there is a performance consideration". Use glossary terms; define any other term the reader may not know, or replace it.
- **Concrete over abstract.** One real example (a file, a screen, a value) beats a general claim.
- **Leave out what the reader can see**: the diff, CI results, check commands, the code itself, what an earlier message said.
- **Short.** Plain sentences, one idea each. Lists only for things that are genuinely parallel. Headings only when there are three or more sections.

## Tells to remove

These mark text as machine-written. One instance of the first group is enough to rewrite; the second group only when several appear together.

Rewrite on sight:
- "Not X, but Y" staging, and one-line dramatic closers.
- Stock words: delve, robust, seamless, leverage, crucial, comprehensive, ensure, streamline, enhance.
- Inflated significance: "a key step toward", "plays a vital role".
- Narrating the writing: "In this PR, I...", "Here's a summary of", "Let me explain".
- Chat residue: "Great question", "I hope this helps", offers to do more.
- Bold labels at the start of every bullet.

Rewrite when clustered:
- Triads ("fast, simple, and reliable") where one word would do.
- Em-dash chains and stacked qualifiers.
- Repeated sentence openings.
- Passive voice that hides who acts.

## By kind

- **PR description:** the problem first: what went wrong or was missing, with one real example. Then what the PR does about it. Explain any idea the reader needs before using it. After that, the evidence table and anything the reviewer must decide. About 12 lines before the table.
- **Issue or spec:** follow the template the calling skill gives; plain words in "What you'll see".
- **Commit message:** imperative subject under 72 characters; a body only for why.
- **Code comment:** only what the reader can't get from the declaration, its types and its names: a reason, a trap, or on public API what a caller must know. If the code needs a comment to say what, rename or restructure instead.
- **Doc:** only when a future reader would otherwise be stuck. Prefer extending an existing doc to starting one.
- **Explanation or reply:** the answer, then the one example that makes it concrete, then what the reader should do. Stop.

## Before sending

Reread as the reader. Done when the first sentence carries the point, no fact, number or name from the source was lost, and none of the rewrite-on-sight tells remain.

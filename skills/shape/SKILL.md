---
name: shape
description: Shape an idea into a spec and buildable slice issues before any code is written.
disable-model-invocation: true
version: 0.5.0
---

Turn an idea into work an agent can build without asking you anything. Planning ends when every slice names what "done" looks like and how it will be shown.

Load `plain-language` before writing anything the user reads. Read the repo's `## Agent skills` block; if it lacks Tracker or Knowledge, ask for those once and add them.

## 1. Look first

Read what already answers questions: the request, the code it touches, the glossary and ADRs in Knowledge, related open issues. Ask the user only what these leave open.

Done when you can state, in two sentences, what exists today and what the user wants changed.

## 2. Grill

Walk the design tree in rounds, asked as [ROUNDS.md](ROUNDS.md) describes.

Classify every decision as a **door**:
- **One-way**: hard to reverse or felt by users — data model and migrations, public API or URLs, deleting data, new dependencies, anything a user sees or does differently. The user decides.
- **Two-way**: cheap to walk back — internal structure, naming, library-internal choices. Decide it yourself and list it at the end of the round; the user can overturn it.

When a question is cheaper to answer by building than by talking, prototype (step 3) instead of asking. Keep asking the questions that do not depend on the result.

Done when no branch of the tree is open and the user confirms a plain-words description of **what they will see** when this ships.

## 3. Prototype (when a question needs one)

Follow [PROTOTYPE.md](PROTOTYPE.md). Dispatch subagents, one per variant, and bring back a comparison the user can judge from a phone. Keep only the decision.

## 4. Write the spec

Create the parent issue from [SPEC-TEMPLATE.md](SPEC-TEMPLATE.md). No file paths or code, except a prototype snippet that pins a decision better than prose.

## 5. Slice

Split the spec using [SLICING.md](SLICING.md). Show the user one table: slice, what it delivers, blocked by, size, tier. They approve or adjust once.

Done when the user approves the table.

## 6. Create the issues

One sub-issue per slice from the slice template in [SLICING.md](SLICING.md), linked to the parent, with its tier label and `Blocked by` links (native links where the tracker has them, a `Blocked by: #N` line always).

## 7. Record knowledge

Follow [KNOWLEDGE.md](KNOWLEDGE.md). For each decision, name the type, test or lint that will carry it, and add that check to its slice's acceptance checks. Add glossary terms that were sharpened, and an ADR only for a decision no check can carry that passes the three-part test.

## 8. Builder check

Give a fresh subagent only the first slice issue and the repo. It reports the files it would touch and how it would prove each acceptance check, and lists any question that blocks it. Fix the issues until it has no blocking questions.

Done when the builder check comes back with no blocking questions, then reply with the parent issue link and the slice table.

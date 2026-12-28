# Slicing

A **slice** is a tracer bullet: a narrow path through every layer that a user (or a caller) can observe on its own. Slice vertically; "build the whole schema" is not a slice.

## Rules

- Touches about 5 files or fewer. More, or two unrelated areas, or a title that needs "and": split it.
- At most 3 acceptance checks. Each is observable and names its evidence: a test name, a screenshot, a command's output.
- Fits in one fresh context window: an agent can build it from the issue alone.
- Order by `Blocked by`. Prefer independent slices; a chain deeper than 3 should be reshaped.
- Prefactoring that makes later slices easy goes first, as its own slice.
- Wide refactors use expand–contract: add the new form beside the old, move callers in batches, remove the old.

## Tiers

Each slice gets one tier; when in doubt, take the more cautious one.

- `tier:auto` — a clear fix or small change, every check mechanical, no one-way door, no visible UI change. Will auto-merge once the user enables it; today it gets a glance.
- `tier:glance` — clear definition, small blast radius; a quick look confirms it.
- `tier:review` — touches a one-way door, visible UI, or a fuzzy definition of done.

## Slice issue template

```markdown
Part of #<spec>. Blocked by: #<n> (or "none")

## Problem
What goes wrong or is missing today, with one real example. Explain any idea the reader needs. 1–3 sentences.

## What to build
The end-to-end behaviour, in plain words.

## Acceptance checks
- [ ] <observable behaviour> — evidence: <test / screenshot / output>

## Notes
Decisions from the spec this slice depends on; nothing the spec already says.
```

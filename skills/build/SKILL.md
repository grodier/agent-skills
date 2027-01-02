---
name: build
description: Build a slice issue or a whole spec into reviewed, CI-green PRs, one per slice.
disable-model-invocation: true
version: 0.9.0
---

Take a slice issue, or a spec issue with slice sub-issues, to PRs that pass CI and wait only on the user. Read the repo's `## Agent skills` block; if it lacks Check, Tracker or Tiers, ask for those once and add them.

## 1. Find the frontier

List the target's slices and their state (merged, PR open, not started) and `Blocked by` links. A slice is **ready** when each blocker is merged, or has an open PR and the stack below it is under 3 deep (see [STACKING.md](STACKING.md)).

If a slice has no acceptance checks: for a small, obvious fix, write 1–3 into the issue yourself and carry on; otherwise stop and recommend `/shape`.

If a slice has more than 3 acceptance checks, don't build it yet, even if it came from `/shape`: issues grow after they're sliced. Propose a split to the user, one line per new slice with its checks and what blocks it, each within the limits in shape's [SLICING.md](../shape/SLICING.md). Once they approve, create the issues and build those. Build the slice whole only if the user says so. Other ready slices carry on meanwhile.

## 2. Build each ready slice

Independent ready slices go to parallel subagents, each in its own worktree. Each one:

1. Branches from `main`, or from its blocker's branch when stacking.
2. Reads the slice, its spec, and the glossary and ADRs that touch it. Changes a glossary line only when what the term means changed, by the rule in shape's [KNOWLEDGE.md](../shape/KNOWLEDGE.md). Before writing code, reads rule 1, on names, in review's [DESIGN.md](../review/DESIGN.md).
3. Implements behaviour first, testing through the public interface. A bug fix starts with a test that goes **red** on the bug. Expected values come from the spec or a worked example, never recomputed from the code.
4. Runs the repo's Check until it passes. Every acceptance check has its evidence.
5. Runs the `review` skill in a fresh subagent on the diff and the slice, its comment pass in a second and its design pass in a third. Fixes every finding marked fix, then reruns Check. A finding that adds behaviour beyond the slice's acceptance checks is out of scope, whatever its disposition: file it as a follow-up issue instead. Note the effort level each subagent ran at.
6. Reviews the fixes: all three passes again, in fresh subagents, on the fix commits only. At most 2 rounds after the first; findings still open after that are questions for step 7.
7. Brings every question still open to the user in the session (a subagent returns them to the main session to ask): unresolved findings, choices the issue didn't settle, wording that disagrees with the spec. Each carries your recommended answer. Apply the answers before opening the PR.

Done when every step above ran on the final commit, Check passes on it, every review finding is fixed, kept with a reason or filed as a follow-up, and the user has answered every open question. The PR body asks the reviewer nothing.

## 3. Open the PR

- Title: the slice outcome. Body via `plain-language`: the problem, then what this PR does about it, in words you've checked are clear rather than copied from the issue; an evidence table (acceptance check → evidence), the door and blast radius, `Stacked on #N` when stacked, `Closes #<slice>`.
- UI changes: screenshots before and after with the repo's Screenshots command, displayed in the body as images, never as links to open. Before and after sit side by side, phone size first; put computer sizes in a `<details>`. On GitHub, commit the PNGs, remove them in the next commit, and embed each one with `<img src="https://github.com/<owner>/<repo>/raw/<commit SHA>/<path>" width="260" alt="...">`: a `/blob/` address doesn't display. After posting, check that every image loads.
- Label with the slice's tier; raise it if the diff turned out riskier, never lower it.
- End the body with the scorecard from [SCORECARD.md](SCORECARD.md).

## 4. Watch

Subscribe to each PR's activity where the harness offers it; otherwise poll its checks in the background. Never ask whether to watch.

- **CI red:** one round. Read the failing log, fix the cause, rerun Check locally, push. Red again: stop, comment on the PR with what failed and what you tried, and hand back.
- **Review comments:** address each once. Before pushing, review the fix commits as in step 2.6, then reply; anything you disagree with, say why and hand back.
- **A blocker merged:** restack the PRs above it per [STACKING.md](STACKING.md), then build any slice that became ready.

Auto-merge stays off until the user turns it on for `tier:auto`.

## 5. Report

Reply with one table: slice, PR, tier, state (green and waiting for you / merged / handed back: why / split proposed / blocked on #N).

"Green and waiting for you" means every step in section 2 ran on the PR's final commit, including the review passes on the last fix, and CI passed on it. If a step didn't run, the state is "not ready: <step> not run", and the next action is to run it, not to describe the gap. A limit outside the slice, such as a feature that waits on another issue, goes in the PR as a known limit; it never excuses a skipped step.

Done when every slice in the target is merged, green and waiting on the user, handed back with a one-line ask, waiting on the user to approve a split, or blocked with its reason.

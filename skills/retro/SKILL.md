---
name: retro
description: Retrospective on recent work: score PRs, find what slowed or misled the agent, and propose one change to the repo's environment or to these skills.
disable-model-invocation: true
version: 0.2.0
---

Look back over a window of work (default: since the last retro, or 7 days) and leave the environment better for the next run. Load `plain-language` for the report.

Scores live in `retro/scores.jsonl` in grodier/agent-skills, one line per PR, every repo together. Before step 1, add that repo to the session with write access if it isn't already, and read the file on `main` plus any open PR that adds to it: the latest `retro` date starts the default window, and those lines are the baseline.

## 1. Gather, cheapest source first

1. **Scores:** run this skill's `scripts/pr-scores.sh <owner/repo> <since>` for every repo worked in. It prints one row per merged PR: tier, scorecard, failed CI runs, lines and comment lines added.
2. **CI failures:** for each failed run, the failing step and the first error line from its log.
3. **PR text:** "not run", "skipped" and hand-back notes in PR bodies and comments.
4. **Sessions**, last and only for what the above leaves unexplained: session summaries, then the user's own messages. Count **nudges**: the user asking for a review, to fix CI, to watch a PR, or to re-explain.

Done when every PR in the window has a row and every failed CI run has a cause.

## 2. Score

Grade the window with [RUBRIC.md](RUBRIC.md) and compare with the baseline. Append one line per PR to `retro/scores.jsonl`, with these keys every time so the file can feed a dashboard: `retro` (date), `window`, `repo`, `pr`, `tier`, `skills`, `ci_red`, `nudges`, `comment_density`, `rework` (a score, or `null` when not measured), `evidence`, `handed_back`, and a short `note`. Commit the lines on a branch and open a PR with them, so they don't wait on the change the user picks. No session links or personal details: the repo is public.

## 3. Find candidates

Look in each category; a finding needs evidence from step 1.

- **Skills:** a step agents skipped, misread or did by hand; a skill never invoked; a rule the base model already follows (a **no-op**, candidate for deletion); `check` findings from reviews that recur. A scorecard's skill versions older than those on the skills repo's `main` when the session started mean a stale install: fix that before judging the skill.
- **Automated checks:** a mistake a linter, test or CI job could have caught; a listed check that sits unwired. A recurring `check` finding becomes a rule in the repo's own linter or test suite. Count uses of each escape hatch a check allows (such as `// Why:` comments); a rising count is the case for removing the hatch.
- **Conventions:** a judgement call review missed or applied inconsistently; a rule that never fires.
- **Navigation:** time spent finding a file or fact a pointer in the Agent skills block or the knowledge base would have given.
- **Tool economy:** a large or repeated tool call a script or make target could replace.
- **Information access:** something the agent needed but could not see (logs, a browser, a service).
- **Knowledge base:** glossary entries and ADRs no session opened or cited in the window; entries whose code identifier is gone; ADRs a test or lint could now carry. Recommend converting or deleting only once usage is clear across several retros.
- **Always-loaded files:** lines in `AGENTS.md`/`CLAUDE.md` that belong in a skill, the conventions doc, or a check; lines that change nothing.

## 4. Propose

Rank candidates by cost to the user (nudges and hand-backs first, then CI red, then tokens). Recommend **exactly one** change, naming the rubric dimension it should move and by how much. List up to four others in a line each.

Done when the user has the score trend, one recommended change with its target dimension, and the short list. Make the change only when the user says so; a change to a skill bumps its `version`. Name the user's decision in the scores PR, and link that PR from any PR that makes the change.

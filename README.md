# agent-skills

Eight skills for a discover → shape → build → review loop that works in any repo, any language.

| Skill | Invoked by | Job |
|---|---|---|
| `/discover` | you | Works an idea too big or vague for `/shape` into one map issue: what's agreed, assumed and open, and the building blocks `/shape` takes one at a time. Runs over many sessions. |
| `/shape` | you | Interview, prototype, then a spec issue split into slice issues with acceptance checks, tiers and blockers. Writes the knowledge base. |
| `/build` | you | Build a slice or a whole spec: one PR per slice, stacked on blockers up to 3 deep, local checks green before every push, one round of CI fixes, then hand back. |
| `review` | the agent before every PR; you via `/review <PR>` | Does it work and match the ask, then design, tests, comments, repo conventions. Separate passes cut needless comments and over-engineering, the latter against rules grown from past reviews (`DESIGN.md`). |
| `plain-language` | loaded by the others | How agents write for people. |
| `/explain` | you | How something works, or why it is the way it is, from the code and the record. |
| `/teach` | you | Teaches a concept you need for a decision or the work, checks you can use it, and brings it back later from a learning log issue. |
| `/retro` | you | Score recent PRs, review the workflow and these skills, propose one change. |

`/shape` isn't called `/plan` because Claude Code has its own `/plan`, which can run instead of a skill of that name.

## The per-repo contract

The skills name no language, tool or path. Each repo supplies its specifics in an `## Agent skills` block in `AGENTS.md` (or `CLAUDE.md`). A skill that finds the block missing, or missing a field it needs, asks for just those fields once and writes them. Copy and fill in:

```markdown
## Agent skills

- Check: `make check` (the one command that must pass before every push; mirrors CI)
- Conventions: docs/conventions.md (rules review enforces that no linter can)
- Tracker: GitHub issues
- Knowledge: docs/knowledge/ (GLOSSARY.md, adr/)
- Screenshots: `make shots URL=...` (optional; UI prototypes and PR evidence)
- Tiers: label names `tier:auto`, `tier:glance`, `tier:review`

### Writing

Write for a busy reader on a phone. Lead with the outcome. Every sentence tells the reader
something they lack; cut the rest. Plain words over jargon; name the thing, not its category.
Skip what the diff, CI or the code already shows. Comments only on public API, and only to
say why. For PRs, issues, docs and explanations, load the `plain-language` skill.
```

The Writing core sits in the always-loaded file on purpose: a pointer alone fires only when the agent chooses to follow it. Keep it under ten lines.

## Install

- **One repo:** copy `skills/*` into that repo's `.claude/skills/`.
- **Every repo, local machine:** symlink or copy `skills/*` into `~/.claude/skills/`.
- **Cloud sessions:** put this at the top of the environment's setup script. It uses the session's checkout of this repo when one is selected (so you can test unmerged skill changes), and otherwise clones it:
  ```bash
  src=agent-skills
  if [ ! -d "$src/skills" ]; then
    src="$HOME/.claude/agent-skills"
    git -C "$src" pull -q 2>/dev/null || git clone -q --depth 1 https://github.com/grodier/agent-skills "$src" || true
  fi
  if [ -d "$src/skills" ]; then mkdir -p ~/.claude/skills && ln -sfn "$(cd "$src" && pwd)"/skills/* ~/.claude/skills/; fi
  ```
  Skills you type (`/discover`, `/shape`, `/build`, `/explain`, `/teach`, `/retro`) don't appear in the agent's own skill list; that is expected.

## Iterating

`/retro` appends one row per PR to `retro/scores.jsonl` here and proposes one change per run. Each skill carries a `version` in its frontmatter; `/build` records the versions it used in every PR's scorecard, so a score can be traced to the version that produced it.

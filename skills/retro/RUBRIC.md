# Rubric

Score each merged PR 0 (good), 1, or 2 (bad) on each dimension. Report the mean per dimension, per tier, against the previous window. Small samples swing: call a change real only when it holds for two windows.

| Dimension | Source | 0 | 1 | 2 |
|---|---|---|---|---|
| CI red | `ci_failed_runs` | 0 | 1 | 2+ |
| Nudges | user messages in the session | 0 | 1 | 2+ |
| Comment density | `comment_lines_added` per 100 `lines_added` (code files only) | under 5 | 5–15 | over 15 |
| Rework | a fix or revert PR touching the same files within 7 days | none | fix | revert |

Track alongside, unscored until there is enough data:
- **Evidence coverage:** scorecard `evidenced` / `checks`.
- **Hand-backs:** scorecard `handed_back`, by tier. A `tier:auto` PR handed back is evidence against enabling auto-merge.
- **Skill versions:** which versions produced the scores, so a change can be judged.

Retire a dimension that sits at 0 for four windows; add one only when a retro finds a cost none of these measure.

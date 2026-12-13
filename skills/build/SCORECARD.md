# Scorecard

Append to every PR body, as the last line, one HTML comment holding JSON on a single line. `/retro` reads it; the user never sees it rendered.

```
<!-- scorecard {"v":2,"skills":{"build":"0.2.0","review":"0.2.0"},"slice":"#12","spec":"#10","tier":"glance","checks":3,"evidenced":3,"stack_depth":1,"local_check_runs":2,"review_findings":{"fix":2,"keep":1},"comments":{"added":9,"cut":6,"kept":3},"review_effort":"medium"} -->
```

- `skills`: name → `version` from the frontmatter of every skill this run used.
- `checks` / `evidenced`: acceptance checks on the slice, and how many have evidence in the PR.
- `stack_depth`: 0 when based on `main`.
- `comments`: from the comment pass. `added` is the lines `added-comments.sh` listed; `cut` and `kept` count comments.
- `review_effort`: the effort level the review and comment-pass subagents ran at, or `"default"` if none was set.
- On each CI fix round, update the comment: add `"ci_fix_rounds":1` and `"handed_back":true|false`.
- On each round of review comments from the user, add or increase `"user_review_rounds"`. `/retro` counts these as nudges.

Never put session links, secrets or personal details in it.

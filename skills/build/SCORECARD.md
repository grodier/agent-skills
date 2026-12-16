# Scorecard

Append to every PR body, as the last line, one HTML comment holding JSON on a single line. `/retro` reads it; the user never sees it rendered.

```
<!-- scorecard {"v":4,"skills":{"build":"0.5.0","review":"0.3.0"},"slice":"#12","spec":"#10","tier":"glance","checks":3,"evidenced":3,"stack_depth":1,"local_check_runs":2,"review_findings":{"fix":2,"keep":1},"comments":{"added":9,"cut":6,"kept":3},"design":{"items":7,"cut":2,"kept":5,"rules":[1,4]},"review_effort":"medium","review_rounds":2} -->
```

- `skills`: name → `version` from the frontmatter of every skill this run used.
- `checks` / `evidenced`: acceptance checks on the slice, and how many have evidence in the PR.
- `stack_depth`: 0 when based on `main`.
- `comments`: from the comment pass. `added` is the lines `added-comments.sh` listed; `cut` and `kept` count comments.
- `design`: from the design pass. `items` is what it listed, `cut` and `kept` its verdicts, `rules` the DESIGN.md rule numbers that fired.
- `review_effort`: the effort level the review, comment-pass and design-pass subagents ran at, or `"default"` if none was set.
- `review_rounds`: review passes before the PR opened, counting the first (at most 3).
- On each CI fix round, update the comment: add `"ci_fix_rounds":1` and `"handed_back":true|false`.
- On each round of review comments from the user, add or increase `"user_review_rounds"`, and add the passes run on those fixes to `"fix_review_rounds"`. `/retro` counts user rounds as nudges.

Never put session links, secrets or personal details in it.

# Scorecard

Append to every PR body, as the last line, one HTML comment holding JSON on a single line. `/retro` reads it; the user never sees it rendered.

```
<!-- scorecard {"v":1,"skills":{"build":"0.1.0","review":"0.1.0"},"slice":"#12","spec":"#10","tier":"glance","checks":3,"evidenced":3,"stack_depth":1,"local_check_runs":2,"review_findings":{"fix":2,"keep":1}} -->
```

- `skills`: name → `version` from the frontmatter of every skill this run used.
- `checks` / `evidenced`: acceptance checks on the slice, and how many have evidence in the PR.
- `stack_depth`: 0 when based on `main`.
- On each CI fix round, update the comment: add `"ci_fix_rounds":1` and `"handed_back":true|false`.

Never put session links, secrets or personal details in it.

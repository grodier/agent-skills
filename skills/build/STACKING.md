# Stacking

One PR per slice. A slice with no open blocker branches from `main`. A slice whose blocker has an open PR branches from that blocker's branch, so a chain can be built without waiting for merges.

- **Depth cap: 3.** A slice that would sit 4th in a stack waits for the bottom to merge.
- **Merge-ready only on `main`.** CI on a stacked PR tests against its parent branch, not `main`. A PR is ready for the user only once its base is `main` and CI is green there. Say "stacked, review after #N" in the report until then.
- **Restack after each merge.** When the bottom PR merges (usually squash-merged):
  1. `git fetch origin`
  2. `git rebase --onto origin/main <old parent tip> <branch>` for the next PR, then the ones above it in order.
  3. Rerun Check, force-push with lease, and set the PR's base to `main` if the host has not done it.
- **Conflicts during restack** count as the PR's one fix round: resolve, rerun Check; if it still fails, hand back.
- The host should delete merged branches automatically, so stacked PRs retarget to `main` on their own. If it does not, retarget them yourself.

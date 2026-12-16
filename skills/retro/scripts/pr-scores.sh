#!/usr/bin/env bash
# Usage: pr-scores.sh <owner/repo> <since YYYY-MM-DD>
# Prints one JSON object per merged PR since the date: tier, scorecard,
# failed CI runs on the PR branch, lines added, comment lines added.
# Needs: gh (authenticated), jq.
set -euo pipefail
repo=$1 since=$2

# Lines that start (after whitespace) with a common comment marker. A SQL
# `--` needs a space or line end after it, so CSS custom properties
# (`--tomato: ...`) don't count.
comment_re='^\+[[:space:]]*(//|#|/\*|\*|<!--|--([[:space:]]|$)|;|""")'

page=1
while :; do
  prs=$(gh api "repos/$repo/pulls?state=closed&sort=updated&direction=desc&per_page=100&page=$page")
  [ "$(jq length <<<"$prs")" -eq 0 ] && break
  jq -c --arg since "$since" '.[] | select(.merged_at != null and .merged_at >= $since)
    | {number, title, merged_at, branch: .head.ref, body: (.body // ""), labels: [.labels[].name]}' <<<"$prs" |
  while read -r pr; do
    n=$(jq -r .number <<<"$pr"); branch=$(jq -r .branch <<<"$pr")
    failed=$(gh api -X GET "repos/$repo/actions/runs" -f branch="$branch" -f event=pull_request -f per_page=100 \
      --jq '[.workflow_runs[] | select(.conclusion == "failure")] | length')
    files=$(gh api "repos/$repo/pulls/$n/files?per_page=100")
    added=$(jq '[.[].additions] | add // 0' <<<"$files")
    comments=$(jq -r '.[] | select(.filename | test("\\.(md|txt|json|lock|sum|svg)$") | not) | .patch // ""' <<<"$files" |
      grep -cE "$comment_re" || true)
    jq -c --argjson failed "$failed" --argjson added "$added" --argjson comments "$comments" '{
      pr: .number, title, merged_at,
      tier: ([.labels[] | select(startswith("tier:"))] | first // null),
      scorecard: ((.body | capture("<!-- scorecard (?<j>\\{.*\\}) -->").j | fromjson?) // null),
      ci_failed_runs: $failed, lines_added: $added, comment_lines_added: $comments
    }' <<<"$pr"
  done
  # Stop paging once the oldest PR on this page was updated before the window.
  oldest=$(jq -r '.[-1].updated_at' <<<"$prs")
  [[ "$oldest" < "$since" ]] && break
  page=$((page + 1))
done

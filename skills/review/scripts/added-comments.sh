#!/usr/bin/env bash
# Usage: added-comments.sh [base]   (default base: origin/main)
# Prints every comment line the branch adds since its merge base with base,
# as path:line: text. Skips docs, lockfiles and compiler directives.
# Needs: git.
set -euo pipefail
base=${1:-origin/main}
mb=$(git merge-base "$base" HEAD)

git diff --unified=0 --no-color "$mb" -- . \
  ':(exclude)*.md' ':(exclude)*.txt' ':(exclude)*.json' ':(exclude)*.lock' \
  ':(exclude)*.sum' ':(exclude)go.mod' ':(exclude)*.svg' ':(exclude)*-lock.json' ':(exclude)*.lock.yaml' |
awk '
  /^\+\+\+ / { path = substr($0, 7); next }
  /^@@ / { split($3, a, ","); line = substr(a[1], 2) + 0; next }
  /^\+/ {
    text = substr($0, 2)
    t = text; sub(/^[ \t]+/, "", t)
    # Trailing comments after code: Go/TS/JS "//" and shell/YAML " #".
    tail = ""
    if (match(text, /[ \t]\/\/ /)) tail = substr(text, RSTART + 1)
    else if (path ~ /(\.ya?ml|\.sh|Makefile|\.toml|\.py|\.rb)$/ && match(text, /[ \t]# /)) tail = substr(text, RSTART + 1)
    if (t ~ /^(\/\/|\/\*|<!--|\{\{-? ?\/\*|""")/ ) c = t
    else if (t ~ /^\*/ && path !~ /\.(ya?ml|md)$/) c = t
    else if (t ~ /^#/ && path !~ /\.(go|ts|js|tsx|jsx|css)$/) c = t
    else if (t ~ /^--/ && path ~ /\.sql$/) c = t
    else if (tail != "") c = tail
    else c = ""
    if (c != "" && c !~ /^(\/\/go:|\/\/nolint|\/\/ ?\+build|\/\/lint:|#!|# ?syntax=|#include|-- \+goose|\*\/$)/ && !(path ~ /Makefile$/ && c ~ /^## /))
      printf "%s:%d: %s\n", path, line, c
    line++
    next
  }
'

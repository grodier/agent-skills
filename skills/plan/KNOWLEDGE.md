# Knowledge base

Lives where the repo's `Knowledge` field points. Create files only when there is something to write.

## Glossary (`GLOSSARY.md`)

One line per domain term: the term, what it means to a user, terms it is not. No implementation details. Add a term when the grill sharpened it; correct a term the conversation showed was wrong. Use glossary terms in specs, issues, code names and tests.

## ADRs (`adr/NNNN-<slug>.md`)

Write one only when all three hold:
1. **Hard to reverse** (a one-way door),
2. **Surprising without context** (a newcomer would ask "why?"),
3. **The result of a real trade-off** (a credible alternative was rejected).

Format: title; status; context (2–4 lines); decision; alternatives rejected and why; consequences. Under 30 lines. When a later decision overturns one, mark it superseded and link forward; do not edit history.

Everything else — how a feature works, what a PR did — belongs in the code, its tests, or the PR. Leave it out.

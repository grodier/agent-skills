# Knowledge base

Prose is the last resort. Before writing anything down, carry the decision in code, highest rung first:

1. **A name or a type** that makes the wrong thing hard to write.
2. **A test, lint or constraint** that fails when the decision is broken. Put the one-line reason in its failure message.
3. **A glossary line or an ADR**, only for what no check can hold: the language of a plan before code exists, and why a credible alternative was rejected.

A decision a check carries needs no ADR unless the reason would still surprise a newcomer reading the check; then the ADR holds only the reason and the rejected alternatives, and the check links to it. When the decision's slice is built, the check is one of its acceptance checks.

Lives where the repo's `Knowledge` field points. Create files only when there is something to write.

## Glossary (`GLOSSARY.md`)

One line per domain term: the term, what it means to a user, terms it is not, and the code identifier it maps to (or "not in code yet"). No implementation details: page addresses, limits, who may change what, and how a page behaves belong in the code or the issue. A slice that changes how something works, but not what its name means, leaves its line alone. Add a term when the grill sharpened it; correct a term the conversation showed was wrong. Use glossary terms in specs, issues, code names and tests.

Once a term exists in code, the identifier is the source of truth: rename the entry with the code, and delete an entry whose identifier is gone.

## ADRs (`adr/NNNN-<slug>.md`)

Write one only when all three hold, and no check on the ladder above can carry the decision alone:
1. **Hard to reverse** (a one-way door),
2. **Surprising without context** (a newcomer would ask "why?"),
3. **The result of a real trade-off** (a credible alternative was rejected).

Format: title; status; context (2–4 lines); decision; alternatives rejected and why; the checks that enforce it, if any; consequences. Under 30 lines. When a later decision overturns one, mark it superseded and link forward; do not edit history.

Everything else — how a feature works, what a PR did — belongs in the code, its tests, or the PR. Leave it out.

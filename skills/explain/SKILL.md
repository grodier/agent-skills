---
name: explain
description: Explain how part of a codebase works, or why it is the way it is, as a mental model a newcomer can work from.
disable-model-invocation: true
version: 0.1.1
---

Answer "how does X work?" or "why is X like this?" for an engineer new to this area who needs to start working in it, not a line-by-line tour. Load `plain-language`. Read the knowledge base named in the repo's `## Agent skills` block first.

## 1. Pick the mode and scope

- **How**: what the code does and how the pieces connect at runtime.
- **Why**: what forces shaped it. Answer from the record, not the code.
- Unclear which: state the reading you chose in one line and carry on.

**Simple** (one module, a narrow question): explore and write in one pass yourself. **Broad** (several areas, architecture): step 2. When in doubt, take the simple path.

## 2. Explore (broad questions)

Send 2–4 read-only subagents, each a distinct slice (data model, request path, configuration, background jobs). Each returns facts with `file:line` anchors, no prose. For **why**, the slices are the record: commit history of the anchor lines, the PRs and issues that introduced and changed them, ADRs and docs.

## 3. Write

**How**, using only the sections that apply:
- **Overview**: two or three sentences.
- **Key concepts**: glossary terms first.
- **How it works**: the runtime path as a numbered walk.
- **Where things live**: files, with one line each.
- **Gotchas**: the ones a newcomer would hit.

**Why**: the decision and the forces behind it. Quote what the authors wrote, with links to the commit, PR or issue. Mark every inference as an inference. Say plainly what the record does not answer; "no issue or ADR explains this" is a finding.

Done when every claim is anchored to a file, commit, PR or issue, or marked as inference.

## 4. Offer to record

If the answer surfaced a rule a test or lint could enforce, offer that check first. Otherwise, for a domain term missing from the glossary, or a decision that passes the ADR test (hard to reverse, surprising, a real trade-off), offer to add it. Write only when the user agrees.

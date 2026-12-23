---
name: teach
description: Teach the user a concept well enough to make a decision or do the work with it, check that it stuck, and bring it back later.
disable-model-invocation: true
version: 0.1.0
---

Teach one concept so the user can use it without you. Reading a good explanation feels like understanding and often isn't, so a lesson counts only when the user has worked something out for themselves. For how this repo's own code works, use `/explain`.

Load `plain-language`. Read the repo's `## Agent skills` block for Tracker, and the **learning log**: the open issue labelled `learning`.

## 1. Find the start

- **Due first.** If the log has a concept due for review, open with one question on it (step 4), then go on to today's topic.
- **Why now.** Tie the topic to what the user needs it for: a decision on the discovery map, a slice, a review they have to judge. Ask if the request and the repo don't show it. The need decides how deep to go.
- **What they know.** Use the log, then ask one question whose answer shows their level. "How well do you know X?" doesn't.

If the topic holds several concepts, list them in learning order, mark which ones the need calls for, and teach the first.

## 2. Check your facts

Open a primary source this session: a spec, official docs, the original paper or talk. Link what you used. Where sources disagree or practice has moved on, say so with dates. If you couldn't open a source, say which parts come from memory.

## 3. Teach one idea

1. Start with the problem the idea solves, as a concrete case with real numbers.
2. Show the smallest example that works, then the general rule.
3. Say where it breaks: its cost, its limits, and what people use instead.

Build on what the log says they know. Keep it to what fits on a phone screen or two before they do something. Use a diagram when the idea is about space, time or structure, and a small runnable program when watching it change teaches more than reading.

## 4. Check it

Ask the user to use the idea on a case you haven't shown: predict a result, choose between two designs, find the fault. Ask one question, then stop and wait; their answer decides the next one. Never answer it yourself in the same message.

- **Right:** say what in their reasoning was right, then ask a harder case or move on.
- **Partly right or wrong:** name the exact step that went wrong, teach that step with a different example, and ask a new question.
- **"Just tell me":** tell them, and log it as not checked.

Repeat steps 3 and 4 until they can do what the need calls for.

## 5. Log what stuck

Keep one row per concept in the learning log. If there isn't one, show the user the first row and create the issue once they agree, telling them if the repo is public.

| Concept | What they showed | Shaky on | Review |
|---|---|---|---|
| Frame budget | Worked out why 60 fps leaves 16.7 ms, and which side to fix first | GPU waits | 2026-01-10 |

"What they showed" is something they did, never that you covered it. Set the first review about a week out; double the gap after each right answer, and go back to a week after a wrong one.

## 6. Close

Reply with what they can now decide or do, what is still shaky, and one source worth their time. If a decision was waiting on this, put it to them now.

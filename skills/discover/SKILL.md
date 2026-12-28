---
name: discover
description: Work a big, vague idea into agreed direction and building blocks that /shape can take one at a time, over as many sessions as it needs.
disable-model-invocation: true
version: 0.1.1
---

Take an idea too big or too vague for `/shape` and find its outline. The result is a **map**: one issue holding what is agreed, what is only assumed, what is open, and the **building blocks**, the parts of the idea that can each be planned on their own. Discovery stops at blocks: no slice issues, specs or production code.

Load `plain-language` before writing anything the user reads. Read the repo's `## Agent skills` block; if it lacks Tracker, ask for it once and add it. With no repo yet, start anyway and keep the map in the conversation; before the session ends, ask where it should live.

## 1. Start or resume

Look for the map: the link the user gave, or the open issue labelled `discovery`.

- **It exists:** read it, and any spec, PR or experiment that cites it. Say where things stand in five lines or fewer: what is agreed, what changed since last time, what this session could settle. If the user named no topic, recommend one.
- **It doesn't:** read what the user gave you and any related repo. Say in two or three sentences what you think they want and why, so they can correct it. If the work is already clear enough to say what the user will see when it ships, recommend `/shape` and stop.

## 2. Go wide

On a new map, cover the whole idea before going deep on any part. Settle first what success looks like, what the idea is not, and what the user has to work with: time, money, skills, hardware. Then name the areas it breaks into and, for each, the question that matters most. Expect areas the user didn't list, and say which ones they did list that can wait.

## 3. Grill in rounds

Ask in rounds, as shape's [ROUNDS.md](../shape/ROUNDS.md) describes, with these differences:

- **Size.** Discovery can have thirty questions ready at once. Ask the five to seven that settle the most others, and list the rest by title so the user can pull one forward.
- **Questions only the user can answer** (what they want, why, what they'd be proud of, what they'd give up) get no recommendation, because a suggested answer tends to become the answer. Offer two or three contrasting examples to react to, and mark the question **Yours**. "Yes to all" doesn't cover it.
- **Unfamiliar ground.** When a question rests on something the user may not know, explain it in a few plain sentences before asking: what it is, the real options, what each costs. If that isn't enough to choose well, suggest `/teach <topic>` and leave the question open.

Be a critic as well as an interviewer. Each round, name the weakest point in the thinking so far: a contradiction, a cost nobody has counted, an assumption everything rests on. Say when you disagree and what you'd do instead. Take the ambition as given, and be exact about what it costs in time, money and people.

Facts are yours to find. Look them up in primary sources, link them, and give the date for anything that moves. When a source is out of reach (blocked host, paywall, login), add it to the map with the question it would answer, and tell the user at the end of the session.

## 4. Sort every answer

Everything the conversation settles or raises goes in one place on the map:

- **Agreed**: the user decided it. Only their words put something here.
- **Assumed**: we're proceeding as if it's true. Say what would prove it wrong.
- **Open**: needs an answer, and could get one by talking or reading.
- **Needs an experiment**: talk won't settle it. Say what to try and which result would decide it.
- **Deferred**: not needed yet. Say what will make it needed.

Most early decisions belong in the last three. Push a decision to **Agreed** only when something else is waiting on it. When a new answer contradicts an agreed one, show the user both and ask which holds.

## 5. Shape building blocks

A block is a part of the idea that would be worth having or knowing by itself, and that could become one or more specs. It is bigger than a slice and says nothing about how it's built. Name it for what it gives, not for a technical layer.

A block is **ready** when its outcome is clear in plain words, no open question or untested assumption could change that outcome, and every block it rests on is ready or built. The rest stay **rough**; a rough block may be one line. Don't work up blocks nobody will reach soon.

Recommend which block comes first: usually the smallest one that tests the assumption most likely to sink the idea.

## 6. Keep the map

Write it from [MAP-TEMPLATE.md](MAP-TEMPLATE.md). Show it to the user before creating the issue, and say so if the repo is public. After that, update it at the end of every round without asking. Reread the issue just before each update, since another session may have changed it.

The body holds the current state only. At the end of a session, add one comment: what changed and why.

## 7. Close the session

Stop when the user does, or when a block is ready; the map doesn't have to be finished. Reply with:

- what this session agreed, and what it overturned;
- sources you couldn't reach, and what each would have answered;
- the next step, as a command to run: `/shape <block>, from <map link>`, `/teach <topic>`, or `/discover <map link>` with the question to pick up.

Done when the map matches the conversation and someone who missed it could carry on from the map alone.

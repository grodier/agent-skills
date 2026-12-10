# Prototypes

A prototype is throwaway code that answers one question. The question decides its shape.

- **Logic or data question** ("can we parse these feeds?", "what does the ranking produce?"): one runnable file or script that prints its full state after each step. No tests, no persistence, no polish.
- **UI question** ("which layout?"): 2–3 variants reachable side by side (one route with a switch, or one page per variant), captured with the repo's Screenshots command at phone and desktop widths and in each theme the app has. Without a Screenshots command, write a minimal one-off capture and say so.

Run each variant in its own subagent on a throwaway branch named `prototype/<topic>`. Each returns: what it built, how to run it, screenshots or output, and one line on what it taught.

Bring back to the user: the question, a comparison (table or screenshot grid), your recommendation and why. Push the branch if screenshots need a home; never merge it.

Done when the user picks. Record the decision and its reason in the spec; if it is a one-way door that passes the ADR test, record an ADR. Delete or abandon the branch.

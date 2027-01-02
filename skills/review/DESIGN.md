# Design rules

The design pass applies these to every diff, on top of the repo's own conventions doc. Each rule came from a point an owner raised in review that the passes before it missed. `/retro` adds a rule when that happens again, sharpens one that should have fired, and deletes one that hasn't fired in four retros. The commit that adds or changes a rule names the PR behind it. A deleted rule's number isn't reused: scorecards record rules by number.

The examples show one case each, from different kinds of project. Look for the rule's reason in the diff, not for the example.

A rule applies only where its reason holds. Breaking one is a **fix**; a call that comes down to taste is a **consider**.

1. **Name things for a reader who hasn't seen the diff.** If a name makes a reader ask "what is this?", it's wrong. Name the job or the thing, not where it first appears or where it sits on screen: a position like "under" or "top" changes with the screen width. One name means one type: a time and the text made from it don't share a name. Name the lasting job, not today's contents: if the next feature would make the name wrong, it's too narrow. Don't fix that with a vague name such as `process` or `handle`, and a job that really is narrow keeps its narrow name.
   *Why:* names are read far more than written, and a vague one spreads to every caller. One that lists today's contents needs renaming with each feature, or ends up wrong.
   *Example:* a field called `bar` on a page's data says nothing at the call site; `navigation` does. `lastCooked` is a time in one type and the text "3 days ago" in another: call the text `lastCookedLabel`. A game's main loop called `draw_until_closed` is wrong once it also moves the camera; `run_main_loop` would have lasted.
2. **A helper returns data and an error; its caller decides the response.** A helper that builds data doesn't also report the error to the user, or log and swallow it.
   *Why:* the response depends on the caller (an error page, an exit code, a retry), and a helper that makes it can't be reused or tested alone.
   *Example:* `loadConfig()` prints "bad config" and exits, so a test can't call it with a bad file and a server can't keep its old config. Return the error and let `main` print and exit.
3. **Data belongs to what owns it, not to the first place it's shown.** A value about a thing is a field on that thing's type. A page's data holds the domain values it is about, named for what they are, and the view derives each control from them; it holds no field named for the one control that uses it. Code that two files share lives in a file for shared code, not in one of the two.
   *Why:* the next component or control that needs the value otherwise reaches through the first, or repeats it.
   *Example:* a search page's data has `addButtonTarget`. Give it the `folder` being searched, and let the view work out the button's target from that.
4. **One field over one method per case.** When a choice will gain more values, store the value and compare it where it's used. Don't add one predicate per value.
   *Why:* each new case should be a value, not new API.
   *Example:* `isDebug()`, `isRelease()` and `isProfile()` on a build become one `mode` field, compared where it matters.
5. **Change the rule; don't add a second one that undoes it.** If a style, default or layer has to be taken back off in some cases, it's set at the wrong level.
   *Why:* every undo is a place the two can disagree.
   *Example:* a logger adds timestamps to every line, and the JSON output strips them again. Add timestamps in the text output only.
6. **Markup carries no ids that only tests use, in anything rendered more than once.** Tests find elements by what they do: a link's target, a button's text, what a screen reader hears.
   *Why:* a partial shown twice repeats its ids, which is invalid HTML, and ids pin tests to markup.
   *Example:* a card carries `id="save-button"` for a test and is shown twice on a page. Drop the id and have the test find the button by its text, "Save".
7. **Fixtures are plain literals in the function that uses them.** Sample data for a test or a demo isn't a name the whole file or package can see.
   *Why:* widely visible names are shared, can be shadowed, and suggest a reuse that doesn't exist.
   *Example:* `SAMPLE_MESH`, a constant at the top of a renderer's test file, is used by one test. Write the vertices inside that test.
8. **A suggestion that adds a type, method, field or layer says what it removes, or why the simpler form fails.** Without that, it's dropped. This applies to review findings too.
   *Why:* review suggestions that each added a little left the code more complex than the ask needed.
   *Example:* "extract a `RetryPolicy` type" for one call that retries three times removes nothing, and the loop it replaces works. Drop the suggestion.
9. **A convention applies only where its reason holds.** Before applying a rule, check its reason against this case, not just its wording.
   *Why:* a rule applied by wording adds things nobody needs.
   *Example:* a repo wraps every file read in a retry because its files sit on a network drive. A read of a file compiled into the program can't fail that way, so it gets no retry.
10. **Build for the users, data and clients that exist.** No redirects for addresses nobody has, migrations of data nobody stored, or options for callers that don't exist yet. When the ask itself asks for one, raise it as a **consider** against the ask. A rare case, such as a browser without JavaScript or text near its length limit, is no reason to reject the simpler form unless it loses someone's data; take the simpler form and list the case as a known limit.
   *Why:* each is code to read, test and keep working for a case that never comes.
   *Example:* a command-line tool nobody has installed yet renames `--out` to `--output` and keeps `--out` as a deprecated alias. Just rename it.
11. **Delete a wrapper once it only returns a constant or passes one call through.** When a change shrinks a helper to that, the change removes it and its callers use the value or call directly.
   *Why:* a name for a fixed value makes the reader look it up, and asks for a name for every other value.
   *Example:* `recipesPath()` only returns `"/recipes"`. Delete it and write `"/recipes"` at each call.
12. **Things of the same kind get the same mechanism.** Two pages, handlers or stores doing the same job get their data the same way. A difference needs a reason the code can name.
   *Why:* a reader who learns one expects the other to match, and the odd one out is where bugs hide.
   *Example:* a renderer's texture loader returns a handle, while its new mesh loader takes a callback. Return a handle from both, unless meshes have a reason to differ.
13. **A field is filled every time its type is loaded, or it isn't on the type.** If only some queries fill it, fill it in all of them or return it separately. A comment saying who fills it is the sign.
   *Why:* an unfilled field looks like a real zero, so a reader takes "not loaded" for "none".
   *Example:* `User.loginCount` is filled by the query that lists users and is 0 when one user is loaded. Fill it in both, or have the list return the counts beside the users.
14. **Build a conditional list by adding to it.** Start with what every case needs, then add the extras inside the condition. Don't write out the whole list once per branch. A type annotation needed only to make the branches agree is a sign of this.
   *Why:* the reader has to compare the branches to find the difference, and shared items are repeated.
   *Example:* `if debug { layers = [surface, validation] } else { layers = [surface] }` becomes `layers = [surface]`, then `if debug { layers.push(validation) }`.

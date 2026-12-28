# Design rules

The design pass applies these to every diff, on top of the repo's own conventions doc. Each rule came from a point an owner raised in review that the passes before it missed. `/retro` adds a rule when that happens again, sharpens one that should have fired, and deletes one that hasn't fired in four retros.

A rule applies only where its reason holds. Breaking one is a **fix**; a call that comes down to taste is a **consider**.

1. **Name things for a reader who hasn't seen the diff.** If a name makes a reader ask "what is this?", it's wrong. Name the job or the thing, not where it first appears or where it sits on screen: a position like "under" or "top" changes with the screen width. One name means one type: a time and the text made from it don't share a name.
   *Why:* names are read far more than written, and a vague one spreads to every caller. *Source:* recipe-box#81, `bar`, `barPage` and `initial`; recipe-box#108, `UnderTab`; recipe-box#121, `LastCooked`, a time on the recipe and text on its row.
2. **A helper returns data and an error; its caller decides the response.** A helper that builds data doesn't also write an error page or log and swallow the error.
   *Why:* the response depends on the caller (an HTML page, JSON, a retry), and a helper that writes it can't be reused or tested alone. *Source:* recipe-box#81, a page-data helper that called `serverError`.
3. **Data belongs to what owns it, not to the first place it's shown.** A value about a thing is a field on that thing's type. A page's data holds the domain values it is about, named for what they are, and the view derives each control from them; it holds no field named for the one control that uses it. Code that two files share lives in a file for shared code, not in one of the two.
   *Why:* the next component or control that needs the value otherwise reaches through the first, or repeats it. *Source:* recipe-box#81, the space nested under the top bar; recipe-box#90, a space's key kept beside the space; recipe-box#113, `AddTo`, the Add button's answer, where the page was about a filtered space; recipe-box#121, `execer`, used by two stores and kept in one store's file.
4. **One field over one method per case.** When a choice will gain more values, store the value and compare it where it's used. Don't add one predicate per value.
   *Why:* each new case should be a value, not new API. *Source:* recipe-box#81, `SettingsIsCurrent`, which needed a method per link.
5. **Change the rule; don't add a second one that undoes it.** If a style, default or layer has to be taken back off in some cases, it's set at the wrong level.
   *Why:* every undo is a place the two can disagree. *Source:* recipe-box#81, a `:has` rule that removed the page column `body` had set.
6. **Markup carries no ids that only tests use, in anything rendered more than once.** Tests find elements by what they do: a link's target, a button's text, what a screen reader hears.
   *Why:* a partial shown twice repeats its ids, which is invalid HTML, and ids pin tests to markup. *Source:* recipe-box#81, two ids on the top bar repeated on the parts page.
7. **Fixtures are plain literals in the function that uses them.** Sample data for a development page or a test isn't a package-level name.
   *Why:* package-level names are shared, can be shadowed, and suggest a reuse that doesn't exist. *Source:* recipe-box#81, a package-level parts-page fixture.
8. **A suggestion that adds a type, method, field or layer says what it removes, or why the simpler form fails.** Without that, it's dropped. This applies to review findings too.
   *Why:* review suggestions that each added a little left the code more complex than the ask needed. *Source:* recipe-box#81, a nested data struct and a per-link method, both from review suggestions and both undone.
9. **A convention applies only where its reason holds.** Before applying a rule, check its reason against this case, not just its wording.
   *Why:* a rule applied by wording adds things nobody needs. *Source:* recipe-box#81, a back link on a page the top bar already leads to.
10. **Build for the users, data and clients that exist.** No redirects for addresses nobody has, migrations of data nobody stored, or options for callers that don't exist yet. When the ask itself asks for one, raise it as a **consider** against the ask. A rare case, such as a browser without JavaScript or text near its length limit, is no reason to reject the simpler form unless it loses someone's data; take the simpler form and list the case as a known limit.
   *Why:* each is code to read, test and keep working for a case that never comes. *Source:* recipe-box#113, a redirect from an old address in an app with no users, written into the spec; recipe-box#121, `DateIsDefault`, kept so the date wasn't blank without JavaScript.
11. **Delete a wrapper once it only returns a constant or passes one call through.** When a change shrinks a helper to that, the change removes it and its callers use the value or call directly.
   *Why:* a name for a fixed value makes the reader look it up, and asks for a name for every other value. *Source:* recipe-box#113, `landingPath` and `recipesPath`, both just `"/recipes"`.
12. **Things of the same kind get the same mechanism.** Two pages, handlers or stores doing the same job get their data the same way. A difference needs a reason the code can name.
   *Why:* a reader who learns one expects the other to match, and the odd one out is where bugs hide. *Source:* recipe-box#90, Settings loading its space one way and the space pages another.
13. **A field is filled every time its type is loaded, or it isn't on the type.** If only some queries fill it, fill it in all of them or return it separately. A comment saying who fills it is the sign.
   *Why:* an unfilled field looks like a real zero, so a reader takes "not loaded" for "none". *Source:* recipe-box#121, `CookCount` and `LastCooked`, which only lists of recipes filled.
14. **Build a conditional list by adding to it.** Start with what every case needs, then add the extras inside the condition. Don't write out the whole list once per branch. A type annotation needed only to make the branches agree is a sign of this.
   *Why:* the reader has to compare the branches to find the difference, and shared items are repeated. *Source:* groundwork#38, `(&[_], &[_])` for Vulkan's layers and extensions.

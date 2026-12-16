# Design rules

The design pass applies these to every diff, on top of the repo's own conventions doc. Each rule came from a point an owner raised in review that the passes before it missed. `/retro` adds a rule when that happens again, sharpens one that should have fired, and deletes one that hasn't fired in four retros.

A rule applies only where its reason holds. Breaking one is a **fix**; a call that comes down to taste is a **consider**.

1. **Name things for a reader who hasn't seen the diff.** If a name makes a reader ask "what is this?", it's wrong. Name the job or the thing, not where it first appears.
   *Why:* names are read far more than written, and a vague one spreads to every caller. *Source:* recipe-box#81, `bar`, `barPage` and `initial`.
2. **A helper returns data and an error; its caller decides the response.** A helper that builds data doesn't also write an error page or log and swallow the error.
   *Why:* the response depends on the caller (an HTML page, JSON, a retry), and a helper that writes it can't be reused or tested alone. *Source:* recipe-box#81, a page-data helper that called `serverError`.
3. **Data belongs to what owns it, not to the first place it's shown.** If the page shows a value too, it sits on the page's data, not nested under one component.
   *Why:* the next component that shows it otherwise reaches through the first. *Source:* recipe-box#81, the space nested under the top bar.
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

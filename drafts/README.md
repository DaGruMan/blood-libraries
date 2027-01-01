# drafts

Saves what someone is writing, while they write it, from a [blood-web](https://github.com/anomalyco/blood-web) page.

- Waits for a pause in the typing, then saves.
- Sends one save at a time, so an old one can't arrive last and win.
- Tries again when the network or the server fails, and stops when the server says no.
- Keeps only the key of what changed, never the text, so each save sends what is there at that moment.

```blood
struct Page { text: str, saves: drafts.Queue }
enum Msg { Type(str), Leave, Save(drafts.Event) }

fn on(mut s: Page, move msg: Msg, mut c: web.Cmds<Msg>) {
    match move msg {
        .Type(text) => { s.text = text.clone(); s.saves.touch("note") },
        .Leave => s.saves.hurry(),                        // the page is being closed: don't wait for a pause
        .Save(ev) => match s.saves.step(move ev) {
            .Refused { key, status, .. } => (),           // tell them
            _ => (),
        },
    }
    if s.saves.next() is .Some(key) {
        let id = c.fetch(web.Request.post("/save/$key", .Text(s.text.clone())))
        s.saves.sent(key, id)
    }
}

fn listen(s: Page, mut sub: web.Subs<Msg>) { s.saves.listen(mut sub) { move ev => .Save(move ev) } }
```

`unsaved()` says whether to show "Saving" and whether to warn before the page closes. [The tests](drafts_tests.blood) hold a
complete small page.

blood-web has no releases yet, so this is pinned to one commit of it, which [package.blood](package.blood) names. Your page has
to use the same one.

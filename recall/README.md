# recall

Asks a question of a pile of notes, and gives back the passages that answer it best.

```blood
let docs: Vec<recall.Doc> = [
    recall.Doc { about: "The car", text: "We sold the old van in March. The buyer paid cash." },
    recall.Doc { about: "Kitchen", text: "The tap drips. Nora repaired it twice." },
]
let found = recall.search(docs, recall.read("who fixed the tap?", recall.Words.english()), 3)
// found[0].doc == 1, found[0].quote == "The tap drips. Nora repaired it twice."
```

- **Other words count.** "fixed" finds "repaired", and "vehicle" finds "van". The lists are plain lines of words in
  `Words.alike`, so you can add your own or write them for another language.
- **Endings and slips are forgiven.** "burning" finds "burned", and "Okafro" finds "Okafor" if nobody wrote "Okafro".
- **It can know when.** Number your texts by chapter, session or meeting, and say so:

  ```blood
  let words = recall.Words.english()
  words.periods.push("meeting")
  // Now "last meeting", "in meeting 3" and "at the beginning" say where to look.
  ```

- **It quotes.** You get the sentences that match, what comes right after them, and how much of the question they cover.
  A question that nothing matches gets an empty list.

It reads every text for each question, which suits hundreds or a few thousand notes: 2,000 notes of a dozen sentences
each took about 75 ms on a cloud server. For bigger collections, or phrases and filters, take a library with an index, such as
[adonm/blood-bm25](https://github.com/adonm/blood-bm25). It is a search and not an AI: it can't reason or sum up.
The word lists and endings are English.

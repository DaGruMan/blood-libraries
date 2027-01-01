# mentions

Finds who and what a text talks about.

```blood
let names = mentions.Index.new()
names.add("Mara Vell", 1)
names.add("The Salt Crown", 2)
let hits = names.scan("Mara Vell slept at the salt crown.")         // owners 1 and 2, once each
let new = mentions.unknown("Lady Corwen Ash arrived.", ["Mara"], 8) // ["Lady Corwen Ash"]
```

- `Index` holds the names you know, each with a number of yours. One owner can have several names.
- `scan` gives each owner it finds and how often, in the order they first appear. It matches whole words in any case, finds
  "Mara's", and takes the longest name where two overlap. Names of one word need three bytes or more.
- `unknown` finds runs of two or more capitalized words that you don't have yet, such as "Order of the Lamp". A
  single capitalized word is left out, because every sentence starts with one. It is a rule of thumb for English, not
  a language model.

For any pattern and not just names, or for very large sets, use a real multi-pattern matcher, such as
[Blood-Libs/aho-corasick](https://github.com/Blood-Libs/aho-corasick).

# rolls

What games and generators need on top of `std.rand`. Everything takes a `std.rand.Rng`, and the same seed gives the same
result.

## Dice

```blood
let rng = std.rand.seeded(42)
let total = rolls.dice(mut rng, "2d6+3")?
let stats = rolls.parse_dice("4d6kh3")?      // four dice, keep the highest three
let t = stats.roll(mut rng)                  // t.total, and t.dice with each die and whether it was kept
let edge = stats.range()                     // (3, 18)
```

`kh` keeps the highest and `kl` the lowest, `d%` has a hundred sides, and groups and numbers can be added and taken away.
What isn't dice fails with `BadDice`, which says where, and so does a throw of more than 10,000 dice.

## Random tables

```blood
let t = rolls.Tables.new()
t.add("weather", "1-3 fog\n4-5 rain\n6 snow")
t.add("meeting", "{2d4} wolves\na pedlar\nnobody")
let r = t.roll(mut rng, "weather")                                // .Some(Result { number: 2, text: "fog" })
let line = t.fill(mut rng, "A night of {weather}. You meet {meeting}.")
```

One result on a line, with bullets or not. Lines numbered like a printed table are as likely as their range is wide, and `00` is a hundred. A name
in braces rolls on that table, and dice in braces are thrown. Tables that ask for each other come to an end, and one roll brings in a megabyte of text at most.

## Picks

- `weighted(mut rng, [1, 0, 3])` gives an index, by weight.
- `sample(mut rng, n, k)` gives `k` different numbers below `n`, without a list of all `n`.
- `Bag` hands out everything once before anything comes again, and nothing twice in a row.
- `fork(seed, "rivers")` is a generator of its own for one part of a world, so that changing how rivers are made doesn't
  move the towns.

## Points

`scatter(mut rng, 800, 600, 25)` covers an area with points that are never closer together than 25, for trees, stars or
spawn points. Whole numbers only.

For terrain and textures, use Blood's own `noise` package.

## Changes

Since v0.2.0: `scatter` fills maps narrower than half the gap, where it used to leave most of them empty, so a seed gives other
points there. In a d100 table, `00` is 100. `parse_dice` takes at most 10,000 dice, and `Tables.fill` writes at most 1 MB.

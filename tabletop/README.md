# tabletop

Fifth edition rules for programs about tabletop games: character sheets, stat blocks, encounter difficulty and treasure.
The creatures themselves are in [`srd`](../srd/README.md), and more of them, under a stricter license, in
[`ogl`](../ogl/README.md).

## Character sheets

```blood
let s = tabletop.Sheet {
    name: "Adda Reed",
    classes: [tabletop.Class { name: "Rogue", subclass: "Thief", level: 5 }],
    abilities: tabletop.Scores { dex: 17, int: 14 },
    saves: [.Dex, .Int],
    skills: [tabletop.Skill { name: "Stealth", rank: .Expert }],
}
let sneak = s.skill("Stealth")          // 9: 3 from Dexterity, and the proficiency bonus of 3 twice
let dodge = s.save(.Dex)                // 6
let sees = s.passive("Perception")      // 10
```

A sheet keeps what a player decides and works out the rest. It also holds attacks, spells, slots, items, coins, features and
a description. When a printed sheet says something the rules don't, `s.set_total("Stealth", 11)` keeps that. Every field has
a default, so `std.json.decode<tabletop.Sheet>` still opens what you saved before a field existed.

## Stat blocks

```blood
let c = tabletop.read_creature(text)?   // pasted from notes: fails with NotACreature if it isn't one
let bonus = c.save(.Wis)
let again = c.to_text()                 // in the layout of the SRD 5.2.1
```

It reads that layout and the older one, with "Armor Class" and "Challenge", with or without Markdown. Put each trait and
action on a line of its own. Lines after it that don't start with a name belong to it.

## Encounters

```blood
let xp = tabletop.budget([3, 3, 3, 4], .Moderate)                     // 1,050
let fight = tabletop.measure([3, 3, 3, 4], [.of(2), .of(2)])          // fight.xp, fight.difficulty, fight.warnings
let packs = tabletop.suggest(mut rng, [3, 3, 3, 4], .High, ratings)   // which of your creatures, and how many
```

`suggest` spends as much of the budget as it can without going over. It takes at most three kinds of creature and two for
each character, and none rated above the lowest level in the party. Creatures worth next to nothing are only picked when no others fit.

## Treasure

```blood
let found = tabletop.pocket(mut rng, .of(1))                  // about 10 gold pieces
let store = tabletop.hoard(mut rng, .of(10), srd.items())     // coins, valuables and up to four magic items
```

The SRD says what magic items are worth, but has no tables for treasure. The amounts, gems and art here are our own, so
don't expect those of a printed book: a hoard is worth about twice its owner's experience in gold, and a pocket about a
twentieth.

## Credit

The tables for experience, budgets, proficiency and item values come from the SRD 5.2.1. If your program shows people
things from it, the licence asks you to show this too:

> This work includes material from the System Reference Document 5.2.1 ("SRD 5.2.1") by Wizards of the Coast LLC, available
> at https://www.dndbeyond.com/srd. The SRD 5.2.1 is licensed under the Creative Commons Attribution 4.0 International
> License, available at https://creativecommons.org/licenses/by/4.0/legalcode.

The code is under the MIT license. This is an unofficial library, compatible with fifth edition.

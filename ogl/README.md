# ogl

297 creatures that the SRD 5.2.1 doesn't have, as stat blocks for [`tabletop`](../tabletop/README.md): river and shadow
dragons, divi, boggards, bigger giants and trolls, and many people, from an apprentice mage to a spymaster.

```blood
let .Some(smith) = ogl.creature("Azer Forgemaster") else { return }
let hard = smith.cr.text()              // "4"
let list = ogl.listings()               // the name, kind, rating and experience of every creature
```

It works like [`srd`](../srd/README.md) and doesn't need it. `creatures()` and `listings()` read all 297 stat blocks, so
keep what they give. The text adds about 580 KB to your program.

They follow the older fifth edition layout, so an attack says "Melee Weapon Attack" where the SRD 5.2.1 says "Melee Attack
Roll". Two words come from the game they were written for: a creature is **bloodied** at half its hit points or fewer, and
**fatigue** and **strife** are conditions with seven levels. A creature with "Elite Recovery" is meant to be as hard as two
of its rating.

## The license is not MIT

**This package is under the [Open Game License 1.0a](OPEN-GAME-LICENSE.txt), and that is stricter than the licenses of the
other libraries here.**

- **Open Game Content:** every stat block in the `creatures_*.blood` files, names included.
- **Not Open Game Content:** the code in `ogl.blood` and the tests, which is under the MIT license.

If you pass on a program or a page with these stat blocks in it, you have to:

1. carry the whole license with it, with its copyright notices. It is in `ogl.LICENSE`, so you can show it;
2. add your own copyright notice to section 15;
3. say clearly which parts are Open Game Content;
4. not advertise with the names of the people and companies in section 15, and not claim to be compatible with a trademark.

This is a summary, and the license is what counts. If you don't want those duties, leave this package out: nothing else here
depends on it.

## Where it comes from

Every stat block comes from the work that section 15 names as "Monstrous Menagerie", which its publisher also offers as
part of its [A5E System Reference Document](https://a5esrd.com/a5esrd), under the Open Game License among others.

- The text is from [a5e-monster-data](https://github.com/ronanchilvers/a5e-monster-data), at commit 073c778.
- The ability scores, saves, AC, hit points and ratings were compared with
  [open5e-api](https://github.com/open5e/open5e-api), which has the same creatures under the Open Game License 1.0a. Ratings
  below 1 come from there, because the first source had lost them.
- The two share some mistakes, so every block was also checked against itself: hit points against hit dice, and saves and
  skills against scores. The scores of both divi and the fallen solar were wrong, and now match the publisher's document.
  Other numbers that don't add up are left alone, since the document has such slips too: its bugbear, for one.

Changes: the layout is the one `tabletop` reads, with plain hyphens and straight quotes. Initiative, experience and the
proficiency bonus are worked out from Dexterity and the rating, and so are seven skill bonuses in Animal Handling and Sleight
of Hand that the first source had lost. About a dozen slips in the text, such as missing spaces, are corrected. Advice on
tactics and paragraphs of background are left out. So are creatures whose names are in the SRD 5.2.1, three named characters,
and one creature whose rating differed between the sources.

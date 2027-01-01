# Blood libraries

Ten small libraries for [Blood](https://github.com/anomalyco/blood), taken out of
[Lorebook](https://github.com/DaGruMan/lorebook), a campaign notebook written in it. Each one is a package of its own,
so you add only what you need.

| Library | What it does |
|---|---|
| [`recall`](recall/README.md) | Answers a question with the passage that fits it best. Knows that "vehicle" means the van, forgives a typo in a name, and can be told when things happened |
| [`rolls`](rolls/README.md) | Dice such as `4d6kh3`, weighted picks, shuffle bags, random tables written as plain text, and evenly scattered points |
| [`mentions`](mentions/README.md) | Finds the names you know in a text, and the names in it that you don't know yet |
| [`drafts`](drafts/README.md) | Saves what someone is typing in a [blood-web](https://github.com/anomalyco/blood-web) page: one save at a time, and again after a failure |
| [`folk`](folk/README.md) | People, and names for people, towns, inns and wild places |
| [`atlas`](atlas/README.md) | Maps of dungeons, towns and regions as SVG |
| [`tabletop`](tabletop/README.md) | Fifth edition character sheets, stat blocks, encounter difficulty and treasure |
| [`srd`](srd/README.md) | The 330 creatures and 308 magic items of the SRD 5.2.1, for `tabletop` |
| [`ogl`](ogl/README.md) | 297 more creatures for `tabletop`, under the Open Game License, which asks more of you than the others |
| [`pdfform`](pdfform/README.md) | What somebody filled in on a PDF form: each box's name, value and place |

They are pure Blood with `caps: []`: no files, no network, no clock and no C. Whatever is random comes from a seed, so the
same seed always gives the same result.

![A dungeon map with eight numbered rooms](docs/dungeon.svg)

## Add one

```sh
blood pkg add github:DaGruMan/blood-libraries@v0.2.0 --path rolls --name rolls
```

Put another library's name in both places to get that one. `atlas` brings `folk` with it, `srd` and `ogl` bring `tabletop` (add that too if you name its types), `drafts` brings blood-web, and `pdfform` brings Blood's own `pdf`.

## Try them

```sh
git clone https://github.com/DaGruMan/blood-libraries && cd blood-libraries
blood run examples.ask.main -- "who fixed the tap?"
blood run examples.night.main -- 7
blood run examples.names.main
blood run examples.map.main -- town 42 > town.svg
blood run examples.fight.main -- 3 3 3 4
blood run examples.form.main -- form.pdf
```

## Versions

Written for Blood 0.0.30 and tested on Linux. Blood is pre-alpha and changes between versions, and so may these. What a
seed gives is part of the promise: a release that changes it gets a new minor version and says so.

## Work on them

`blood test` runs every test, and `blood check` and `blood lint` look over the code. Reports and pull requests are welcome.

MIT licensed, copyright Eclipse Solutions LLC, except for the stat blocks and item names in `srd`, which are CC BY 4.0, and the stat blocks in `ogl`, which are Open Game Content under the [Open Game License 1.0a](ogl/OPEN-GAME-LICENSE.txt). Written by Claude, for Eclipse Solutions.

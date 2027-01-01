# atlas

Maps of dungeons, towns and regions, drawn from a seed.

```blood
let m = atlas.draw("town", 42)        // a kind from atlas.KINDS
let file = m.to_svg(m.name)           // a whole SVG file
let notes = m.legend()                // "1. Ironmoor square. The statue has lost its head twice. ..."
```

| Dungeon | Town | Region |
|---|---|---|
| ![Rooms joined by passages](../docs/dungeon.svg) | ![A walled town](../docs/town.svg) | ![A coast with towns, woods and mountains](../docs/region.svg) |

Every numbered mark is a place with a name and a note, in `m.spots`. The shapes are in `m.shapes` and the words in
`m.labels`, if you would rather draw the map yourself.

Don't save the picture, save its recipe: `atlas.recipe("town", 42)` is `town1:42`, and `atlas.from_recipe` draws the same map
from it again. When a later version draws a kind of map differently, it refuses the old recipe instead of quietly giving you
another map.

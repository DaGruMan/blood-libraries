# folk

People and names, rolled from a seed.

```blood
let rng = std.rand.seeded(7)
let p = folk.person(mut rng)                     // name, walk, role, look, manner, want and secret
let name = folk.full_name(mut rng, "northern")   // a style from folk.STYLES
let town = folk.place_name(mut rng)
let inn = folk.inn_name(mut rng)
let peaks = folk.wild_name(mut rng, "mountains") // or "wood" or "sea"
```

The names are put together from sounds, so they don't run out soon. Roles, looks, manners, wants and secrets come from
lists you can use on their own: `folk.roles("crime")`, `folk.SECRETS`. They suit a fantasy world, and the names are in
Latin letters.

For addresses, emails and other test data, see [blood_faker](https://github.com/Punit-Choudhary/blood_faker).

# Poker table cup and chip holder

Drop-in replacement tray for the V-shaped cutouts at the corners of an octagon poker table top. A cup well sits at the bend, with two chip grooves down each leg. It's too long for a Bambu A1 mini, so it prints as six pieces that glue together.

![Assembled holder](images/assembled.png)

![Exploded view: three tub pieces below, three rim pieces above](images/exploded.png)

![Cross section through the chip grooves](images/section.png)

## Before you print all of it

The length, insert width and bend angle are **estimates**.

1. Print **plate 1** (cup piece) first and drop it into the cutout at the bend. It has the full insert width and the bend angle, so it checks both.
2. Measure **one leg of the cutout along its long side**, the edge nearest the outside of the table, from the end corner to the bend. The default model expects about 151 mm. If yours differs, put the measurement in `cutout_leg` and re-export the other plates.

## Files

| File | What it is |
| --- | --- |
| [`poker_table_holder.scad`](poker_table_holder.scad) | Parametric OpenSCAD source |
| [`poker_table_holder.3mf`](poker_table_holder.3mf) | OrcaSlicer project: four A1 mini plates with the settings below |
| `plate_1` to `plate_4` `.stl` | The same four plates as plain STLs |

| Plate | Pieces | Time | PETG |
| --- | --- | --- | --- |
| 1 | Cup tub | 1 h 09 min | 31 g |
| 2 | Two chip-groove tubs | 2 h 45 min | 79 g |
| 3 | Center rim | 37 min | 13 g |
| 4 | Two end rims | 33 min | 11 g |

One holder takes about 5 hours and 134 g (OrcaSlicer 2.3.2 estimates).

## Assembly

Every seam locks together with dovetail tabs, and small pegs on the tubs fit pockets under the rims.

1. Dry-fit everything. If the dovetails are too tight, raise `tab_clear` (0.08 mm per side; 0.15 printed loose) or sand them lightly.
2. On a flat surface, glue the two chip-groove tubs to the cup tub. The dovetails slide in from above.
3. Glue the center rim on top. It bridges both tub seams.
4. Lower the two end rims into the center rim's sockets, glue, and clamp until cured.

Use epoxy or a gel superglue; PETG doesn't bond with PVA or ordinary wood glue. For wet cups, run a bead around the cup well where the rim meets the tub.

## Print settings

Already set in the 3MF for a Bambu Lab A1 mini with a 0.4 mm nozzle:

- Material: PETG (Generic PETG profile)
- Layer height: 0.2 mm
- Walls: 3
- Infill: 25%, rectilinear
- Brim: none
- Supports: none. Tubs print floor-down, rims print face-down.

## Dimensions

| Parameter | Default | Notes |
| --- | --- | --- |
| `cutout_leg` | 0 | Long-side edge of one cutout leg. When set, it replaces `total_length` |
| `total_length` | 280 | Estimated. Rim, end to end |
| `length_along` | `center` | Where that was measured: `center`, `tips`, `inside` or `outside` |
| `rim_width` | 98.43 | Outside width |
| `insert_width` | 85.73 | Estimated. The part that drops into the cutout |
| `bend_angle` | 135 | Estimated |
| `depth` | 12.7 | Below the table surface |
| `lip` | 6.35 | Rim overhang |
| `cup_d` | 76.2 | |
| `groove_w` | 41 | Chip groove opening |
| `groove_rows` | 2 | Grooves side by side per leg, 1 or 2 |
| `wall` | 2.5 | Walls, floor and rim thickness |
| `tab_clear` | 0.08 | Dovetail clearance per side |

Legs up to about 170 mm (`cutout_leg`) still fit the A1 mini plates.

## License

This design is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). You're free to share and adapt it, including commercially, as long as you give credit. See the repository [LICENSE](../LICENSE).

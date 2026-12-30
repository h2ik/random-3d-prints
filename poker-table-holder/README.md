# Poker table cup and chip holder

Drop-in replacement tray for the V-shaped cutouts at the corners of an octagon poker table top. A cup well sits at the bend, with two chip grooves down each leg. It's too long for a Bambu A1 mini, so it prints as six pieces that glue together.

![Assembled holder](images/assembled.png)

![Exploded view: three tub pieces below, three rim pieces above](images/exploded.png)

![Cross section through the chip grooves](images/section.png)

## Fit

Sized for a cutout measured with a tape: each leg 6 1/2" along the outside edge and 5 1/4" along the inside, 3 1/2" wide, at an octagon's 135° corner. The tub has about 1 mm of play per side, and the rim overlaps the ends by 8 mm to hide small errors in the leg length.

**Print plate 1 (cup piece) first** and drop it into the cutout at the bend to check the width and angle. For a different table, change `cutout_leg` and `cutout_width`, and keep `insert_width` about 2 mm under the cutout width.

## Files

| File | What it is |
| --- | --- |
| [`poker_table_holder.scad`](poker_table_holder.scad) | Parametric OpenSCAD source |
| [`poker_table_holder.3mf`](poker_table_holder.3mf) | OrcaSlicer project: four A1 mini plates with the settings below |
| `plate_1` to `plate_4` `.stl` | The same four plates as plain STLs |

| Plate | Pieces | Time | PETG |
| --- | --- | --- | --- |
| 1 | Cup tub | 1 h 10 min | 32 g |
| 2 | Two chip-groove tubs | 3 h 05 min | 89 g |
| 3 | Center rim | 39 min | 14 g |
| 4 | Two end rims | 39 min | 14 g |

One holder takes about 5.5 hours and 149 g (OrcaSlicer 2.3.2 estimates).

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
| `cutout_leg` | 165.1 | Outside edge of one cutout leg, corner to bend |
| `cutout_width` | 88.9 | Width of the cutout |
| `total_length` | 280 | Rim, end to end. Only used when `cutout_leg` is 0 |
| `length_along` | `center` | Where that was measured: `center`, `tips`, `inside` or `outside` |
| `rim_width` | 101.6 | Outside width |
| `insert_width` | 87 | The part that drops into the cutout |
| `bend_angle` | 135 | Octagon corner |
| `depth` | 12.7 | Below the table surface |
| `end_lip` | 8 | Rim overhang past the tub at the ends |
| `cup_d` | 76.2 | |
| `groove_w` | 41 | Chip groove opening |
| `groove_rows` | 2 | Grooves side by side per leg, 1 or 2 |
| `wall` | 2.5 | Walls, floor and rim thickness |
| `tab_clear` | 0.08 | Dovetail clearance per side |

Legs up to about 168 mm (`cutout_leg`) still fit the A1 mini plates.

## License

This design is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). You're free to share and adapt it, including commercially, as long as you give credit. See the repository [LICENSE](../LICENSE).

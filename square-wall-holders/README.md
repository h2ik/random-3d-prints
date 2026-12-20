# Square wall holders

Wall-mounted cradles that hold two nested steel / framing squares flat against the wall. The short arm (tongue) sits on edge in the slot and the long blade hangs straight down from the heel. One pair of cradles holds both squares.

![Two cradles, ready to print](images/preview.png)

![Cross section showing the slot, lip and countersunk screw hole](images/cross_section.png)

## Files

| File | What it is |
| --- | --- |
| [`square_wall_holder.scad`](square_wall_holder.scad) | Parametric OpenSCAD source (Customizer-friendly) |
| [`square_wall_holder_x2.stl`](square_wall_holder_x2.stl) | Two cradles, default settings |
| [`square_wall_holder_x2.3mf`](square_wall_holder_x2.3mf) | OrcaSlicer project with the print settings below already applied |

## Design notes

- **Slot** fits two squares side by side (2 × 2.6 mm steel + 1.2 mm clearance = 6.4 mm), with a lead-in chamfer on the lip so they drop in easily.
- **Mounting:** two #8/#9 flat-head (bugle-head) construction screws per cradle, 28 mm apart. The holes are countersunk with the heads inset 1 mm below the surface, and placed above the lip so a driver reaches them straight on.
- **Prints upright exactly as modeled** (slot floor on the bed, slot open to the top). Every wall is vertical and the screw holes are teardrops, so it needs no supports.
- **Chamfered edges** on every outside edge (1.2 mm).
- Default size per cradle: 50 × 19.4 × 37.5 mm (W × D × H).

## Mounting

Mount one cradle about 25 mm from the heel's inside corner and the other near the tip of the shorter tongue. The balance point of the squares sits between them.

## Print settings

Sliced in OrcaSlicer (the 3MF carries these per object; pick your PETG filament profile in Orca):

- Material: PETG
- Walls: 4
- Infill: 25%, rectilinear
- Brim: none
- Supports: none

## Customizing

Open `square_wall_holder.scad` in OpenSCAD and use the Customizer panel:

| Section | Parameter | Default | Notes |
| --- | --- | --- | --- |
| Square | `square_thickness` | 2.6 | Measure your steel with calipers |
| | `square_width` | 32 | Width of the arm in the slot (only sets plate height) |
| | `squares_per_slot` | 2 | How many squares nest in one slot |
| | `slot_clearance` | 1.2 | Added on top of the stacked thickness |
| Holder | `holder_width` | 50 | Along the wall |
| | `plate_t` | 8 | Back plate thickness |
| | `floor_t` | 6 | Slot floor |
| | `lip_h` / `lip_t` | 14 / 5 | Front lip height and thickness |
| | `lead_in` | 2 | Chamfer on the inside of the lip |
| | `edge_chamfer` | 1.2 | Chamfer on outside edges |
| Screws | `screw_clear_d` | 5.0 | Shank clearance |
| | `head_d` | 9.5 | Countersink diameter at the head |
| | `cs_angle` | 90 | Countersink included angle |
| | `head_inset` | 1.0 | How far below the surface the head sits |
| | `screw_spacing` | 28 | Center to center |
| Output | `part` | `set` | `single` or `set` |
| | `count` | 2 | Cradles in the set |

## License

This design is licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). You're free to share and adapt it, including commercially, as long as you give credit. See the repository [LICENSE](../LICENSE).

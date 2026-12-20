// Wall cradle for steel / framing squares (holds two nested squares)
// The squares hang flat against the wall: the short arm (tongue) sits on edge
// in the slot, the long blade hangs straight down from the heel.
// One pair holds both squares. Mount one ~25 mm from the heel's inside corner
// and one near the tip of the shorter tongue; the balance point sits between them.
//
// Axes: X = along wall, Y = out from wall, Z = up.
// PRINT UPRIGHT exactly as modeled (slot floor on the bed, slot open to the top).
// Every wall is vertical, so nothing bridges or hangs; screw holes are teardrops.

/* [Square] */
square_thickness = 2.6;   // measure the steel with calipers
square_width     = 32;    // width of the arm that sits in the slot (only sets plate height)
squares_per_slot = 2;     // how many squares nest side by side in one slot
slot_clearance   = 1.2;   // added on top of the stacked thickness

/* [Holder] */
holder_width   = 50;      // along the wall
plate_t        = 8;       // back plate thickness (room for an inset countersink)
floor_t        = 6;       // slot floor
lip_h          = 14;      // front lip height above the slot floor
lip_t          = 5;
lead_in        = 2;       // chamfer on the inside of the lip so the squares drop in easily
edge_chamfer   = 1.2;     // chamfer on every outside edge

/* [Screws: #8/#9 construction screws, flat/bugle head] */
screw_clear_d  = 5.0;     // shank clearance
head_d         = 9.5;     // countersink diameter at the head
cs_angle       = 90;      // included angle of the countersink
head_inset     = 1.0;     // how far below the surface the head sits
screw_spacing  = 28;      // center to center, side by side

/* [Output] */
part  = "set";            // "single" or "set"
count = 2;                // cradles in the set (one pair holds both squares)

$fn = 64;

slot_w  = squares_per_slot * square_thickness + slot_clearance;
depth   = plate_t + slot_w + lip_t;
plate_h = max(floor_t + lip_h + head_d + 8, floor_t + square_width - 4);
screw_z = floor_t + lip_h + (plate_h - floor_t - lip_h) / 2;   // above the lip so a driver reaches it straight on

// side profile in the Y-Z plane
module profile() {
    polygon([
        [0, 0], [depth, 0], [depth, floor_t + lip_h],
        [plate_t + slot_w + lead_in, floor_t + lip_h],
        [plate_t + slot_w, floor_t + lip_h - lead_in],
        [plate_t + slot_w, floor_t], [plate_t, floor_t],
        [plate_t, plate_h], [0, plate_h]
    ]);
}

module octa(r) {
    polyhedron([[r,0,0],[-r,0,0],[0,r,0],[0,-r,0],[0,0,r],[0,0,-r]],
               [[0,2,4],[2,1,4],[1,3,4],[3,0,4],[2,0,5],[1,2,5],[3,1,5],[0,3,5]]);
}

// shrink by the chamfer, then grow back with an octahedron: every convex edge gets a 45° chamfer
module body() {
    c = edge_chamfer;
    minkowski() {
        translate([c, 0, 0]) rotate([90, 0, 90])
            linear_extrude(holder_width - 2 * c) offset(delta = -c) profile();
        octa(c);
    }
}

// 2D teardrop, point toward +Y (becomes +Z after rotation) so the hole roof is self-supporting
module teardrop(d) {
    r = d / 2;
    union() {
        circle(d = d);
        polygon([[-r * cos(45), r * sin(45)], [0, r * sqrt(2)], [r * cos(45), r * sin(45)]]);
    }
}

module screw_hole() {
    cs_depth = (head_d - screw_clear_d) / 2 / tan(cs_angle / 2);
    // shank, through the plate
    translate([0, -1, 0]) rotate([-90, 0, 0])
        linear_extrude(plate_t + 2) mirror([0, 1, 0]) teardrop(screw_clear_d);
    // inset counterbore (open into the slot side)
    translate([0, plate_t - head_inset, 0]) rotate([-90, 0, 0])
        linear_extrude(head_inset + slot_w) mirror([0, 1, 0]) teardrop(head_d);
    // countersink cone
    translate([0, plate_t - head_inset - cs_depth, 0]) rotate([-90, 0, 0])
        cylinder(d1 = screw_clear_d, d2 = head_d, h = cs_depth + 0.01);
}

module cradle() {
    difference() {
        body();
        for (dx = [-screw_spacing / 2, screw_spacing / 2])
            translate([holder_width / 2 + dx, 0, screw_z]) screw_hole();
    }
}

if (part == "single") cradle();
else for (i = [0 : count - 1]) translate([i * (holder_width + 10), 0, 0]) cradle();

// Drop-in cup + chip holder for the V-shaped cutouts in an octagon poker table top.
//
// Two glued layers: a TUB that drops into the cutout and a RIM that rests on the felt.
// Each layer is three pieces, and the rim seams are offset from the tub seams, so every
// joint is lapped by a solid piece. The cup well has no seam in it.
// Tubs print floor-down, rims print face-down. No supports.
//
// Axes: X = across the table corner, +Y = toward the table's outside corner, Z = up.
// Z=0 is the table surface (underside of the rim).

/* [Measurements] */
// Measured on the table, 1/4 inch tape accuracy
cutout_leg    = 165.1;   // 6 1/2": outside edge of ONE leg of the cutout, corner to bend (0 = use total_length)
cutout_width  = 88.9;    // 3 1/2": width of the cutout
total_length  = 280;     // rim, end to end. Only used when cutout_leg = 0
length_along  = "center";// [center, tips, inside, outside] how total_length was measured
rim_width     = 101.6;   // outside width: overlaps the felt 6.35 per side
insert_width  = 87.0;    // part that drops into the cutout: about 1 mm of play per side
bend_angle    = 135;     // octagon corner
depth         = 12.7;    // how far the tub hangs below the table surface
end_lip       = 8;       // rim overhang past the tub at the ends (covers slack in the leg measurement)
cup_d         = 76.2;
groove_w      = 41;      // chip groove opening at the top
wall          = 2.5;     // walls, floor and rim thickness

/* [Layout] */
groove_rows   = 2;       // [1, 2] chip grooves side by side in each leg

/* [Fit and finish] */
leg_clearance = 1.0;     // taken off each end when cutout_leg is used
tub_corner_r  = 4;
rim_corner_r  = 7;
edge_chamfer  = 1.0;

/* [Assembly] */
bulkhead      = 5;       // solid wall at both ends of the chip grooves
rim_seam      = 72;      // rim seam, distance from the bend along each leg
seam_gap      = 0.1;     // glue gap per face
peg_d         = 3;
peg_h         = 1.2;
peg_clear     = 0.4;     // on diameter
tab_clear     = 0.08;    // per side, dovetail tabs in the tub and rim seams (0.15 printed loose in PETG)

/* [Output] */
part = "assembled";      // [assembled, exploded, section, tub_center, tub_legs, rim_center, rim_ends]

$fn = 96;
half   = (180 - bend_angle) / 2;           // each leg swings back by this much
miter  = tan(half);
leg_offset = length_along == "outside" ? -rim_width / 2 * miter
           : length_along == "inside"  ?  rim_width / 2 * miter : 0;
rim_leg = cutout_leg > 0 ? cutout_leg - leg_clearance - cutout_width / 2 * miter + end_lip
        : length_along == "tips" ? (total_length / 2 - rim_width / 2 * sin(half)) / cos(half)
        : total_length / 2 + leg_offset;    // centerline, bend to end
tub_leg  = rim_leg - end_lip;
tub_seam = cup_d / 2 + wall;
g_start  = tub_seam + bulkhead;
g_end    = tub_leg - bulkhead;
g_depth  = depth + wall - wall;             // table surface + rim, minus the floor
g_r      = (pow(groove_w / 2, 2) + pow(g_depth, 2)) / (2 * g_depth);
g_z      = wall + g_r - g_depth;            // groove axis height
g_half0  = sqrt(g_r * g_r - g_z * g_z);     // half width where the tub meets the rim
g_y      = groove_rows == 2 ? insert_width / 2 - wall - g_half0 : 0;

echo(rim_leg = rim_leg, tub_leg = tub_leg, groove_length = g_end - g_start, groove_radius = g_r,
     rib_top = 2 * g_y - groove_w, chips_per_groove = floor((g_end - g_start) / 3.4),
     rim_center_width = 2 * (rim_seam * cos(half) + rim_width / 2 * sin(half)));
assert(g_end > g_start, "legs too short for a chip groove");
assert(groove_rows == 1 || 2 * g_y - groove_w >= 1.2, "two grooves don't fit: use groove_rows = 1 or a narrower groove");
assert(cutout_leg == 0 || insert_width < cutout_width, "insert_width must be smaller than cutout_width");
assert(tub_leg > rim_seam + 10, "rim_seam too far out");

module leg() { rotate(-half) children(); }                    // +X runs down the right leg
module both() { children(); mirror([1, 0, 0]) children(); }

module slab(len, w, r, inset, z, t) {                          // starts well behind the bend; trimmed later
    translate([0, 0, z]) linear_extrude(t) offset(r - inset) offset(delta = -r)
        translate([-200, -w / 2]) square([200 + len, w]);
}
// V-shaped plate, chamfered on the bottom (cb) and top (ct) edges
module vee(len, w, r, z0, z1, cb = 0, ct = 0) {
    e = 0.01;
    both() intersection() {
        leg() hull() {
            slab(len, w, r, cb, z0, e);
            slab(len, w, r, 0, z0 + cb, e);
            slab(len, w, r, 0, z1 - ct - e, e);
            slab(len, w, r, ct, z1 - e, e);
        }
        translate([-0.001, -300, -50]) cube([300, 600, 100]);
    }
}
module span(s0, s1) {                                          // slice of both legs
    both() intersection() {
        leg() translate([s0, -150, -50]) cube([s1 - s0, 300, 100]);
        translate([-0.001, -300, -50]) cube([300, 600, 100]);
    }
}

module hollows() {
    translate([0, 0, -depth + wall]) cylinder(d = cup_d, h = 50);
    translate([0, 0, wall - edge_chamfer]) cylinder(d1 = cup_d, d2 = cup_d + 2 * edge_chamfer + 0.2, h = edge_chamfer + 0.1);
    both() leg() for (y = groove_rows == 2 ? [-g_y, g_y] : [0])
        translate([g_start, y, g_z]) rotate([0, 90, 0]) cylinder(r = g_r, h = g_end - g_start, $fn = 180);
}

module pegs(d, h) {
    both() leg() for (y = [-1, 1]) {
        translate([tub_seam - 14.6, y * (insert_width / 2 - 6.5), 0]) cylinder(d = d, h = h, $fn = 32);
        for (s = [tub_seam + bulkhead / 2, tub_leg - bulkhead / 2])
            translate([s, y * 30, 0]) cylinder(d = d, h = h, $fn = 32);
    }
}

// Dovetails run the full height, so they print without overhangs and drop straight in from above.
// c grows the outline for the socket; the tab's bottom edge is relieved for elephant's foot.
module dovetail(y, len, w0, w1, c = 0) {                       // root at s = 0, points toward the bend
    translate([0, y]) offset(delta = c) polygon([[2, -w0 / 2], [0, -w0 / 2], [-len, -w1 / 2], [-len, w1 / 2], [0, w0 / 2], [2, w0 / 2]]);
}
module tub_tab_2d(c = 0)  { for (m = [-1, 1]) dovetail(m * 32, 6, 7, 10, c); }
module rim_tab_2d(c = 0)  { for (m = [-1, 1]) dovetail(m * (rim_width / 2 - 4.2), 3, 2.4, 3.4, c); }
module tub_tabs() {
    leg() translate([tub_seam + seam_gap, 0, -depth]) {
        linear_extrude(0.41) tub_tab_2d(-0.3);
        translate([0, 0, 0.4]) linear_extrude(depth - 0.6) tub_tab_2d();   // 0.2 low so the rim still seats
    }
}
module rim_tabs() {
    leg() translate([rim_seam + seam_gap, 0, 0]) {
        linear_extrude(wall - 0.39) rim_tab_2d();
        translate([0, 0, wall - 0.4]) linear_extrude(0.4) rim_tab_2d(-0.25);
    }
}
module tub_sockets() { both() leg() translate([tub_seam, 0, -depth - 1]) linear_extrude(depth + 2) tub_tab_2d(tab_clear); }
module rim_sockets() { both() leg() translate([rim_seam, 0, -1]) linear_extrude(wall + 2) rim_tab_2d(tab_clear); }

module tub() {
    difference() { vee(tub_leg, insert_width, tub_corner_r, -depth, 0, cb = edge_chamfer); hollows(); }
    translate([0, 0, -0.01]) pegs(peg_d, peg_h + 0.01);
}
module rim() {
    difference() {
        vee(rim_leg, rim_width, rim_corner_r, 0, wall, ct = edge_chamfer);
        hollows();
        translate([0, 0, -0.01]) pegs(peg_d + peg_clear, peg_h + 0.31);
    }
}
module right() { intersection() { children(); translate([0, -300, -50]) cube([300, 600, 100]); } }

module tub_center() { difference() { intersection() { tub(); span(-200, tub_seam - seam_gap); } tub_sockets(); } }
module tub_leg_r()  { right() intersection() { tub(); span(tub_seam + seam_gap, 300); } tub_tabs(); }
module rim_center() { difference() { intersection() { rim(); span(-200, rim_seam - seam_gap); } rim_sockets(); } }
module rim_end_r()  { right() intersection() { rim(); span(rim_seam + seam_gap, 300); } rim_tabs(); }

module exploded(d) {
    color("SteelBlue") tub_center();
    color("SkyBlue") both() leg() translate([d * 0.35, 0, 0]) rotate(half) tub_leg_r();
    translate([0, 0, d]) {
        color("DarkOrange") rim_center();
        color("Gold") both() leg() translate([d * 0.35, 0, 0]) rotate(half) rim_end_r();
    }
}

// print layouts, sitting on Z=0. Legs/ends lie square to the bed, side by side.
gap = 2;
if (part == "assembled") exploded(0);
else if (part == "exploded") exploded(70);
else if (part == "section") {                                  // cut across the right leg, through the grooves
    difference() { exploded(0); leg() translate([95, -150, -50]) cube([300, 300, 100]); }
}
else if (part == "tub_center") translate([0, 0, depth]) tub_center();
else if (part == "tub_legs") for (i = [0, 1])
    translate([-tub_seam, (i - 0.5) * (insert_width + gap), depth])
        if (i == 0) rotate(half) tub_leg_r();
        else translate([tub_seam + tub_leg, 0, 0]) rotate(-half) mirror([1, 0, 0]) tub_leg_r();
else if (part == "rim_center") translate([0, 0, wall]) rotate([0, 180, 0]) rim_center();
else if (part == "rim_ends") for (i = [0, 1])
    translate([(i ? 1 : -1) * (gap / 2 + 3), 0, wall])   // 3 = rim tab length
        rotate([0, 180, 0]) translate([-(i ? 1 : -1) * 0, 0, 0])
        if (i == 0) translate([-rim_seam, 0, 0]) rotate(half) rim_end_r();
        else translate([rim_seam, 0, 0]) rotate(-half) mirror([1, 0, 0]) rim_end_r();

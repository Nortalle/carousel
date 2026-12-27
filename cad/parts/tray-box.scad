// Tray box, P-07 to P-10: the floor (P-07), the side walls (P-08), the back
// wall (P-09) and the front wall (P-10) of one tray, 9 mm birch plywood
// (T-19), cut on the CNC router (ADR-0036). The side walls run the whole
// depth; the floor and the front and back walls sit between them, the
// floor's underside flush with the walls'. The parts are butt-jointed and
// held, without glue (K-09), by 3.5 x 30 mm wood screws (H-15) put in through a
// wall's face, countersunk, into a pilot hole in the next part's edge: the
// heads are on the walls' outer faces, nothing stands inside the tray. The
// side and back walls are cut lower by the top frame's thickness, and lower
// again under its corner plates (top-frame.scad, ADR-0034). Each side wall
// takes the two lugs (P-01) in routed slots, their screws (H-05) in
// countersunk holes, and under each slot a relief pocket on its inner face
// (lug.scad); the left and right walls are mirror images.
//
// Coordinates: x along the depth from the tray's front, y across the width
// from the left side wall's outer face, z up from the tray's bottom. Each
// part's 2D outline (for the DXF) is drawn in its own plane: a side wall in
// (x, z) as seen from outside the left wall, the back and front walls in
// (y - tray_wall, z), the floor in (x - tray_wall, y - tray_wall).
//
// Router files (flat = true): one per operation, the parts laid out the
// same way in each, every part with its inner face up (the left side wall
// drawn mirrored, the right one as drawn): op = "pocket" the relief
// pockets, lug_slot_relief deep; op = "mark" the box screws' holes, a
// 1 mm circle to engrave at each; op = "cut" the outlines, the lug slots
// and the M8 holes, through. The countersinks are drilled afterwards from
// the outer faces, on the drill press, at the marks.
//
// Traces to: P-07, P-08, P-09, P-10, H-15; SC-10, SC-11, SC-12, SC-20,
// SC-21, SC-40; ADR-0026, ADR-0029, ADR-0031, ADR-0032, ADR-0034,
// ADR-0036, ADR-0037; K-02, K-04, K-08, K-09, K-11, K-15; R-36.
//
// Estimates used (see cad/lib/parameters.scad): the screws' pitch, pilot,
// allowed loads and countersink, the box joints' loads from the grillage,
// the plate's play, the router's nesting use, the load factor, plywood
// strength and creep.
//
// Breaking runs (each must stop with ERROR):
//   -D 'box_screw_length=24'       (the box screws bite too little into the edges)
//   -D 'router_bit=10'             (the router bit does not fit the lug slots)
//   -D 'box_joint_axial=600'       (a box screw is pulled too hard)
//   -D 'router_sheet=[300,200]'    (a part does not fit the router)
//   -D 'top_frame_plate=[40,120]'  (the back wall's notches reach the back bar's screws)
//   -D 'wall_above_slot_min=40'    (the plywood above a lug slot reaches the lowered top)
//   -D 'box_screw_pitch_max=30'    (the box screws' tips meet at a corner)
//   -D 'tray_load=60'              (the floor bends too much)
//
// Render and router files: scripts/render-parts.sh (build/parts/tray-box.png,
// build/parts/tray-box-cut.dxf, tray-box-mark.dxf, tray-box-pocket.dxf).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>

flat = false;                      // true: the parts laid flat, inner faces up, for the router files
op = "cut";                        // with flat: "cut", "mark" or "pocket" (see above)
explode = 0;                       // a positive value draws the parts apart, for the render

// --- Sizes ---
bar_t = top_frame_bar[1];
plate_t = top_frame_plate_bar[1];
wall_flat = tray_wall_flat;                     // the side and back walls' top under the bar (kinematics.scad)
wall_notch = tray_wall_notch;                   // under a corner plate
inner = [tray_depth - 2 * tray_wall, tray_outer_width - 2 * tray_wall];   // the floor, between the walls
back_notch = top_frame_plate[1] - tray_wall + top_frame_plate_play;   // along the back wall's top at each end, with the plate's play
x_knee = tray_wall_knee;                         // the side wall's slope meets the lowered top

// --- Box screws (H-08): n along each joint, evenly spread ---
function spread(a, b, n) = [for (k = [0 : n - 1]) a + (k + 0.5) * (b - a) / n];
function count(l) = ceil(l / box_screw_pitch_max);
n_floor_side = count(inner[0]);
n_floor_end = count(inner[1]);
n_side_back = count(wall_notch);
floor_side_x = spread(tray_wall, tray_depth - tray_wall, n_floor_side);      // through each side wall into the floor's edge
floor_end_y = spread(tray_wall, tray_outer_width - tray_wall, n_floor_end);  // through the front and back walls into the floor's edges
side_back_z = spread(0, wall_notch, n_side_back);                             // through each side wall into the back wall's ends
side_front_z = front_wall_height / 2;                                         // one through each side wall into the front wall's end
screw_z = tray_wall / 2;                                                      // the floor's mid-thickness
bite = box_screw_length - tray_wall;
pitches = [inner[0] / n_floor_side, inner[1] / n_floor_end, wall_notch / n_side_back];
box_screws = 2 * n_floor_side + 2 * n_floor_end + 2 * n_side_back + 2;
// At each corner of the floor, the side wall's screws (along y, at x) and
// the end walls' screws (along x, at y) lie at the same height: their tips
// must stop short of each other.
corner_gaps = [min(floor_side_x) - wood_screw / 2 - box_screw_length, tray_depth - box_screw_length - max(floor_side_x) - wood_screw / 2,
               min(floor_end_y) - wood_screw / 2 - box_screw_length];   // the front wall's end screw lies beside the end screws' tips too
csk = wood_screw_head + screw_countersink_over;                               // a box screw's countersink as cut
end_ligament = tray_wall / 2 - csk / 2;                                       // the end screws' countersinks to the side wall's front and back edges

// --- Lug slots, screws and relief pockets in a side wall (lug.scad) ---
slot_size = [lug_length + 2 * lug_slot_play, lug_thickness + 2 * lug_slot_play];
slots = [for (lg = lugs) [[lg[0] - slot_size[0] / 2, lg[1] - lug_slot_play], slot_size]];
lug_holes = [for (lg = lugs) for (o = lug_screw_offsets) [lg[0] + o[0], lg[1] - o[1]]];
reliefs = [for (s = slots) [[s[0][0], s[0][1] - lug_root_fillet - lug_slot_play], [s[1][0], lug_root_fillet + lug_slot_play]]];
dog_r = router_bit / 2;
dog_overcut = router_dog_overcut;              // a dog-bone reaches past the slot's edges by this, at the corners
boss_tops = [for (b = wall_bosses) b[0][1] + b[1][1]];
function cut_top(x) = x >= top_frame_notch_x ? wall_notch : min(wall_flat, wall_top(x));   // the side wall's top as cut
above_slots = [for (k = [0 : len(slots) - 1]) min(cut_top(slots[k][0][0]), cut_top(slots[k][0][0] + slots[k][1][0])) - (slots[k][0][1] + slots[k][1][1]) - dog_overcut];
// The floor: simply supported on its long edges' screws across the tray,
// the design load spread over it, with the load factor; its sag with
// creep (the load held for months). An estimate: the walls' fixity and the
// mat are left out.
floor_moment = load_factor * tray_load * gravity * inner[1] / 8;
floor_stress = floor_moment / (inner[0] * pow(tray_wall, 2) / 6);
floor_sag = 5 * tray_load * gravity * pow(inner[1], 3) / (384 * plywood_modulus * inner[0] * pow(tray_wall, 3) / 12) * (1 + plywood_creep);

// --- Parts' areas and mass (birch plywood, S-23) ---
side_area = tray_depth * wall_flat - (x_knee - tray_wall) * (wall_flat - front_wall_height) / 2 - tray_wall * (wall_flat - front_wall_height)
            - (tray_depth - top_frame_notch_x) * plate_t;
back_area = inner[1] * wall_flat - 2 * back_notch * plate_t;
front_area = inner[1] * front_wall_height;
floor_area = inner[0] * inner[1];
tray_area = 2 * side_area + back_area + front_area + floor_area;     // mm2, holes left in
box_mass = tray_area * tray_wall * plywood_density / 1e9;
function tray_box_mass() = box_mass;                   // for tray-3d.scad
function tray_box_screws() = box_screws;               // H-15 per tray, for tray-3d.scad and the bill of materials
sheets = ceil(tray_count * tray_area / (router_nest_use * router_sheet[0] * router_sheet[1]));
frame_screw_y_back = top_frame_back_screw_y;

run_checks = true;
if (run_checks) {
  assert(bite >= wood_screw_bite_min * wood_screw, str("a box screw bites ", bite, " mm into the next part's edge, under ", wood_screw_bite_min * wood_screw));
  assert(csk <= tray_wall - 1 && end_ligament >= 0.5 && side_front_z - wood_screw / 2 >= 1 && front_wall_height - side_front_z - wood_screw / 2 >= 1,
         "a box screw's countersink or the front wall's screw does not fit the plywood");
  echo("CHECK", "box screws through a 9 mm face into the next part's edge: bite (6 d, EN 1995-1-1), countersinks within the face and", end_ligament,
       "mm from the side walls' ends, the front wall's end screw within its 15 mm (H-15, ADR-0036)", bite, ">=", wood_screw_bite_min * wood_screw, [csk, tray_wall - 1], "ok");
  assert(min(corner_gaps) >= 1, str("box screws meet at a corner of the floor: gaps ", corner_gaps, " mm"));
  echo("CHECK", "box screws' tips clear of each other at the floor's corners", corner_gaps, ">=", 1, "mm ok");
  echo("INFO", "box screws per tray:", 2 * n_floor_side, "floor to side walls,", 2 * n_floor_end, "floor to front and back walls,", 2 * n_side_back, "back wall,", 2,
       "front wall; pitches", pitches, "mm (the grillage spreads them at", box_screw_pitch_max, "mm)");
  joint = load_factor * [box_joint_axial, box_joint_lateral];
  joint_use = pow(joint[0] / wood_screw_axial, 2) + pow(joint[1] / wood_screw_lateral, 2);
  assert(joint_use <= 1, str("a box screw is loaded to ", joint_use, " of its allowed pull and shear"));
  echo("CHECK", "most loaded box screw, pull along it and load across it, with the load factor (grillage, top-transfer-stiffness.md section 9; EN 1995-1-1, 8.7.3)",
       joint, "N against", [wood_screw_axial, wood_screw_lateral], "N:", joint_use, "<=", 1, "ok");
  assert(floor_stress <= plywood_bending_allowed && floor_sag <= floor_sag_max, str("the floor: ", floor_stress, " N/mm2, sag ", floor_sag, " mm"));
  echo("CHECK", "floor under the design load, across the tray between its screwed edges, with the load factor; its sag with creep (K-04, SC-40)",
       floor_stress, "<=", plywood_bending_allowed, "N/mm2", floor_sag, "<=", floor_sag_max, "mm ok");
  assert(slot_size[1] >= router_bit && slot_size[0] >= router_bit, str("the ", router_bit, " mm router bit does not fit the ", slot_size, " mm lug slot"));
  assert(min(above_slots) >= wall_above_slot_min - 0.01, str("a dog-bone leaves ", above_slots, " mm of plywood above a lug slot"));
  echo("CHECK", "lug slots routed with the inventory bit, dog-bones in their corners, the plywood above them past the dog-bones (ADR-0031, R-12)", slot_size, ">=", router_bit,
       above_slots, ">=", wall_above_slot_min, "ok");
  assert(max(boss_tops) <= wall_notch, "a lug slot's boss reaches the lowered top");
  assert(x_knee < side_full_x && x_knee > tray_wall, "the lowered top does not meet the slope behind the front wall");
  echo("CHECK", "side wall cut lower by the frame bar and the corner plate, above the slots' bosses; the slope meets the lowered top at", x_knee,
       "before the full height at", side_full_x, "ok");
  notch_clear = top_frame_back_screw_y[0] - wood_screw_head / 2 - (back_notch + tray_wall);
  assert(notch_clear >= countersink_web_min && min(side_back_z) - wood_screw >= 0 && max(side_back_z) + wood_screw <= wall_notch,
         str("the back wall's notches come ", notch_clear, " mm from the back bar's first screw, or its end screws leave the wall"));
  echo("CHECK", "back wall's notches clear of the back bar's wood screws, its end screws within its height", notch_clear, ">=", countersink_web_min, side_back_z, "ok");
  parts = [["floor", inner], ["side wall", [tray_depth, wall_flat]], ["back wall", [inner[1], wall_flat]], ["front wall", [inner[1], front_wall_height]]];
  for (p = parts) assert(max(p[1]) <= max(router_sheet) && min(p[1]) <= min(router_sheet), str("the ", p[0], " does not fit the router"));
  echo("CHECK", "every box part fits the router; one tray's parts take", tray_area / 1e6, "m2, the six trays", sheets,
       "sheet(s) of 9 mm plywood at", router_nest_use, "nesting (K-11 fails for the unit: four plywood thicknesses, parts.md)", "ok");
  echo("INFO", "cut list per tray, 9 mm birch plywood, CNC router, inner faces up: floor", inner[0], "x", inner[1], "mm; 2 side walls", tray_depth, "x", wall_flat,
       "mm (mirror images), slots", slot_size, "mm with dog-bones, lug screw holes", screw_large_hole, "mm, relief pockets", lug_slot_relief,
       "mm deep, notched", tray_depth - top_frame_notch_x, "x", plate_t, "mm at the back, with dog-bones; back wall", inner[1], "x", wall_flat, "mm, notched", back_notch, "x", plate_t,
       "mm at the ends, with dog-bones; front wall", inner[1], "x", front_wall_height, "mm; box screw holes marked. Then on the drill press: box screw holes", wood_screw_hole,
       "mm through, countersunk", csk, "mm on the outer faces with a depth stop; lug screw holes countersunk", screw_large_head + screw_countersink_over,
       "mm on the side walls' outer faces; the slots' inner lower edges filed to", lug_slot_chamfer, "mm. Pilot holes", wood_screw_pilot, "mm in the edges at assembly");
  echo("INFO", "box mass", box_mass, "kg; screws", box_screws, "x H-15");
}

// --- 2D outlines ---
module dog_bone(p, d) translate(p + d * dog_r / sqrt(2)) circle(r = dog_r, $fn = 24);   // at an inside corner p, d pointing into the cut
module dog_slot(o, s) {
  translate(o) square(s);
  for (c = [[0, 0], [1, 0], [0, 1], [1, 1]]) dog_bone(o + [c[0] * s[0], c[1] * s[1]], [c[0] == 0 ? 1 : -1, c[1] == 0 ? 1 : -1]);
}
side_outline = [[0, 0], [tray_depth, 0], [tray_depth, wall_notch], [top_frame_notch_x, wall_notch], [top_frame_notch_x, wall_flat],
                [x_knee, wall_flat], [tray_wall, front_wall_height], [0, front_wall_height]];
side_screw_holes = concat([for (x = floor_side_x) [x, screw_z]], [for (z = side_back_z) [tray_depth - tray_wall / 2, z]], [[tray_wall / 2, side_front_z]]);
end_screw_holes = [for (y = floor_end_y) [y - tray_wall, screw_z]];
module side_wall_2d(holes = true) {   // the outline, slots and M8 holes; with holes, the box screws' holes too (the 3D drawing)
  difference() {
    intersection() {   // the bosses may rise over the slope, never over the lowered top
      union() { polygon(side_outline); for (b = wall_bosses) translate(b[0]) square(b[1]); }
      polygon([[0, 0], [tray_depth, 0], [tray_depth, wall_notch], [top_frame_notch_x, wall_notch], [top_frame_notch_x, wall_flat], [0, wall_flat]]);
    }
    for (s = slots) dog_slot(s[0], s[1]);
    dog_bone([top_frame_notch_x, wall_notch], [1, 1]);
    for (h = lug_holes) translate(h) circle(d = screw_large_hole, $fn = 32);
    if (holes) for (h = side_screw_holes) translate(h) circle(d = wood_screw_hole, $fn = 16);
  }
}
module back_wall_2d(holes = true) {
  difference() {
    polygon([[0, 0], [inner[1], 0], [inner[1], wall_notch], [inner[1] - back_notch, wall_notch], [inner[1] - back_notch, wall_flat],
             [back_notch, wall_flat], [back_notch, wall_notch], [0, wall_notch]]);
    dog_bone([back_notch, wall_notch], [-1, 1]);
    dog_bone([inner[1] - back_notch, wall_notch], [1, 1]);
    if (holes) for (h = end_screw_holes) translate(h) circle(d = wood_screw_hole, $fn = 16);
  }
}
module front_wall_2d(holes = true) {
  difference() {
    square([inner[1], front_wall_height]);
    if (holes) for (h = end_screw_holes) translate(h) circle(d = wood_screw_hole, $fn = 16);
  }
}
module side_pockets_2d() for (r = reliefs) translate(r[0]) square(r[1]);
module marks_2d(holes) for (h = holes) translate(h) circle(d = 1, $fn = 12);
module floor_2d() { square(inner); }

// --- 3D: each part in place ---
module countersink(d_head, d_hole) cylinder(d1 = d_head, d2 = d_hole, h = (d_head - d_hole) / 2, $fn = 24);
module wood_screw_at() {   // a 3.5 mm wood screw, head at the origin, along +z
  color(colour_screw) { translate([0, 0, 0]) cylinder(d1 = wood_screw_head, d2 = wood_screw, h = (wood_screw_head - wood_screw) / 2, $fn = 16);
                        cylinder(d = wood_screw, h = box_screw_length, $fn = 12); }
}
module mirror_if(m) { if (m) mirror([0, 1, 0]) children(); else children(); }
// A side wall in place: left (outer face at y = 0) or right (outer face at y = tray_outer_width).
module side_wall_3d(right = false, screws = true) {
  translate([0, right ? tray_outer_width : 0, 0]) mirror_if(right) {
    color(colour_tray_box) difference() {
      rotate([90, 0, 0]) translate([0, 0, -tray_wall]) linear_extrude(tray_wall) side_wall_2d();
      // countersinks on the outer face (y = 0), relief pockets on the inner face
      for (h = lug_holes) translate([h[0], -0.01, h[1]]) rotate([-90, 0, 0]) countersink(screw_large_head + screw_countersink_over, screw_large_hole);
      for (p = side_screw_holes) translate([p[0], -0.01, p[1]]) rotate([-90, 0, 0]) countersink(csk, wood_screw_hole);
      for (r = reliefs) translate([r[0][0], tray_wall - lug_slot_relief, r[0][1]]) cube([r[1][0], lug_slot_relief + 0.01, r[1][1]]);
    }
    if (screws) for (p = side_screw_holes) translate([p[0], 0, p[1]]) rotate([-90, 0, 0]) wood_screw_at();
  }
}
module back_wall_3d() {
  color(colour_tray_box) difference() {
    translate([tray_depth, tray_wall, 0]) rotate([90, 0, 90]) translate([0, 0, -tray_wall]) linear_extrude(tray_wall) back_wall_2d();
    for (y = floor_end_y) translate([tray_depth + 0.01, y, screw_z]) rotate([0, -90, 0]) countersink(csk, wood_screw_hole);
  }
  for (y = floor_end_y) translate([tray_depth, y, screw_z]) rotate([0, -90, 0]) wood_screw_at();
}
module front_wall_3d() {
  color(colour_tray_box) difference() {
    translate([tray_wall, tray_wall, 0]) rotate([90, 0, 90]) translate([0, 0, -tray_wall]) linear_extrude(tray_wall) front_wall_2d();
    for (y = floor_end_y) translate([-0.01, y, screw_z]) rotate([0, 90, 0]) countersink(csk, wood_screw_hole);
  }
  for (y = floor_end_y) translate([0, y, screw_z]) rotate([0, 90, 0]) wood_screw_at();
}
module floor_3d() { color(colour_tray_box) translate([tray_wall, tray_wall, 0]) linear_extrude(tray_wall) floor_2d(); }
module tray_box(e = 0) {
  floor_3d();
  translate([0, -e, 0]) side_wall_3d(false);
  translate([0, e, 0]) side_wall_3d(true);
  translate([e, 0, 0]) back_wall_3d();
  translate([-e, 0, 0]) front_wall_3d();
}

// The router layout: the floor, the two side walls (the left one mirrored,
// so that both show their inner face), the back wall, the front wall.
gap2d = 10;
lay = [[0, 0], [inner[0] + gap2d + tray_depth, 0], [inner[0] + gap2d, wall_flat + gap2d], [0, inner[1] + gap2d], [0, inner[1] + wall_flat + 2 * gap2d]];
if (flat) {
  if (op == "cut") {
    translate(lay[0]) floor_2d();
    translate(lay[1]) mirror([1, 0]) side_wall_2d(false);
    translate(lay[2]) side_wall_2d(false);
    translate(lay[3]) back_wall_2d(false);
    translate(lay[4]) front_wall_2d(false);
  } else if (op == "mark") {
    translate(lay[1]) mirror([1, 0]) marks_2d(side_screw_holes);
    translate(lay[2]) marks_2d(side_screw_holes);
    translate(lay[3]) marks_2d(end_screw_holes);
    translate(lay[4]) marks_2d(end_screw_holes);
  } else if (op == "pocket") {
    translate(lay[1]) mirror([1, 0]) side_pockets_2d();
    translate(lay[2]) side_pockets_2d();
  } else assert(false, str("op must be cut, mark or pocket, not ", op));
} else tray_box(explode);

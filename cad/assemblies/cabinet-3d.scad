// The whole unit in 3D, as designed so far: the carcass, worktop, fixed
// front and flap (see-through), the six trays (each with a block of
// contents in its own colour, so it can be followed through the cycle),
// and in both side strips the column loops with their pins, couplers and
// shaft plate, the transfer loops with their forks, the transfer supports,
// the worm drive and the transfer line, the cross chain, and on side A the
// handle, its chain, its lock disc and the crank. Everything moves with
// the cycle and the phase, as in the side view; the crank's angle is a
// parameter of its own, for the animation, and the render script turns it
// at an illustrative speed (the real drive turns it 16 times a column step
// and 4 times a transfer, drive-train-2d.scad). The checks run also echo a
// LEGEND row per kind of part, from colours.scad, which the render script
// draws beside the video and in the 3D viewer.
//
// It shows how the slices fit together; the parts and the 2D models check
// themselves. Not drawn, because not designed yet: the brackets and
// bearings of the transfer line and the worm, the guards, the backing
// guides, the selector's shift rods and lever, the flap's hinge and catch,
// the handle lock's pawl.
//
// Coordinates: x along the depth from the closed front's outer face
// (the side view's x), y across the width from the carcass's left inner
// face, z up from the floor (the side view's y). Side A is at y small,
// which is on the right seen from the front; the design does not yet say
// which side of the cabinet takes the handle (AS-08).
//
// Traces to: SC-01, SC-02, SC-03, SC-07, SC-26; F1, F2, F5, F6 of
// docs/02-design/mechanism.md; ADR-0020, ADR-0021, ADR-0023, ADR-0026,
// ADR-0029, ADR-0031, ADR-0039 to ADR-0046; P-01 to P-18; K-05, K-10;
// R-12, R-41.
//
// SC-26 (the unit fits the reference, smallest and largest cabinets): check 2
// is its "fits inside the carcass", run here for the reference cabinet only.
// The smallest cabinet (carcass_width=400, carcass_depth=460,
// board_thickness=16) stops in parameters.scad on K-05's back gap, and the
// largest (900, 590, carcass_height=800, board_thickness=19) on the pitch
// against the tray height, before this model's checks: the parameters do
// not yet adapt to the range (docs/02-design/README.md).
//
// Checks only:
//   openscad --hardwarnings -o build/cabinet-3d.echo cad/assemblies/cabinet-3d.scad
// One view:
//   openscad --hardwarnings -D 'run_checks=false' -D 'phase=0.75' \
//     -o build/cabinet-3d.png --imgsize=1600,1200 --colorscheme=Tomorrow \
//     --camera=300,300,480,62,0,322,2600 cad/assemblies/cabinet-3d.scad
// The video, the views and the 3D viewer: scripts/render-cabinet-3d.sh
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the .echo file.
// Breaking runs (each must stop with ERROR):
//   -D 'strip_framing=83'    (the strip's layers no longer fit between the tray and the carcass side)
//   -D 'cross_chain_x=560'   (the cross chain leaves the carcass's inner box)

include <../lib/transfer.scad>   // includes drive.scad, kinematics.scad and parameters.scad
include <../lib/colours.scad>
use <../parts/tray-box.scad>
use <../parts/top-frame.scad>
use <../parts/shaft-plate.scad>
use <tray-side-3d.scad>

// --- View ---
cycle = 0;          // cycle shown, 0 to 5
phase = 0;          // phase shown, 0 to 1
flap_angle = 0;     // 0 closed, 90 open level, 180 hanging down
crank_angle = 0;    // the crank about its shaft, 0 parked pointing down
show_carcass = true;
show_plates = true;  // false leaves the see-through shaft plates out, for a close look at the strip
show_strip = [true, true];   // side A's and side B's strip (the handle is drawn either way), so that one side can be seen through
flap_see = false;    // true draws the flap more see-through, while the trays move
run_checks = true;

// --- Presentation constants ---
fn = 40;
contents_share = 0.45;   // the block of contents drawn in a tray, as a share of the item height
mat_inset = 1;           // the mat drawn short of the walls all round
sample_count = 400;      // samples of a cycle for the trays' extremes
eps = 1e-6;

// --- Across the width ---
// The trays' outer wall faces; a strip layer z (from the tray wall, as
// a2_layers_from_tray counts it) lies towards the carcass side.
wall_y = [strip_framing + gap, inner_width - strip_framing - gap];
function wy(z, side) = side == 0 ? wall_y[0] - z : wall_y[1] + z;
function wspan(zr, side) = let (a = wy(zr[0], side), b = wy(zr[1], side)) [min(a, b), max(a, b)];

// --- The strips' layers and loops ---
z_chain = [a2_start("chain"), a2_start("chain") + chain_pin_length];
z_transfer = [a2_start("transfer"), a2_start("transfer") + chain_pin_length];
z_plate = [a2_start("fixed"), a2_end("fixed")];
loop_lines = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) [cx, loop_bottom_y(lg), loop_top_y(lg)]];
transfer_loops_cs = [[bottom_transfer_c, 1], [top_transfer_c, -1]];

// --- Checks ---
// 1. The strip's layers, from the tray wall to the shaft plate's outer
//    face, fit between the tray and the carcass side.
strip_need = a2_end("fixed");
if (run_checks) {
  assert(strip_need <= strip_framing + gap, str("the side strip's layers need ", strip_need, " mm, over the ", strip_framing + gap, " mm between the tray and the carcass side"));
  echo("CHECK", "side strip's layers, tray wall to the shaft plate's outer face, within the strip and the K-05 gap (ADR-0029)", strip_need, "<=", strip_framing + gap, "mm ok");
}
// 2. The whole unit inside the carcass (SC-26, reference cabinet): the
//    trays through a cycle and, by their boxes, the parts of both strips
//    within the carcass's inner box (the front's inner face to the back
//    panel's allowance, bottom to top, side to side). The trays' positions
//    do not depend on the cycle and are monotonic within each phase, so
//    their extremes fall at t = 0, 0.5 and 1, which the samples include.
//    Boxed: the shaft plates, the column loops, couplers and wheel, the
//    transfer loops with their forks' sweep, the supports, the worm and top
//    shafts, every part of the transfer line, the cross chain, the handle
//    chain and the lock disc. Not boxed: the pins, which ride on the loops,
//    and the blocks, discs and bridge, which lie on the plates
//    (shaft-plate.scad checks them). The crank, its index disc and the
//    handle shaft's front end stand in front of the front by design
//    (ADR-0045) and are left out.
box_x = [front_inner_x, front_thickness + carcass_depth - back_allowance];
samples = [for (k = [0 : sample_count]) k / sample_count];
tray_x = [for (t = samples) for (i = occupied_slots) slot_position(i, t)[0]];
tray_y = [for (t = samples) for (i = occupied_slots) slot_position(i, t)[1]];
function part_box(pt) = pt[0] == "c" ? [[pt[1][0] - pt[2], pt[1][0] + pt[2]], [pt[1][1] - pt[2], pt[1][1] + pt[2]]] : pt[1];
function world_box(b, zr, side) = [b[0], wspan(zr, side), b[1]];   // side-view box and strip layers to [x, y, z] spans
chain_out = r + chain_half_width;
link_out_r = link_r + link_chain_half_height;
unit_boxes = concat(
  [["the trays", [[min(tray_x), max(tray_x) + tray_depth], wall_y, [min(tray_y), max(tray_y) + tray_height]]]],
  [for (side = [0, 1]) each concat(
    [["a shaft plate", world_box(shaft_plate_box(), z_plate, side)]],
    [for (pt = concat(line_parts(side), drive_shafts(side))) [pt[0], world_box(part_box(pt[1]), pt[2], side)]],
    [for (top = [true, false]) for (g = inner_gears(side, top)) ["an inner gear", world_box(part_box(["c", g, gear_tip(inner_gear_teeth)]), z_inner, side)]],
    [for (l = loop_lines) ["a column loop", world_box([[l[0] - chain_out, l[0] + chain_out], [l[1] - chain_out, l[2] + chain_out]], z_chain, side)]],
    [for (k = [0 : nc - 1]) ["a coupler", world_box(part_box(["c", couplers[k], coupler_r[k] + sprocket_tip]), z_coupler, side)]],
    [["the worm wheel", world_box(part_box(["c", wheel, wheel_tip_diameter / 2]), z_wheel, side)]],
    [["the top shaft and its worm", world_box([[side == 0 ? handle_chain_x : worm_x[0], cross_chain_x], zs(worm_y, worm_tip_diameter / 2)], z_worm, side)]],
    [for (lp = transfer_loops_cs) ["a transfer loop and its forks", world_box([[lp[0][0] - transfer_straight / 2 - dog_reach, lp[0][0] + transfer_straight / 2 + dog_reach], zs(lp[0][1], dog_reach)], [a2_start("transfer"), a2_end("transfer")], side)]],
    [for (rl = concat(rails, [for (rp = rail_posts) [0, rp]])) ["the top lug rail", world_box([[rl[1][0][0], rl[1][0][0] + rl[1][1][0]], [rl[1][0][1], rl[1][0][1] + rl[1][1][1]]], [a2_start("rail"), a2_end("rail")], side)]],
    [for (rl = [runner_rail, hold_down]) ["the runner rail and lip", world_box([[rl[0][0], rl[0][0] + rl[1][0]], [rl[0][1], rl[0][1] + rl[1][1]]], [a2_start("runner"), a2_end("runner")], side)]])],
  [["the cross chain", [zs(cross_chain_x, link_chain_width / 2), [wy(z_worm_axis, 0) - link_out_r, wy(z_worm_axis, 1) + link_out_r], zs(worm_y, link_out_r)]]],
  [for (pt = handle_parts) [pt[0], world_box(part_box(pt[1]), pt[2], 0)]]);
inner_box = [box_x, [0, inner_width], [bottom_y, top_y]];
function room(b) = min([for (a = [0 : 2]) min(b[a][0] - inner_box[a][0], inner_box[a][1] - b[a][1])]);
unit_rooms = [for (u = unit_boxes) room(u[1])];
unit_room = min(unit_rooms);
tightest = [for (k = [0 : len(unit_boxes) - 1]) if (unit_rooms[k] == unit_room) unit_boxes[k][0]][0];
if (run_checks) {
  assert(unit_room >= 0, str(tightest, " leaves the carcass's inner box by ", -unit_room, " mm"));
  echo("CHECK", str("the trays through a cycle and the parts of both strips inside the carcass's inner box (", len(unit_boxes), " boxes; tightest: ", tightest, ")"), unit_room, ">=", 0, "mm ok");
  echo("INFO", "the crank's grip stands", arm_plane + crank_arm_thickness + crank_grip_length, "mm in front of the front's outer face, drawn out (ADR-0045, AS-08)");
  echo("INFO", "SC-26 checked for the reference cabinet only: the smallest and largest cabinets stop in parameters.scad (see the header)");
}

// --- Legend: one row per kind of part, for the render script ---
// "LEGEND", colours ("#rrggbb", several joined by ";"), alpha, "part" or
// "see" (a see-through part, which the viewer can hide), label.
function hex2(v) = let (n = round(max(0, min(1, v)) * 255), d = "0123456789abcdef") str(d[floor(n / 16)], d[n % 16]);
function hexcol(c) = is_string(c) ? c : str("#", hex2(c[0]), hex2(c[1]), hex2(c[2]));
function alpha(c) = is_string(c) || len(c) < 4 ? 1 : c[3];
legend = [
  [colour_tray, "part", "trays 1 to 6, each by its contents' colour"],
  [[colour_tray_box], "part", "tray box, plywood (P-07 to P-10)"], [[colour_frame], "part", "tray top frame (P-11 to P-13)"],
  [[colour_runner], "part", "side frame (P-05)"], [[colour_bracket], "part", "frame brackets (P-02)"], [[colour_lug], "part", "lugs (P-01)"],
  [[colour_mat], "part", "mat (H-12)"], [[colour_screw], "part", "screws"],
  [[colour_chain], "part", "column loops and their sprockets (08B)"], [[colour_pin], "part", "support pins"],
  [[colour_column_line], "part", "couplers C1 to C3 and the link chain"], [[colour_block], "part", "stub blocks, spacer discs, C3's bridge (P-15 to P-18)"],
  [[colour_drive], "part", "worm, worm wheel and cross chain"], [[colour_drive_shaft], "part", "top shafts (worm shafts)"],
  [[colour_transfer], "part", "transfer loops (08B)"], [[colour_dog], "part", "forks of two dogs"],
  [[colour_rail], "part", "transfer supports: top lug rail, runner rail, lip"],
  [[colour_transfer_line], "part", "transfer line: its gears and shafts"],
  [[colour_clutch], "part", "selector: dog clutches, jaw hubs, locking gear"],
  [[colour_handle], "part", "handle: crank, index disc, shaft, chain, lock disc"],
  [[colour_flap], "part", "flap"], [[colour_plate_see], "see", "shaft plates (P-14)"],
  [[colour_carcass_see], "see", "carcass"], [[colour_worktop_see], "see", "worktop"], [[colour_front_see], "see", "fixed front"]];
function joined(v, k = 0) = k >= len(v) ? "" : str(k > 0 ? ";" : "", v[k], joined(v, k + 1));
if (run_checks) for (e = legend) echo("LEGEND", joined([for (c = e[0]) hexcol(c)]), alpha(e[0][0]), e[1], e[2]);

// --- Helpers ---
// A 2D shape of the side view, extruded across the width over [y0, y1].
module across(ys) translate([0, ys[1], 0]) rotate([90, 0, 0]) linear_extrude(ys[1] - ys[0]) children();
module in_strip(zr, side) across(wspan(zr, side)) children();
// A 2D shape in a plane across the width at depth x (u across, v up), extruded along the depth.
module in_cross_plane(x, w) multmatrix([[0, 0, 1, x - w / 2], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(w) children();
module ring_stadium(c1, c2, rad, w) {
  difference() {
    hull() { translate(c1) circle(rad + w / 2, $fn = fn); translate(c2) circle(rad + w / 2, $fn = fn); }
    hull() { translate(c1) circle(rad - w / 2, $fn = fn); translate(c2) circle(rad - w / 2, $fn = fn); }
  }
}
module ring_two(c1, r1, c2, r2, w) {   // a chain round two sprockets of different sizes
  difference() {
    hull() { translate(c1) circle(r1 + w / 2, $fn = fn); translate(c2) circle(r2 + w / 2, $fn = fn); }
    hull() { translate(c1) circle(r1 - w / 2, $fn = fn); translate(c2) circle(r2 - w / 2, $fn = fn); }
  }
}
module disc_across(c, rad, zr, side) { ys = wspan(zr, side); translate([c[0], ys[1], c[1]]) rotate([90, 0, 0]) cylinder(h = ys[1] - ys[0], r = rad, $fn = fn); }
module rod_along(x, y, z, rad) translate([x[0], y, z]) rotate([0, 90, 0]) cylinder(h = x[1] - x[0], r = rad, $fn = fn);
// A part of transfer.scad's lists: ["c", centre, radius] is a disc across
// the width; ["r", box] is a rod along the depth when its height and width
// spans match, upright when its depth and width spans match, else a box.
module line_part(pt, zr, side) {
  ys = wspan(zr, side);
  if (pt[0] == "c") disc_across(pt[1], pt[2], zr, side);
  else {
    b = pt[1];
    dx = b[0][1] - b[0][0]; dy = b[1][1] - b[1][0]; dz = zr[1] - zr[0];
    if (abs(dy - dz) < eps) rod_along(b[0], (ys[0] + ys[1]) / 2, (b[1][0] + b[1][1]) / 2, dy / 2);
    else if (abs(dx - dz) < eps) translate([(b[0][0] + b[0][1]) / 2, (ys[0] + ys[1]) / 2, b[1][0]]) cylinder(h = dy, r = dx / 2, $fn = fn);
    else translate([b[0][0], ys[0], b[1][0]]) cube([dx, ys[1] - ys[0], dy]);
  }
}

// --- Carcass, worktop, front and flap ---
carcass_x = [front_thickness, front_thickness + carcass_depth];
outer_y = [-board_thickness, inner_width + board_thickness];
flap_y = [wy(flap_edge_z, 0), wy(flap_edge_z, 1)];
module box(x, y, z) translate([x[0], y[0], z[0]]) cube([x[1] - x[0], y[1] - y[0], z[1] - z[0]]);
module carcass() {
  color(colour_carcass_see) {
    for (y = [[-board_thickness, 0], [inner_width, inner_width + board_thickness]]) box(carcass_x, y, [plinth_height, plinth_height + carcass_height]);
    box([carcass_x[0], box_x[1]], [0, inner_width], [plinth_height, bottom_y]);
    box([carcass_x[0], box_x[1]], [0, inner_width], [top_y, plinth_height + carcass_height]);
    box([box_x[1], carcass_x[1]], [0, inner_width], [plinth_height, plinth_height + carcass_height]);   // the back panel and its allowance
    box([carcass_x[0] + plinth_setback, carcass_x[1]], outer_y, [0, plinth_height]);
  }
  color(colour_worktop_see) box([-worktop_overhang, carcass_x[1]], outer_y, [worktop_bottom_y, worktop_bottom_y + worktop_thickness]);
  color(colour_front_see) {
    box([0, front_thickness], outer_y, [plinth_height, flap_bottom_y - flap_joint]);
    box([0, front_thickness], [outer_y[0], flap_y[0] - flap_joint], [flap_bottom_y - flap_joint, flap_top_y]);   // beside the flap, over the strips
    box([0, front_thickness], [flap_y[1] + flap_joint, outer_y[1]], [flap_bottom_y - flap_joint, flap_top_y]);
  }
  color(flap_see ? colour_flap_see : colour_flap) across(flap_y) translate([0, flap_bottom_y]) rotate(flap_angle) square([front_thickness, flap_height]);
}

// --- Trays ---
module tray_3d(k) {
  tray_box();
  top_frame();
  translate([0, tray_wall, 0]) mirror([0, 1, 0]) tray_side(wall = false, guard = false, pins = false);
  translate([0, tray_outer_width - tray_wall, 0]) tray_side(wall = false, guard = false, pins = false);
  color(colour_mat) translate([tray_wall + mat_inset, tray_wall + mat_inset, tray_wall]) cube([tray_depth - 2 * (tray_wall + mat_inset), tray_outer_width - 2 * (tray_wall + mat_inset), mat_thickness]);
  color(colour_tray[k]) translate([2 * tray_wall, 2 * tray_wall, tray_wall + mat_thickness]) cube([tray_depth - 4 * tray_wall, tray_outer_width - 4 * tray_wall, contents_share * item_height]);
}
module trays(c, t) {
  s = state_at(c);
  for (i = occupied_slots) { q = slot_position(i, t); translate([q[0], wall_y[0], q[1]]) tray_3d(s[i]); }
}

// --- One side strip ---
module column_line(side, t) {
  color(colour_chain) for (l = loop_lines) in_strip(z_chain, side) ring_stadium([l[0], l[1]], [l[0], l[2]], r, 2 * chain_half_width);
  color(colour_chain) for (l = loop_lines) for (y = [l[1], l[2]]) disc_across([l[0], y], r + sprocket_tip, zs(z_roller, sprocket_tooth_width / 2), side);
  color(colour_pin) for (lg = lugs) for (q = concat(front_pins(t, lg, cycle), back_pins(t, lg, cycle))) disc_across(q, pin_radius, [a2_start("pins"), a2_start("chain")], side);
  color(colour_column_line) for (k = [0 : nc - 1]) disc_across(couplers[k], coupler_r[k] + sprocket_tip, z_coupler, side);
  color(colour_column_line) in_strip(z_link, side) ring_two(couplers[driven_coupler], link_r_low, wheel, link_r, 2 * link_chain_half_height);
  color(colour_drive) disc_across(wheel, wheel_tip_diameter / 2, z_wheel, side);
  color(colour_block) in_strip([z_plate[0] - shaft_plate, z_plate[0]], side) shaft_plate_parts_2d();
  color(colour_block) in_strip(shaft_plate_bridge_z(), side) bridge_2d();
}
module transfer_loops(side, t) {
  for (lp = transfer_loops_cs) {
    c = lp[0]; sg = lp[1];
    color(colour_transfer) in_strip(z_transfer, side) ring_stadium(c - [transfer_straight / 2, 0], c + [transfer_straight / 2, 0], transfer_radius, 2 * chain_half_width);
    color(colour_transfer) for (e = [-1, 1]) disc_across(c + [e * transfer_straight / 2, 0], transfer_radius + sprocket_tip, zs(z_transfer_roller, sprocket_tooth_width / 2), side);
    color(colour_dog) for (k = [0 : transfer_forks_per_loop - 1]) for (j = [0, 1]) {
      d = transfer_dog(c, sg, k, j, t);
      in_strip([a2_start("transfer"), a2_end("transfer")], side) translate(d[0]) rotate(atan2(d[1][1], d[1][0]) - 90) translate([-dog_length / 2, 0]) square([dog_length, dog_height]);
    }
  }
}
module supports(side) {
  color(colour_rail) for (rl = rails) in_strip([a2_start("rail"), a2_end("rail")], side) translate(rl[1][0]) square(rl[1][1]);
  color(colour_rail) for (rp = rail_posts) in_strip([a2_start("rail"), a2_end("rail")], side) translate(rp[0]) square(rp[1]);
  color(colour_rail) for (rl = [runner_rail, hold_down]) in_strip([a2_start("runner"), a2_end("runner")], side) translate(rl[0]) square(rl[1]);
}
module drive(side) {
  y_top = (wspan(z_worm, side)[0] + wspan(z_worm, side)[1]) / 2;
  color(colour_drive_shaft) rod_along([side == 0 ? handle_chain_x : worm_x[0], cross_chain_x], y_top, worm_y, drive_shaft_radius);
  color(colour_drive) rod_along(worm_x, y_top, worm_y, worm_tip_diameter / 2);
  for (pt = line_parts(side)) color(pt[3] == "clutch" ? colour_clutch : colour_transfer_line) line_part(pt[1], pt[2], side);
  color(colour_transfer_line) {
    disc_across([top_drive_x(side), y_front], drive_shaft_radius, [z_inner[0], a2_start("fixed")], side);
    disc_across([bottom_drive_x(side), bottom_transfer_c[1]], drive_shaft_radius, [z_inner[0], a2_start("fixed")], side);
    for (top = [true, false]) for (g = inner_gears(side, top)) disc_across(g, gear_tip(inner_gear_teeth), z_inner, side);
  }
}
module cross_chain() {
  ends = [for (side = [0, 1]) [wy(z_worm_axis, side), worm_y]];
  color(colour_drive) in_cross_plane(cross_chain_x, link_chain_width) ring_stadium(ends[0], ends[1], link_r, 2 * link_chain_half_height);
}
module handle_side_a() {
  yh = wy(handle_z, 0);
  color(colour_handle) {
    rod_along([-arm_plane, handle_chain_x + link_chain_width / 2], yh, handle_y, drive_shaft_radius);
    rod_along([-crank_plane - crank_index_thickness, -crank_plane], yh, handle_y, crank_index_disc / 2);
    rod_along(lock_x, yh, handle_y, lock_disc_diameter / 2);
    in_cross_plane(handle_chain_x, link_chain_width) ring_stadium([yh, handle_y], [wy(z_worm_axis, 0), worm_y], link_r, 2 * link_chain_half_height);
    translate([0, yh, handle_y]) rotate([crank_angle, 0, 0]) {
      rod_along([-arm_plane - crank_arm_thickness, -arm_plane], 0, 0, crank_hub_radius);
      translate([-arm_plane - crank_arm_thickness, -crank_arm_width / 2, -crank_radius]) cube([crank_arm_thickness, crank_arm_width, crank_radius]);
      rod_along([-arm_plane - crank_arm_thickness - crank_grip_length, -arm_plane - crank_arm_thickness], 0, -crank_radius, crank_grip_diameter / 2);
    }
  }
}

module shaft_plates() for (side = [0, 1]) if (show_strip[side]) color(colour_plate_see) in_strip(z_plate, side) plate_2d();

// --- Drawing (the see-through parts last, so that the preview draws what lies behind them) ---
trays(cycle, phase);
for (side = [0, 1]) if (show_strip[side]) {
  column_line(side, phase);
  transfer_loops(side, phase);
  supports(side);
  drive(side);
}
if (show_strip[0] && show_strip[1]) cross_chain();
handle_side_a();
if (show_plates) shaft_plates();
if (show_carcass) carcass();

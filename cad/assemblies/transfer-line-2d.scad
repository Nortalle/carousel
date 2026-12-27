// Transfer line, selector and handle of one side strip, side view, with a
// front view of the handle at the top place's flap (study
// docs/02-design/transfer-line.md; ADR-0043 to ADR-0046).
//
// ADR-0043: each side's top shaft (the worm shaft along the depth, linked to
// the other side's by the cross chain) carries its worm, a front spur and a
// back spur, all idling. The front spur turns the front shaft, on the top
// loop's centre line; a bevel pair turns the top drive shaft across the
// width inside the loop, and a train of gears inside the loop turns the
// loop's back end sprocket. The back spur turns a back stub behind that
// sprocket's axle; a miter pair, a drop shaft down the back region and a
// second miter pair turn the bottom shaft, under the back loops; a crossed
// helical pair turns the bottom drive shaft, and a train inside the bottom
// loop turns its back end sprocket; a guide under each loop's upper strand
// keeps it off the inner train. Side B, the mirror, has one idler more in
// its top train (worked out here, drawn for side A only). The bottom shaft
// passes under lug 0's back loop, which is checked with its chain worn to
// the replacement limit (1 %).
// ADR-0044: the selector: on each top shaft, clutch 1 couples the worm or
// the front spur, clutch 2 the back spur or nothing; the shift rod's pins
// and blade hold the members that are not coupled; the end of a column step
// is read on C1 (not modelled here).
// ADR-0045: the handle, on side A only, low on the front of the strip,
// drives the top shaft through the handle chain in the front region; its
// crank has a retractable grip and an indexing hub, so that it parks
// pointing down whatever angle the shaft rests at.
// ADR-0046: the flap opens only with the lever in "columns"; the spring pawl
// of ADR-0023's latch, moved by the flap, enters a 24-notch disc on the
// handle shaft.
//
// 2D model: the parts are drawn where they stand in the side view, and
// their width (z, from the tray wall) is checked against the A2 layers of
// parameters.scad. Checks run on every render and print CHECK / INFO
// lines; a failed check stops with ERROR.
//
// Not modelled here (the transfer, selector and handle slices): the
// brackets, the shift rod and its forks, the push-pull cable to side B, the
// pawl, the flap's catch, the sag guides, the inner idlers' stubs and
// bearings, the top shaft's bearings (the drive slice).
//
// Traces to: SC-02, SC-03, SC-04, SC-05, SC-06, SC-45, SC-47, SC-51; F2, F3,
// F4, F6 of docs/02-design/mechanism.md; ADR-0021, ADR-0023, ADR-0024,
// ADR-0027, ADR-0030, ADR-0033, ADR-0039, ADR-0040, ADR-0041, ADR-0042,
// ADR-0043, ADR-0044, ADR-0045, ADR-0046; D-10; K-03, K-05, K-16; AS-07,
// AS-08; R-37, R-41, R-42, R-43, R-44; S-101, S-102, S-103, S-104.
//
// Estimates used (see cad/lib/parameters.scad): the transfer line section
// (bores and webs, the load share, clutch and bearing lengths, the miters'
// mounting distance, the strand's play, the handle's margin, the crank's
// sizes, the flap's width), the chain's wear limit, part and width
// clearances, hub gap.
//
// Render (devcontainer image; mkdir -p build first):
//   openscad --hardwarnings -o build/transfer-line-2d.png --projection=o \
//     --camera=660,500,0,0,0,0,3600 --imgsize=1600,1000 \
//     --colorscheme=Tomorrow cad/assemblies/transfer-line-2d.scad
// Zoomed on the top band:    --camera=400,770,0,0,0,0,900 -D show_legend=false
// Zoomed on the bottom band: --camera=400,190,0,0,0,0,900 -D show_legend=false
// Checks only: openscad --hardwarnings -o build/transfer-line-2d.echo cad/assemblies/transfer-line-2d.scad
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the output.
// Breaking runs (each must stop with ERROR):
//   -D 'handle_margin=10'               (K-16: the grip dips under 380 mm at the lowest plinth)
//   -D 'crank_index_positions=12'       (a crank parked half an index step off down reaches the flap's width)
//   -D 'handle_z=90'                    (the lock disc reaches the shaft plate)
//   -D 'lock_notches=16'                (the columns move more than a quarter of the fork play within one notch of the lock)
//   -D 'worm_lock_holes=16'             (the columns move more than a quarter of the fork play while the blade finds its space)
//   -D 'inner_meshes=[[2, 3], [2, 3]]'  (side B's top loop turns against side A's)
//   -D 'inner_meshes=[[2, 4], [3, 4]]'  (the bottom loops turn against the top loops)
//   -D 'inner_gear_teeth=22'            (the inner gears reach the transfer chain's plates)
//   -D 'top_spur_teeth=28'              (the line's parts within 5 mm of the carcass: the back miters near the back)
//   -D 'clutch_length=4'                (the front spur's pocket enters the plate's zone round the wheel's axle)
//   -D 'bevel_teeth=[16, 30]'           (the top loops no longer take 2 handle turns a sprocket turn)
//   -D 'bevel_mounting=[24, 22]'        (the large bevel's hub meets the inner train's drive gear)
//   -D 'crossed_teeth=[15, 30]'         (the bottom crossed gear comes within 5 mm of the carcass bottom)
//   -D 'miter_mounting=20'              (the drop shaft's miters come within 5 mm of the back)
//   -D 'gear_face=10'                   (with wider gears, the drop shaft's miters come within 5 mm of the back)
//   -D 'spur_bore=20'                   (a spur gear's web under 3 mm)
//   -D 'side_load_share=1'              (the bevels' teeth over the allowed stress, one side pushing a whole tray)
//   -D 'crank_plane=20'                 (the crank nearer the front than the K-05 gap)
//   -D 'lock_disc_thickness=8'          (the lock disc meets the handle chain)
//   -D 'inner_meshes=[[2, 1], [3, 1]]'  (the large crossed gear runs into lug 0's back loop)
//   -D 'tension_travel=8'               (the bottom shaft within 5 mm of lug 0's back loop, its idler at the end of its slots)
//   -D 'crank_index_radius=22'          (the crank's index holes too close together for the plunger's pin)
//   -D 'cross_chain_x=545'              (the drop shaft's miters come within 5 mm of the cross chain's sprocket)
//   -D 'crossed_boss_length=12'         (the large crossed gear's boss comes within 1 mm of the shaft plate)
//   -D 'sag_guide_depth=6'              (the upper strand's guide meets the inner gears' tips)
//   -D 'transfer_efficiency=0.7'        (the efficiency used by drive-train-2d.scad no longer matches the worst path)
// The end axles' check (c22) is met by construction for the back stub, which
// starts one clearance behind the top back axle; it guards later changes.

include <../lib/transfer.scad>     // includes drive.scad, kinematics.scad and parameters.scad
include <../lib/colours.scad>

show_legend = true;

// --- Presentation constants ---
line_width = 1.5;
label_size = 14;
layer_step = 0.2;
legend_row = 34;
legend_swatch = 24;
front_view_x = carcass_depth + 160;   // where the front view starts, right of the side view
front_view_u0 = -260;                 // the front view's left edge, z from the tray wall
front_view_y = [k16_low + (plinth_height - plinth_range[0]) - 40, worktop_bottom_y + 20];   // the front view's height span
fn = 64;

module layer(z, c) { color(c) translate([0, 0, z * layer_step]) linear_extrude(layer_step) children(); }
module ring_stadium(c1, c2, rad, w) {
  difference() {
    hull() { translate(c1) circle(rad + w / 2, $fn = fn); translate(c2) circle(rad + w / 2, $fn = fn); }
    hull() { translate(c1) circle(rad - w / 2, $fn = fn); translate(c2) circle(rad - w / 2, $fn = fn); }
  }
}
module ring(c, rad, w = line_width) { translate(c) difference() { circle(rad + w / 2, $fn = fn); circle(rad - w / 2, $fn = fn); } }
module rect(rc) { translate([rc[0][0], rc[1][0]]) square([rc[0][1] - rc[0][0], rc[1][1] - rc[1][0]]); }
module outline(rc, w = line_width) { difference() { rect([rc[0] + [-w, w], rc[1] + [-w, w]]); rect(rc); } }

// --- Check helpers ---
// Parts in the side view: ["c", centre, radius] or ["r", [[x0, x1], [y0, y1]]].
function hspan(c, rr) = [[c[0] - rr, c[0] + rr], [c[1] - rr, c[1] + rr]];
function box_of(p) = p[0] == "c" ? hspan(p[1], p[2]) : p[1];
function box_point(b, q) = norm([max(b[0][0] - q[0], 0, q[0] - b[0][1]), max(b[1][0] - q[1], 0, q[1] - b[1][1])]);
function box_box(a, b) = norm([max(a[0][0] - b[0][1], b[0][0] - a[0][1], 0), max(a[1][0] - b[1][1], b[1][0] - a[1][1], 0)]);
// distance between two parts (circles exact, rectangles by their boxes)
function part_gap(a, b) = a[0] == "c" && b[0] == "c" ? norm(a[1] - b[1]) - a[2] - b[2]
                        : a[0] == "c" ? box_point(b[1], a[1]) - a[2]
                        : b[0] == "c" ? box_point(a[1], b[1]) - b[2]
                        : box_box(a[1], b[1]);
column_loops = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) [cx, loop_bottom_y(lg), loop_top_y(lg)]];
// the same loops with each bottom idler at the end of its block's slots,
// the stop that the chains' wear limit sets (ADR-0042, ADR-0043; shaft-plate.scad
// checks that the travel takes up the wear to that limit)
column_loops_worn = [for (l = column_loops) [l[0], l[1] - tension_travel, l[2]]];
// a part against a column loop, its chain and its pins (a vertical stadium round its centre line)
function loop_seg_gap(p, l) = let (b = box_of(p), pc = p[0] == "c" ? p[1] : undef,
  d = p[0] == "c" ? norm([pc[0] - l[0], max(l[1] - pc[1], 0, pc[1] - l[2])]) - p[2]
                  : norm([max(b[0][0] - l[0], 0, l[0] - b[0][1]), max(l[1] - b[1][1], 0, b[1][0] - l[2])])) d - r - loop_reach;
function loops_gap(p) = min([for (l = column_loops_worn) loop_seg_gap(p, l)]);
function overlaps(a, b) = a[0] < b[1] && b[0] < a[1];
function is_in(name, names) = len([for (n = names) if (n == name) 1]) > 0;
function check(ok, what, value, rel, limit, unit = "mm") = assert(ok, str(what, ": ", value, " against ", limit)) echo("CHECK", what, value, rel, limit, str(unit, " ok"));
mirror_z = [1, -1];   // side B is side A mirrored across the width

// --- The parts of the line, side A (and side B where its places differ) ---
// [name, side-view part, z span]
function zs(c, half) = [c - half, c + half];
worm_disc_r = max(clutch_diameter / 2, gear_tip(worm_lock_holes));   // the worm's locking disc, a 24-tooth gear
function line_parts(side) = [
  ["the worm's jaw hub and locking disc", ["r", [worm_hub, zs(worm_y, worm_disc_r)]], zs(z_worm_axis, worm_disc_r)],
  ["clutch 1", ["r", [sleeve1, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2)],
  ["the front spur's jaw hub", ["r", [front_hub, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2)],
  ["the top shaft's front spur", ["r", [zs(front_spur_x, gear_face / 2), zs(worm_y, gear_tip(top_spur_teeth))]], zs(z_worm_axis, gear_tip(top_spur_teeth))],
  ["the front shaft's spur", ["r", [zs(front_spur_x, gear_face / 2), zs(y_front, gear_tip(top_spur_teeth))]], zs(z_front, gear_tip(top_spur_teeth))],
  ["the front shaft", ["r", [[front_spur_x + gear_face / 2, pinion_x(side)[0]], zs(y_front, drive_shaft_radius)]], zs(z_front, drive_shaft_radius)],
  ["the top bevel pinion", ["r", [pinion_x(side), zs(y_front, bevel_tip[0])]], zs(z_front, bevel_tip[0])],
  ["the large top bevel", ["c", [top_drive_x(side), y_front], bevel_tip[1]], z_large_bevel],
  ["clutch 2", ["r", [sleeve2, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2)],
  ["the back spur's jaw hub", ["r", [back_hub, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2)],
  ["the top shaft's back spur", ["r", [zs(back_spur_x, gear_face / 2), zs(worm_y, gear_tip(top_spur_teeth))]], zs(z_worm_axis, gear_tip(top_spur_teeth))],
  ["the back stub's spur", ["r", [zs(back_spur_x, gear_face / 2), zs(y_stub, gear_tip(top_spur_teeth))]], zs(z_stub, gear_tip(top_spur_teeth))],
  ["the back stub", ["r", [[stub_x0, miter_x[0]], zs(y_stub, drive_shaft_radius)]], zs(z_stub, drive_shaft_radius)],
  ["the back stub's miter", ["r", [miter_x, zs(y_stub, miter_tip)]], zs(z_stub, miter_tip)],
  ["the drop shaft's top miter", ["r", [zs(drop_x, miter_tip), miter_y[1]]], zs(z_stub, miter_tip)],
  ["the drop shaft", ["r", [zs(drop_x, drive_shaft_radius), drop_y]], zs(z_stub, drive_shaft_radius)],
  ["the drop shaft's bottom miter", ["r", [zs(drop_x, miter_tip), miter_y[0]]], zs(z_bottom, miter_tip)],
  ["the bottom shaft's miter", ["r", [miter_x, zs(y_bottom, miter_tip)]], zs(z_bottom, miter_tip)],
  ["the bottom shaft", ["r", [bottom_shaft_x(side), zs(y_bottom, drive_shaft_radius)]], zs(z_bottom, drive_shaft_radius)],
  ["the small crossed gear (H1-10)", ["r", [zs(bottom_drive_x(side), crossed_face / 2), zs(y_bottom, crossed_tip[0])]], zs(z_bottom, crossed_tip[0])],
  ["the small crossed gear's boss", ["r", [crossed_small_boss(side), zs(y_bottom, crossed_boss[0] / 2)]], zs(z_bottom, crossed_boss[0] / 2)],
  ["the large crossed gear (H1-20)", ["c", [bottom_drive_x(side), bottom_transfer_c[1]], crossed_tip[1]], z_crossed_large]];
// the bottom drive shaft's carcass-side part, from its inner gear to the plate
function drive_shafts(side) = [["the top drive shaft, past the inner train", ["c", [top_drive_x(side), y_front], drive_shaft_radius], [z_large_hub, a2_start("fixed")]],
                               ["the bottom drive shaft, past the inner train", ["c", [bottom_drive_x(side), bottom_transfer_c[1]], drive_shaft_radius], [z_inner[1] + hub_gap, a2_start("fixed")]]];
pins_z = [a2_start("pins"), a2_end("pins")];
columns_z = [a2_start("pins"), a2_end("chain")];
handle_parts = [
  ["the handle chain", ["r", [zs(handle_chain_x, link_chain_width / 2), [handle_y - link_out, worm_y + link_out]]], [min(handle_z, z_worm_axis) - link_out, max(handle_z, z_worm_axis) + link_out]],
  ["the lock disc", ["r", [lock_x, zs(handle_y, lock_disc_diameter / 2)]], zs(handle_z, lock_disc_diameter / 2)]];
lug_rects = concat([for (lg = lugs) for (x0 = tray_x0) ["r", [[x0 + lg[0] - lug_length / 2, x0 + lg[0] + lug_length / 2], [support_y(0, lg), support_y(places_per_column - 1, lg) + lug_thickness]]]],
                   [for (e = [[lugs[0], 0], [lugs[1], places_per_column - 1]]) ["r", [[tray_x0[0] + e[0][0] - lug_length / 2, tray_x0[1] + e[0][0] + lug_length / 2], [support_y(e[1], e[0]), support_y(e[1], e[0]) + lug_thickness]]]]);
pocketed = ["the front shaft's spur"];   // the shaft plate is pocketed under it
cross_part = ["r", [zs(cross_chain_x, link_chain_width / 2), zs(worm_y, link_out)]];

// --- Checks: the handle (ADR-0045) ---
grip = crank_grip_diameter / 2;
k16_lowest = handle_y - (plinth_height - plinth_range[0]) - crank_radius - grip;
k16_highest = handle_y + (plinth_range[1] - plinth_height) + crank_radius + grip;
c1 = check(k16_lowest >= k16_low, "K-16: the crank grip's lowest surface at the lowest plinth (100 mm), from the floor", k16_lowest, ">=", k16_low);
c2 = check(k16_highest <= k16_high, "K-16: the crank grip's highest surface at the highest plinth (150 mm), from the floor", k16_highest, "<=", k16_high);
hc_gaps = [handle_chain_x - link_chain_width / 2 - usable_front_x, f0_front_plates - (handle_chain_x + link_chain_width / 2)];
c3 = check(min(hc_gaps) >= part_clearance, "the handle chain in the front region, clear of the front and of the front loop of lug 0", hc_gaps, ">=", part_clearance);
hc_dogs = (handle_y - max(link_out, lock_disc_diameter / 2)) - (bottom_ends[0][1] + dog_reach);
c4 = check(hc_dogs >= part_clearance, "the handle's sprocket and lock disc above the bottom transfer's dogs, which sweep the front region", hc_dogs, ">=", part_clearance);
c5 = check(crank_plane >= gap, "the crank's index disc, its nearest turning part, in front of the front, at least the K-05 gap (no nip with the front)", crank_plane, ">=", gap);
arm_plane = crank_plane + crank_index_thickness + hub_gap;   // the arm, in front of its index disc
// The crank parks pointing down to within half an index step, beside the flap's width.
park_angle = 180 / crank_index_positions;
park_gap = handle_z - (crank_radius + crank_arm_width / 2) * sin(park_angle) - crank_arm_width / 2 * cos(park_angle) - flap_edge_z;
c6 = check(park_gap >= part_clearance, "the crank parked down to within half an index step, beside the flap's width (front view)", park_gap, ">=", part_clearance);
lock_room = [lock_x[0] - front_inner_x, (handle_chain_x - link_chain_width / 2) - lock_x[1]];
c7 = check(min(lock_room) >= hub_gap, "the lock disc on the handle shaft, between the front and the handle chain (along the depth)", lock_room, ">=", hub_gap);
handle_width = [handle_z - lock_disc_diameter / 2 - a2_end("guard"), min(handle_z, z_worm_axis) - link_out - a2_end("guard"),
                a2_start("fixed") - (handle_z + lock_disc_diameter / 2), a2_start("fixed") - (max(handle_z, z_worm_axis) + link_out)];
c8 = check(min(handle_width) >= hub_gap, "width: the lock disc and the handle chain between the guard and the shaft plate (front region)", handle_width, ">=", hub_gap);

// --- Checks: the locks (ADR-0044, ADR-0046) ---
// The flap opens only with the lever in "columns" (ADR-0046): the spurs'
// pins then hold the transfer line, and the handle lock holds the column
// line. Its spring pawl may rest anywhere within one notch, so the columns
// may move by one notch while the cabinet is open. A column step is 16.05
// handle turns (ADR-0041), a transfer stroke 4.
handle_turns_step = wheel_turns_per_step * worm_ratio;
handle_turns_stroke = transfer_ratio * transfer_links_per_stroke / transfer_sprocket_teeth;
lock_play = pitch / lock_notches / handle_turns_step;
c9 = check(lock_play <= fork_play / 4, "the columns' travel within one notch of the handle lock (a spring pawl, the flap open only in \"columns\"), at most a quarter of the fork play", lock_play, "<=", fork_play / 4);
// Leaving "columns", the shift rod's blade enters a tooth space of the
// worm's locking gear before clutch 1 leaves the worm: the handle turns on
// by at most one space, at the end of a column step (read on C1, ADR-0044). The spurs turn whole turns a stroke: one hole
// each, which the pin finds only at a stroke's end.
worm_lock_travel = pitch / worm_lock_holes / handle_turns_step;
c10 = check(worm_lock_travel <= fork_play / 4, "the columns' travel while the blade finds the worm's next locking space, at most a quarter of the fork play", worm_lock_travel, "<=", fork_play / 4);
spur_turns_stroke = handle_turns_stroke * top_spur_teeth / top_spur_teeth;
c11 = check(abs(spur_turns_stroke - round(spur_turns_stroke)) < 1e-6, "the front and back spurs turn whole turns a transfer stroke, so each one's locking hole meets its pin only at a stroke's end", spur_turns_stroke, "whole", 1, "turns");

// --- Checks: the line's parts in the strip (both sides) ---
all_parts = [for (side = [0, 1]) each line_parts(side)];
in_carcass = min([for (p = all_parts) let (b = box_of(p[1])) min(b[0][0] - usable_front_x, usable_back_x - b[0][1], b[1][0] - bottom_y, top_y - b[1][1])]);
c12 = check(in_carcass >= part_clearance, "the line's parts inside the carcass: front, back, bottom and top", in_carcass, ">=", part_clearance);
over_transfer = min([for (p = all_parts) p[2][0]]) - a2_end("transfer");
c13 = check(over_transfer >= width_clearance, "width: the line's parts outside the loops off the transfer layer (the dogs and the strands)", over_transfer, ">=", width_clearance);
under_plate = min([for (p = all_parts) if (!is_in(p[0], pocketed)) a2_start("fixed") - p[2][1]]);
c14 = check(under_plate >= hub_gap, "width: the line's parts off the shaft plate, but for the pocketed front spur", under_plate, ">=", hub_gap);
pocket = z_front + gear_tip(top_spur_teeth) + hub_gap - a2_start("fixed");
c15 = check(pocket <= shaft_plate / 2, "the shaft plate's pocket under the front shaft's spur, at most half the plate", pocket, "<=", shaft_plate / 2);
pocket_box = [zs(front_spur_x, gear_face / 2 + part_clearance), zs(y_front, gear_tip(top_spur_teeth) + part_clearance)];
wheel_zone = (worm_ratio + 2) * worm_module / 2 + reserved_wheel_margin;   // as shaft-plate.scad reserves it
pocket_zone = box_point(pocket_box, wheel) - wheel_zone;
c16 = check(pocket_zone >= 0, "the front spur's pocket outside the plate's zone round the wheel's axle", pocket_zone, ">=", 0);
loop_parts = [for (p = concat(all_parts, [for (side = [0, 1]) each drive_shafts(side)])) if (overlaps(p[2], columns_z)) p];
loop_clear = min([for (p = loop_parts) loops_gap(p[1])]);
c17 = check(loop_clear >= part_clearance, "the line's parts in the pins' and column layers clear of the column loops, their chains and pins", loop_clear, ">=", part_clearance);
all_shafts = [for (side = [0, 1]) each drive_shafts(side)];
lug_parts = [for (p = concat(all_parts, all_shafts, handle_parts)) if (overlaps(p[2], pins_z)) p];
lug_clear = min([for (p = lug_parts) for (l = lug_rects) part_gap(p[1], l)]);
c18 = check(lug_clear >= part_clearance, "the line's and the handle's parts in the pins' layer clear of the lugs' paths", lug_clear, ">=", part_clearance);
post_clear = min([for (p = concat(all_parts, all_shafts, handle_parts)) for (rp = rail_posts) part_gap(p[1], ["r", [[rp[0][0], rp[0][0] + rp[1][0]], [rp[0][1], rp[0][1] + rp[1][1]]]])]);
c19 = check(post_clear >= part_clearance, "the line's and the handle's parts and the drive shafts clear of the top lug rail's standoffs", post_clear, ">=", part_clearance);
wheel_clear = min([for (p = all_parts) if (overlaps(p[2], z_wheel)) part_gap(p[1], ["c", wheel, wheel_tip_diameter / 2])]);
c20 = check(wheel_clear >= part_clearance, "the line's parts across the wheel's width clear of the worm wheel", wheel_clear, ">=", part_clearance);
on_top_shaft = ["the worm's jaw hub and locking disc", "clutch 1", "the front spur's jaw hub", "the top shaft's front spur", "clutch 2", "the back spur's jaw hub", "the top shaft's back spur"];
cross_clear = min([for (p = all_parts) if (overlaps(p[2], z_cross) && !is_in(p[0], on_top_shaft)) part_gap(p[1], cross_part)]);
c21 = check(cross_clear >= part_clearance, "the back stub, the drop shaft and their miters clear of the cross chain's sprocket", cross_clear, ">=", part_clearance);
end_axle_clear = stub_x0 - top_ends[1][0] - drive_shaft_radius;
// The transfer loops' end axles: the top ones run from the transfer layer to
// bearings on the plate, the bottom ones stay in the transfer layer.
end_axles = concat([for (e = top_ends) [e, [a2_start("transfer"), a2_start("fixed")]]], [for (e = bottom_ends) [e, [a2_start("transfer"), a2_end("transfer")]]]);
axle_clear = min([for (p = concat(all_parts, all_shafts)) for (a = end_axles) if (overlaps(p[2], a[1])) part_gap(p[1], ["c", a[0], drive_shaft_radius])]);
c22 = check(axle_clear >= part_clearance - 1e-9, "the line's parts and drive shafts clear of the transfer loops' end axles, across the layers each axle crosses", axle_clear, ">=", part_clearance);

// --- Checks: the shafts along the line ---
front_room = (pinion_x(1)[0] - hub_gap) - (front_spur_x + gear_face / 2 + hub_gap);
c23 = check(front_room >= 2 * bearing_length, "the front shaft: room for two bearings between its spur and its pinion (side B, the shorter)", front_room, ">=", 2 * bearing_length);
toe_room = min([for (side = [0, 1]) (top_drive_x(side) - drive_shaft_radius) - pinion_x(side)[1]]);
c24 = check(toe_room >= hub_gap, "the top bevel pinion's toe off the top drive shaft, which runs on to the plate", toe_room, ">=", hub_gap);
bottom_room = (miter_x[0] - hub_gap) - (crossed_small_boss(0)[1] + hub_gap);
c25 = check(bottom_room >= 2 * bearing_length, "the bottom shaft: room for two bearings between its crossed gear's boss and its miter", bottom_room, ">=", 2 * bearing_length);

// --- Checks: inside the transfer loops ---
inner_tip = loop_free - gear_tip(inner_gear_teeth);
c26 = check(inner_tip >= width_clearance, "the inner gears within the transfer chain's plates, the strands' play allowed", inner_tip, ">=", width_clearance);
// They may reach into the gap between the transfer and pins' layers: inside
// the loop no dog, pin or lug passes.
inner_layer = a2_start("pins") - z_inner[1];
c27 = check(inner_layer >= hub_gap, "width: the inner gears, on the carcass side of the end sprocket's teeth, short of the pins' layer", inner_layer, ">=", hub_gap);
// The upper strands would sag onto the inner gears: a guide under their
// rollers, between the inner plates, over each inner train.
sag_guide = [transfer_radius - roller_radius - sag_guide_depth - gear_tip(inner_gear_teeth), chain_inner_width - sprocket_tooth_width];
c28 = check(sag_guide[0] >= hub_gap && sag_guide[1] >= 0, "the upper strand's guide under its rollers clear of the inner gears' tips (side view), and no wider than the sprocket's teeth (width)", sag_guide, ">=", [hub_gap, 0]);
bevel_hub = [loop_free - bevel_hub_diameter[1] / 2, z_large_hub - z_inner[1]];
c29 = check(bevel_hub[0] >= hub_gap && bevel_hub[1] >= hub_gap, "the large top bevel's hub inside the top loop (side view) and off the inner train's drive gear (width)", bevel_hub, ">=", hub_gap);

// --- Checks: gears (catalogue parts, ADR-0043) ---
// The gears bored or reamed in the fablab; the bevels, miters and crossed
// gears keep their catalogue bores, the shafts stepped down to them.
webs = [["27-tooth spur", gear_root(top_spur_teeth), spur_bore], ["20-tooth inner gear", gear_root(inner_gear_teeth), inner_bore]];
web_min = min([for (w = webs) w[1] - w[2] / 2]);
c30 = check(web_min >= gear_web_min, "the web between root and bore of the gears bored in the fablab (27-tooth spurs, 20-tooth inner gears)", [for (w = webs) w[1] - w[2] / 2], ">=", gear_web_min);
// Tooth load (Lewis): a loop's sprocket torque, one side carrying its
// share of a tray's transfer force, through the line at ratio 1 to the
// drive shafts and 1/2 to the faster shafts.
top_loop_torque = side_load_share * top_slide_force * transfer_radius;
bottom_loop_torque = side_load_share * bottom_slide_force * transfer_radius;
teeth_stress = [["inner gears, top", top_loop_torque / gear_r(inner_gear_teeth), gear_face],
                ["inner gears, bottom", bottom_loop_torque / gear_r(inner_gear_teeth), gear_face],
                ["top bevel pair", top_loop_torque / bevel_r[1] * bevel_cone / (bevel_cone - bevel_face), bevel_face],   // the teeth taper: Lewis's bevel factor L / (L - b)
                ["front spur pair", top_loop_torque / transfer_ratio / gear_r(top_spur_teeth), gear_face],
                ["back spur pair", bottom_loop_torque / transfer_ratio / gear_r(top_spur_teeth), gear_face],
                ["miter pairs", bottom_loop_torque / transfer_ratio / miter_r, miter_face]];
stresses = [for (t = teeth_stress) t[1] / (t[2] * gear_module * lewis_factor)];
c31 = check(max(stresses) <= gear_bending_stress, "tooth-root stress of the spur, inner, bevel and miter gears (Lewis), MPa", stresses, "<=", gear_bending_stress, "MPa");

// --- Checks: ratio and sense (ADR-0033) ---
// A bevel or miter pair on crossing axes: each gear's pitch circle stands
// d from the apex along its own axis (signed); the driven speed is
// -w1 d2 / d1, each speed along its axis' unit vector.
function bevel_out(w1, d1, d2) = -w1 * d2 / d1;
// The crossed pair, the small gear under the large one: at the contact a
// right-hand pair's teeth run along x + z, so the large gear turns at
// -hand times the small gear's speed times its tooth ratio (about z).
function crossed_out(w1) = -crossed_hand * w1 * crossed_teeth[0] / crossed_teeth[1];
function spur_out(w1) = -w1 * top_spur_teeth / top_spur_teeth;   // the spur pairs, 1:1, reverse
function inner_out(w1, n) = w1 * pow(-1, n);                    // inner gears all alike
// The top shaft turns +1 about +x, both sides (the cross chain).
function top_loop(side) = inner_out(bevel_out(spur_out(1), -bevel_r[1], mirror_z[side] * bevel_side * bevel_r[0]), inner_meshes[side][0]);
function bottom_loop(side) = let (stub = spur_out(1), drop = bevel_out(stub, -miter_r, -miter_r), bshaft = bevel_out(drop, miter_r, -miter_r))
  inner_out(crossed_out(bshaft), inner_meshes[side][1]);
loops_sense = [top_loop(0), bottom_loop(0), top_loop(1), bottom_loop(1)];   // about +z, sprocket turns per top shaft turn
c32 = check(min([for (w = loops_sense) w * loops_sense[0]]) > 0, "the four transfer loops turn the same way (sprocket speeds about the width, per top shaft turn: A top, A bottom, B top, B bottom)", loops_sense, "same sign", 0, "");
loop_ratios = [for (w = loops_sense) 1 / abs(w)];
c33 = check(max([for (q = loop_ratios) abs(q - transfer_ratio)]) < 1e-9, "the transfer loops: handle turns per sprocket turn (ADR-0033)", loop_ratios, "=", transfer_ratio, "");

// --- Checks: efficiency (the handle force, drive-train-2d.scad) ---
path_eff = [for (side = [0, 1]) each [
  handle_shaft_efficiency * pow(link_chain_efficiency, side == 0 ? 2 : 3) * pow(spur_mesh_efficiency, 1 + inner_meshes[side][0]) * bevel_mesh_efficiency * pow(shaft_bearing_efficiency, 3 + inner_meshes[side][0] - 1),
  handle_shaft_efficiency * pow(link_chain_efficiency, side == 0 ? 2 : 3) * pow(spur_mesh_efficiency, 1 + inner_meshes[side][1]) * pow(bevel_mesh_efficiency, 2) * crossed_mesh_efficiency * pow(shaft_bearing_efficiency, 5 + inner_meshes[side][1] - 1)]];
c34 = check(abs(transfer_efficiency - min(path_eff)) < 1e-6, "the transfer efficiency of parameters.scad is the worst path's (A top, A bottom, B top, B bottom)", path_eff, "min =", transfer_efficiency, "");
// The crank's index: 24 holes for the plunger's pin, on a disc beyond the
// crank's hub, the disc beside the flap's width (front view).
index_pitch = 2 * PI * crank_index_radius / crank_index_positions;
index_room = [index_pitch - crank_index_pin - crank_index_web, crank_index_radius - crank_hub_radius - crank_index_pin / 2 - crank_index_web,
              crank_index_disc / 2 - crank_index_radius - crank_index_pin / 2 - crank_index_web, handle_z - crank_index_disc / 2 - flap_edge_z - part_clearance];
c35 = check(min(index_room) >= 0, "the crank's index holes: pitch, beyond the hub, within the disc; the disc beside the flap's width (front view)", index_room, ">=", 0);

// --- Information for the study ---
echo("INFO", "handle at", handle, "z", handle_z, "above the floor at the model's plinth", plinth_height, "; the crank's grip sweeps", [handle_y - crank_radius - grip, handle_y + crank_radius + grip], "; the flap from", flap_bottom_y,
     "; while cranking the crank passes", crank_radius - (z_outer_side - handle_z), "mm beyond the cabinet's outer side and", crank_radius - (handle_z - flap_edge_z), "mm over the flap's width; parked, neither; park gap", park_gap);
echo("INFO", "top shaft: worm", worm_x, "worm hub", worm_hub, "clutch 1", sleeve1, "front spur at", front_spur_x, "; clutch 2", sleeve2, "back spur at", back_spur_x);
echo("INFO", "front shaft at y", y_front, "z", z_front, "; pocket", pocket, "; pinion", [pinion_x(0), pinion_x(1)], "; top drive shafts at", [top_drive_x(0), top_drive_x(1)], "; large bevel z", z_large_bevel, "hub from", z_large_hub);
echo("INFO", "back stub from", stub_x0, "(", end_axle_clear, "mm behind the top back end axle) at y", y_stub, "; drop shaft at x", drop_x, "from y", drop_y[0], "to", drop_y[1], "; bottom shaft at y", y_bottom, "z", z_bottom, "from x", bottom_shaft_x(0)[0]);
echo("INFO", "bottom drive shafts at", [bottom_drive_x(0), bottom_drive_x(1)], "; inner gears z", z_inner, "; H1-20 z", z_crossed_large, "; the columns' travel within a lock notch", lock_play, "mm; clearances: loops (chains worn)", loop_clear, "lugs", lug_clear, "cross chain", cross_clear);
echo("INFO", "turns of the handle: a column step", handle_turns_step, "; a transfer stroke", handle_turns_stroke, "; path efficiencies", path_eff, "; loop torque, top and bottom", [top_loop_torque, bottom_loop_torque] / 1000, "N m; on the H1-20", bottom_loop_torque / 1000, "N m (S-101 indicates 0.75 N m for a 50-tooth H1 at 1000 rpm, R-43)");
echo("INFO", "plate zones (P-14):", [for (z = transfer_plate_zones) z[0]], [for (b = transfer_plate_boxes) b[0]]);

// --- Drawing: side view, side A ---
module carcass() {
  difference() {
    translate([front_thickness, plinth_height]) square([carcass_depth, carcass_height]);
    translate([front_thickness - 1, bottom_y]) square([carcass_depth - back_allowance + 1, usable_height]);
  }
  translate([0, plinth_height]) square([front_thickness, carcass_height]);
}
module loops() {
  for (l = column_loops) layer(3, colour_chain) ring_stadium([l[0], l[1]], [l[0], l[2]], r, line_width * 2);
  for (l = column_loops_worn) layer(2.9, colour_chain_worn) ring_stadium([l[0], l[1]], [l[0], l[2]], r, line_width);   // chains worn to the replacement limit
  for (c = [bottom_transfer_c, top_transfer_c]) {
    layer(3, colour_transfer) ring_stadium(c - [transfer_straight / 2, 0], c + [transfer_straight / 2, 0], transfer_radius, line_width * 2);
    layer(2.5, colour_dog_sweep) ring_stadium(c - [transfer_straight / 2, 0], c + [transfer_straight / 2, 0], dog_reach, 1);   // the dogs' band
    for (e = [-1, 1]) layer(3.2, colour_transfer) translate(c + [e * transfer_straight / 2, 0]) circle(drive_shaft_radius, $fn = fn);   // end axles
  }
}
module part(p) { if (p[0] == "c") translate(p[1]) circle(p[2], $fn = fn); else rect(p[1]); }
module column_drive() {
  layer(4, colour_drive) translate(wheel) circle(wheel_tip_diameter / 2, $fn = fn);
  layer(4.8, colour_drive_shaft) rect([[handle_chain_x, cross_chain_x], zs(worm_y, drive_shaft_radius)]);
  layer(5, colour_drive) rect([worm_x, zs(worm_y, worm_tip_diameter / 2)]);
  layer(5, colour_drive) part(cross_part);
  layer(4.5, colour_rail) for (rp = rail_posts) translate(rp[0]) square(rp[1]);
}
clutch_names = ["the worm's jaw hub and locking disc", "clutch 1", "the front spur's jaw hub", "clutch 2", "the back spur's jaw hub"];
module transfer_line() {
  for (p = line_parts(0)) layer(is_in(p[0], clutch_names) ? 5.6 : 5.5, is_in(p[0], clutch_names) ? colour_clutch : colour_transfer_line) part(p[1]);
  for (p = drive_shafts(0)) layer(5.7, colour_transfer_line) part(p[1]);
  for (top = [true, false]) for (g = inner_gears(0, top)) layer(5.4, colour_transfer_line) ring(g, gear_r(inner_gear_teeth), 1.5);
  // the plate's zones and the pocket, outlined
  for (z = transfer_plate_zones) if (z[1][0] == top_drive_x(0) || z[1][0] == bottom_drive_x(0)) layer(6, colour_reserved) ring(z[1], z[2], 1);
  for (b = transfer_plate_boxes) layer(6, colour_reserved) outline(b[1], 1);
}
module handle_drive() {
  layer(5, colour_handle) for (p = handle_parts) part(p[1]);
  layer(5, colour_handle) rect([[-arm_plane - crank_arm_thickness, handle_chain_x + link_chain_width / 2], zs(handle_y, drive_shaft_radius)]);
  // the crank, edge on, in front of the front, parked pointing down, its grip drawn out
  // the index disc, keyed to the shaft, behind the arm
  layer(5, colour_handle) rect([[-crank_plane - crank_index_thickness, -crank_plane], zs(handle_y, crank_index_disc / 2)]);
  layer(5, colour_handle) rect([[-arm_plane - crank_arm_thickness, -arm_plane], [handle_y - crank_radius - grip, handle_y + crank_hub_radius]]);
  layer(5.2, colour_handle) translate([-arm_plane - crank_arm_thickness - crank_grip_length, handle_y - crank_radius - grip]) square([crank_grip_length, 2 * grip]);
}
module side_labels() {
  layer(7, "black") translate(wheel + [-wheel_tip_diameter / 2 - 24, -6]) text("W", size = label_size);
  layer(7, "black") translate([sleeve1[0] - 4, worm_y + 18]) text("K1", size = label_size);
  layer(7, "black") translate([sleeve2[0] - 4, worm_y + 18]) text("K2", size = label_size);
  layer(7, "black") translate([top_drive_x(0) - 10, y_front - bevel_tip[1] - 22]) text("T", size = label_size);
  layer(7, "black") translate([drop_x - 52, (y_stub + y_bottom) / 2]) text("drop", size = label_size * 0.8);
  layer(7, "black") translate([bottom_drive_x(0) - 12, bottom_transfer_c[1] - crossed_tip[1] - 24]) text("X", size = label_size);
  layer(7, "black") translate(handle + [16, -6]) text("H", size = label_size);
  layer(7, "black") translate([-arm_plane - crank_grip_length, handle_y - crank_radius - 40]) text("grip out", size = label_size * 0.8);
}

// --- Drawing: front view of the handle at the flap (z across, y up) ---
function fv(u, y) = [front_view_x + (u - front_view_u0), y];
module front_view() {
  w = z_outer_side - front_view_u0;
  h = front_view_y[1] - front_view_y[0];
  layer(0, colour_carcass_side) translate(fv(front_view_u0, front_view_y[0])) square([w, h]);
  layer(0.2, colour_band) translate(fv(z_outer_side, front_view_y[0])) square([crank_radius + 40, h]);
  // the flap closed, and hanging open in front of the fixed front
  layer(1, colour_flap) translate(fv(front_view_u0, flap_bottom_y)) square([flap_edge_z - front_view_u0, flap_height]);
  layer(0.8, colour_flap) translate(fv(front_view_u0, flap_bottom_y - flap_height)) square([flap_edge_z - front_view_u0, flap_height]);
  // K-16's low end at the lowest plinth, and the worktop's underside
  layer(2, "black") translate(fv(front_view_u0, k16_low + (plinth_height - plinth_range[0]))) square([w + crank_radius + 40, 1.5]);
  layer(2, "black") translate(fv(front_view_u0, worktop_bottom_y)) square([w + crank_radius + 40, 1.5]);
  // the grip's sweep, the crank parked pointing down and half an index step off
  layer(3, colour_handle) ring(fv(handle_z, handle_y), crank_radius, 2);
  layer(2.9, colour_handle) ring(fv(handle_z, handle_y), crank_radius + grip, 1);
  layer(3, colour_handle) translate(fv(handle_z, handle_y)) rotate(-90) translate([0, -crank_arm_width / 2]) square([crank_radius, crank_arm_width]);
  layer(2.8, colour_handle_ghost) translate(fv(handle_z, handle_y)) rotate(-90 - park_angle) translate([0, -crank_arm_width / 2]) square([crank_radius + crank_arm_width / 2, crank_arm_width]);
  layer(2.7, colour_handle_ghost) translate(fv(handle_z, handle_y)) difference() { circle(crank_index_disc / 2, $fn = fn);
    for (k = [0 : crank_index_positions - 1]) rotate(k * 360 / crank_index_positions) translate([crank_index_radius, 0]) circle(crank_index_pin / 2, $fn = 16); }
  layer(3.2, colour_handle) translate(fv(handle_z, handle_y)) circle(crank_hub_radius, $fn = fn);
  layer(7, "black") translate(fv(front_view_u0, front_view_y[1] + 20)) text("front view: the handle at the flap, side A", size = label_size * 1.2);
  layer(7, "black") translate(fv(front_view_u0 + 10, flap_bottom_y + flap_height / 2)) text("flap, closed", size = label_size);
  layer(7, "black") translate(fv(front_view_u0 + 10, flap_bottom_y - flap_height / 2)) text("flap, hanging open", size = label_size);
  layer(7, "black") translate(fv(handle_z + 20, handle_y - crank_radius / 2)) text("crank parked", size = label_size);
  layer(7, "black") translate(fv(handle_z + 16, handle_y + crank_radius + grip + 8)) text("grip's sweep", size = label_size);
  layer(7, "black") translate(fv(front_view_u0 + 10, worktop_bottom_y + 4)) text("worktop's underside", size = label_size * 0.8);
  layer(7, "black") translate(fv(z_outer_side + 6, front_view_y[0] + 20)) text("next cabinet (AS-08)", size = label_size * 0.8);
  layer(7, "black") translate(fv(front_view_u0 + 10, k16_low + (plinth_height - plinth_range[0]) + 6)) text("K-16 low end, 100 mm plinth", size = label_size * 0.8);
}

module legend() {
  items = [[colour_chain, "column loops (08B), new chain"], [colour_chain_worn, "column loops, idlers at the stop that the wear limit sets (ADR-0043)"], [colour_transfer, "transfer loops (08B) and their end axles"],
           [colour_dog_sweep, "band swept by the transfer dogs"],
           [colour_lugpath, "lug paths (pins and transfer layers)"],
           [colour_drive, "worm and wheel W, the cross chain's sprocket (ADR-0039)"],
           [colour_drive_shaft, "the top shaft along the depth"],
           [colour_clutch, "K1, K2: the selector's clutches and locking discs (ADR-0044)"],
           [colour_transfer_line, "transfer line: spur pairs, bevel T, inner trains, drop shaft, crossed pair X (ADR-0043)"],
           [colour_reserved, "zones of the line on the shaft plate (P-14), the front spur's pocket"],
           [colour_handle, "H: handle, handle chain, lock disc, index disc, crank parked, grip out (ADR-0045, ADR-0046)"],
           [colour_handle_ghost, "the crank parked half an index step off down"],
           [colour_flap, "the flap (ADR-0024)"],
           [colour_rail, "the top lug rail's standoffs"]];
  x0 = front_view_x;
  y0 = front_view_y[0] - 60;
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([x0, y0 - j * legend_row]) square([legend_swatch, legend_swatch]);
    layer(7, "black") translate([x0 + legend_row, y0 - j * legend_row + 4]) text(items[j][1], size = label_size);
  }
  layer(7, "black") translate([-arm_plane - crank_grip_length, top_y + plinth_height + 20]) text("transfer line, selector and handle of side A, side view (ADR-0043 to ADR-0046)", size = label_size * 1.2);
}

layer(0, colour_carcass_side) carcass();
layer(1.5, colour_lugpath) for (l = lug_rects) rect(l[1]);
loops();
column_drive();
transfer_line();
handle_drive();
side_labels();
front_view();
if (show_legend) legend();

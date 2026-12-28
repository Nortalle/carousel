// Geometry of the transfer line, the selector and the handle in one side
// strip (ADR-0043 to ADR-0046), in the side view (x along the depth, y up)
// and across the width (z from the tray), for side A; side B is its mirror
// across the width, and differs only in its inner trains (inner_meshes).
// Shared by transfer-line-2d.scad, which checks and draws the line, and the
// shaft plate's part model, which keeps its holes out of the line's zones.
//
// Traces to: SC-04, SC-45, SC-51; ADR-0042, ADR-0043, ADR-0044, ADR-0045,
// ADR-0046.
//
// A library: it draws nothing. Gate it through the files that include it,
// for example: openscad --hardwarnings -o build/transfer-line-2d.echo
// cad/assemblies/transfer-line-2d.scad

include <drive.scad>   // includes kinematics.scad and parameters.scad

// --- Gears ---
function gear_r(teeth) = gear_module * teeth / 2;
function gear_tip(teeth) = gear_r(teeth) + gear_module;
function gear_root(teeth) = gear_r(teeth) - 1.25 * gear_module;
spur_cd = 2 * gear_r(top_spur_teeth);
inner_cd = 2 * gear_r(inner_gear_teeth);
// A bevel pair: pitch radii, cone angles, cone distance; the pitch circle of
// each gear stands the other's pitch radius from the apex along its own axis.
bevel_r = [gear_r(bevel_teeth[0]), gear_r(bevel_teeth[1])];
bevel_delta = [atan(bevel_teeth[0] / bevel_teeth[1]), atan(bevel_teeth[1] / bevel_teeth[0])];
bevel_cone = norm(bevel_r);
bevel_tip = [for (i = [0, 1]) bevel_r[i] + gear_module * cos(bevel_delta[i])];
bevel_toe = [for (i = [0, 1]) (bevel_cone - bevel_face) * cos(bevel_delta[i])];   // the teeth's inner end, from the apex along the gear's axis
miter_r = gear_r(miter_teeth);
miter_tip = miter_r + gear_module * cos(45);
miter_toe = (norm([miter_r, miter_r]) - miter_face) * cos(45);
// The crossed helical pair, 45 deg both: pitch radius m z / (2 cos 45).
crossed_r = [for (t = crossed_teeth) gear_module * t / (2 * cos(45))];
crossed_tip = [for (rr = crossed_r) rr + gear_module];
crossed_cd = crossed_r[0] + crossed_r[1];

// --- The transfer loops ---
transfer_tip = transfer_radius + sprocket_tip;
bottom_ends = [bottom_transfer_c - [transfer_straight / 2, 0], bottom_transfer_c + [transfer_straight / 2, 0]];
loop_free = transfer_radius - chain_half_width - strand_play;   // half-height free inside a transfer loop, from its centre line
z_transfer_roller = a2_start("transfer") + chain_pin_length / 2;   // the transfer chain's roller plane (clips on the carcass side)
// The inner trains, in the transfer layer on the carcass side of the end
// sprocket's teeth: their gears sit inside the loop, within its plates.
z_inner = [z_transfer_roller + sprocket_tooth_width / 2 + hub_gap, z_transfer_roller + sprocket_tooth_width / 2 + hub_gap + gear_face];
// side: 0 for A, 1 for B; each train ends on its loop's back end sprocket
function top_drive_x(side) = top_ends[1][0] - inner_meshes[side][0] * inner_cd;
function bottom_drive_x(side) = bottom_ends[1][0] - inner_meshes[side][1] * inner_cd;
function inner_gears(side, top) = let (n = inner_meshes[side][top ? 0 : 1], e = top ? top_ends[1] : bottom_ends[1])
  [for (k = [0 : n]) e - [k * inner_cd, 0]];

// --- The top shaft (worm shaft, drive.scad), front part: worm, clutch 1, front spur ---
worm_x = [wheel[0] - worm_length / 2, wheel[0] + worm_length / 2];
worm_hub = [worm_x[1], worm_x[1] + clutch_hub_length + gear_face];   // the worm's jaw hub and its locking disc, a 24-tooth gear
sleeve1 = [worm_hub[1] + hub_gap, worm_hub[1] + hub_gap + clutch_length];
front_hub = [sleeve1[1] + hub_gap, sleeve1[1] + hub_gap + clutch_hub_length];
front_spur_x = front_hub[1] + gear_face / 2;
// The front shaft: on the top loop's centre line, one spur centre distance
// from the top shaft, on the carcass side of it.
y_front = top_transfer_c[1];
z_front = z_worm_axis + sqrt(pow(spur_cd, 2) - pow(worm_y - y_front, 2));
// The top bevel pair: the pinion ends the front shaft on the front side of
// the apex, the large gear sits on the drive shaft on the tray side of the
// front shaft (side A; mirrored on side B).
function pinion_x(side) = [top_drive_x(side) - bevel_mounting[0], top_drive_x(side) - bevel_toe[0]];
z_large_bevel = [z_front - bevel_r[0] - bevel_face, z_front - bevel_toe[1]];   // the large bevel's rim and teeth across the width
z_large_hub = z_front - bevel_mounting[1];                                      // the back of its hub

// --- The top shaft, back part: clutch 2, back spur; the back stub ---
stub_x0 = top_ends[1][0] + drive_shaft_radius + part_clearance;   // behind the top loop's back end axle
y_stub = worm_y - spur_cd;   // straight below the top shaft
z_stub = z_worm_axis;
stub_bearing0 = [stub_x0, stub_x0 + stub_bearing_length];
// the stub's spur as far forward as its bearing and lug 1's back loop allow
// (that loop is tensioned at its bottom idler, so its top stays put)
back_spur_loop = back_loop_cx(lugs[1]) + sqrt(pow(r + loop_reach + part_clearance + hub_gap, 2) - pow(y_stub - gear_tip(top_spur_teeth) - loop_top_y(lugs[1]), 2)) + gear_face / 2;
back_spur_x = max(stub_bearing0[1] + hub_gap + gear_face / 2, back_spur_loop);
back_hub = [back_spur_x - gear_face / 2 - hub_gap - clutch_hub_length, back_spur_x - gear_face / 2 - hub_gap];
sleeve2 = [back_hub[0] - hub_gap - clutch_length, back_hub[0] - hub_gap];
stub_bearing1 = [back_spur_x + gear_face / 2 + hub_gap, back_spur_x + gear_face / 2 + hub_gap + stub_bearing_length];
// The drop shaft: vertical, in the back region, its miters' apexes on the
// stub's axis and on the bottom shaft's axis; each horizontal shaft's miter
// stands in front of its apex, against its last bearing.
drop_x = stub_bearing1[1] + hub_gap + miter_mounting;
miter_x = [drop_x - miter_mounting, drop_x - miter_toe];     // a horizontal shaft's miter along the depth
// --- The bottom: the bottom shaft along the depth under the back loops, the
// crossed pair to the bottom drive shaft across the width ---
y_bottom = bottom_transfer_c[1] - crossed_cd;
z_bottom = z_stub;
function bottom_shaft_x(side) = [bottom_drive_x(side) - crossed_face / 2 - hub_gap - bearing_length, drop_x - miter_toe];
z_crossed_large = [z_bottom - crossed_face / 2, z_bottom + crossed_face / 2 + crossed_boss_length];   // H1-20 with its boss on the carcass side
function crossed_small_boss(side) = [bottom_drive_x(side) + crossed_face / 2, bottom_drive_x(side) + crossed_face / 2 + crossed_boss_length];   // H1-10's boss, behind it along the bottom shaft
drop_y = [y_bottom + miter_mounting, y_stub - miter_mounting];   // the drop shaft between its miters' hubs
miter_y = [[y_bottom + miter_toe, y_bottom + miter_mounting], [y_stub - miter_mounting, y_stub - miter_toe]];   // the drop shaft's miters, bottom and top

// --- The handle (ADR-0045) and its lock (ADR-0046) ---
f0_front_plates = front_loop_cx(lugs[0]) - r - chain_half_width;
handle_chain_x = (usable_front_x + f0_front_plates) / 2;   // the handle chain's plane, in the front region
handle = [handle_chain_x, handle_y];
lock_x = [front_inner_x + hub_gap, front_inner_x + hub_gap + lock_disc_thickness];
z_outer_side = a2_end("fixed") + board_thickness;   // the cabinet's outer side

// --- The parts of the line, side A (and side B where its places differ),
// shared by transfer-line-2d.scad (checks) and cabinet-3d.scad (drawing) ---
// [name, side-view part, z span, kind ("clutch" for the selector's parts, else "gear")]
function is_in(name, names) = len([for (n = names) if (n == name) 1]) > 0;
function zs(c, half) = [c - half, c + half];
worm_disc_r = max(clutch_diameter / 2, gear_tip(worm_lock_holes));   // the worm's locking disc, a 24-tooth gear
function line_parts(side) = [
  ["the worm's jaw hub and locking disc", ["r", [worm_hub, zs(worm_y, worm_disc_r)]], zs(z_worm_axis, worm_disc_r), "clutch"],
  ["clutch 1", ["r", [sleeve1, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2), "clutch"],
  ["the front spur's jaw hub", ["r", [front_hub, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2), "clutch"],
  ["the top shaft's front spur", ["r", [zs(front_spur_x, gear_face / 2), zs(worm_y, gear_tip(top_spur_teeth))]], zs(z_worm_axis, gear_tip(top_spur_teeth)), "gear"],
  ["the front shaft's spur", ["r", [zs(front_spur_x, gear_face / 2), zs(y_front, gear_tip(top_spur_teeth))]], zs(z_front, gear_tip(top_spur_teeth)), "gear"],
  ["the front shaft", ["r", [[front_spur_x + gear_face / 2, pinion_x(side)[0]], zs(y_front, drive_shaft_radius)]], zs(z_front, drive_shaft_radius), "gear"],
  ["the top bevel pinion", ["r", [pinion_x(side), zs(y_front, bevel_tip[0])]], zs(z_front, bevel_tip[0]), "gear"],
  ["the large top bevel", ["c", [top_drive_x(side), y_front], bevel_tip[1]], z_large_bevel, "gear"],
  ["clutch 2", ["r", [sleeve2, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2), "clutch"],
  ["the back spur's jaw hub", ["r", [back_hub, zs(worm_y, clutch_diameter / 2)]], zs(z_worm_axis, clutch_diameter / 2), "clutch"],
  ["the top shaft's back spur", ["r", [zs(back_spur_x, gear_face / 2), zs(worm_y, gear_tip(top_spur_teeth))]], zs(z_worm_axis, gear_tip(top_spur_teeth)), "gear"],
  ["the back stub's spur", ["r", [zs(back_spur_x, gear_face / 2), zs(y_stub, gear_tip(top_spur_teeth))]], zs(z_stub, gear_tip(top_spur_teeth)), "gear"],
  ["the back stub", ["r", [[stub_x0, miter_x[0]], zs(y_stub, drive_shaft_radius)]], zs(z_stub, drive_shaft_radius), "gear"],
  ["the back stub's miter", ["r", [miter_x, zs(y_stub, miter_tip)]], zs(z_stub, miter_tip), "gear"],
  ["the drop shaft's top miter", ["r", [zs(drop_x, miter_tip), miter_y[1]]], zs(z_stub, miter_tip), "gear"],
  ["the drop shaft", ["r", [zs(drop_x, drive_shaft_radius), drop_y]], zs(z_stub, drive_shaft_radius), "gear"],
  ["the drop shaft's bottom miter", ["r", [zs(drop_x, miter_tip), miter_y[0]]], zs(z_bottom, miter_tip), "gear"],
  ["the bottom shaft's miter", ["r", [miter_x, zs(y_bottom, miter_tip)]], zs(z_bottom, miter_tip), "gear"],
  ["the bottom shaft", ["r", [bottom_shaft_x(side), zs(y_bottom, drive_shaft_radius)]], zs(z_bottom, drive_shaft_radius), "gear"],
  ["the small crossed gear (H1-10)", ["r", [zs(bottom_drive_x(side), crossed_face / 2), zs(y_bottom, crossed_tip[0])]], zs(z_bottom, crossed_tip[0]), "gear"],
  ["the small crossed gear's boss", ["r", [crossed_small_boss(side), zs(y_bottom, crossed_boss[0] / 2)]], zs(z_bottom, crossed_boss[0] / 2), "gear"],
  ["the large crossed gear (H1-20)", ["c", [bottom_drive_x(side), bottom_transfer_c[1]], crossed_tip[1]], z_crossed_large, "gear"]];
// the bottom drive shaft's carcass-side part, from its inner gear to the plate
function drive_shafts(side) = [["the top drive shaft, past the inner train", ["c", [top_drive_x(side), y_front], drive_shaft_radius], [z_large_hub, a2_start("fixed")]],
                               ["the bottom drive shaft, past the inner train", ["c", [bottom_drive_x(side), bottom_transfer_c[1]], drive_shaft_radius], [z_inner[1] + hub_gap, a2_start("fixed")]]];
handle_parts = [
  ["the handle chain", ["r", [zs(handle_chain_x, link_chain_width / 2), [handle_y - link_out, worm_y + link_out]]], [min(handle_z, z_worm_axis) - link_out, max(handle_z, z_worm_axis) + link_out]],
  ["the lock disc", ["r", [lock_x, zs(handle_y, lock_disc_diameter / 2)]], zs(handle_z, lock_disc_diameter / 2)]];
cross_part = ["r", [zs(cross_chain_x, link_chain_width / 2), zs(worm_y, link_out)]];
arm_plane = crank_plane + crank_index_thickness + hub_gap;   // the arm, in front of its index disc

// --- Zones on the shaft plate (P-14): bearings of the line's shafts that
// end on it, and the pocket under the front spur pair, for both sides ---
transfer_plate_zones = concat(
  [for (side = [0, 1]) ["top drive shaft's bearing", [top_drive_x(side), y_front], drive_shaft_radius + reserved_shaft_margin]],
  [for (side = [0, 1]) ["bottom drive shaft's bearing", [bottom_drive_x(side), bottom_transfer_c[1]], drive_shaft_radius + reserved_shaft_margin]]);
transfer_plate_boxes = [
  ["front shaft, its spur's pocket and its bearings", [[front_spur_x - gear_face / 2 - part_clearance, pinion_x(0)[0] + part_clearance], [y_front - gear_tip(top_spur_teeth) - part_clearance, y_front + gear_tip(top_spur_teeth) + part_clearance]]],
  ["back stub and its bearings", [[stub_x0 - part_clearance, drop_x + part_clearance], [y_stub - gear_tip(top_spur_teeth) - part_clearance, y_stub + gear_tip(top_spur_teeth) + part_clearance]]],
  ["drop shaft and its bearings", [[drop_x - miter_tip - part_clearance, drop_x + miter_tip + part_clearance], [y_bottom - miter_tip - part_clearance, y_stub + part_clearance]]],
  ["bottom shaft and its bearings", [[min(bottom_shaft_x(0)[0], bottom_shaft_x(1)[0]) - part_clearance, drop_x + part_clearance], [y_bottom - miter_tip - part_clearance, y_bottom + miter_tip + part_clearance]]]];

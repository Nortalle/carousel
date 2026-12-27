// Drive layout of one side strip, side view (depth x height), at rest:
// where the column drive goes between the column loops, the transfer loops
// and the closing gaps (study docs/02-design/drive-layout.md, ADR-0039).
// Decided (ADR-0039): one self-locking worm per side, its shaft along the
// depth in the strip's top band, and a chain across the width behind the
// back trays, on sprockets on the worm shafts, linking the two sides.
// Proposed, not decided: the couplers C1 to C3 between facing strands and
// the link chain from the worm wheel to C1 (drive-layout.md, section 3,
// F2 and F3; open points in section 6). 2D model: the loops at rest, the
// lugs' paths as bands, the transfer dogs' sweep at the loops' ends.
// Checks run on every render and print CHECK / INFO lines; a failed check
// stops with ERROR.
//
// Seen from the tray, the strip's layers are (a2_layers_from_tray in
// parameters.scad): the gap, guards, the runner layer, the rail layer,
// the transfer loops, the pins, the column loops and the shaft plate. The
// width checks place the parts beside C1 in that stack.
//
// Not drawn or checked here (later slices): the fixed parts that cross the
// column layer (transfer loop axles, top lug rail standoffs, shaft
// supports), the K2 attachments and pin brackets, the transfer line, the
// handle and the selector.
//
// Traces to: SC-05, SC-06; F1, F4 of docs/02-design/mechanism.md; ADR-0022,
// ADR-0025, ADR-0026, ADR-0027, ADR-0030, ADR-0031, ADR-0039; D-10;
// K-02, K-03, K-05; R-28, R-37; S-74, S-78, S-82, S-97.
//
// Estimates used (see cad/lib/parameters.scad): the drive layout section
// (coupler places, sprocket tips, worm and wheel sizes, the cross chain's
// plane), part clearance, hub gap, chain and pin sizes, lug positions, the
// link chain's safety factor.
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/drive-layout-2d.png --projection=o \
//     --camera=0,0,0,0,0,0,2000 --viewall --autocenter --imgsize=1100,1500 \
//     --colorscheme=Tomorrow cad/assemblies/drive-layout-2d.scad
// Checks only: openscad --hardwarnings -o build/drive-layout-2d.echo cad/assemblies/drive-layout-2d.scad
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the output.
// Breaking runs (each must stop with ERROR):
//   -D 'coupler_teeth=[13, 36, 13]'   (C3 leaves play on the strands)
//   -D 'coupler_teeth=[14, 37, 13]'   (C1 pushes the strands too far)
//   -D 'coupler_y=[700, 470, 650]'    (C1 off the straight strands)
//   -D 'worm_diameter=40'             (the worm needs a notch over half the shaft plate)
//   -D 'link_sprocket_teeth=11'       (the link chain leaves the front corridor)
//   -D 'cross_chain_x=540'            (the cross chain reaches the top transfer's dogs, ahead of K-05's gap)
//   -D 'cross_chain_x=556'            (the cross chain reaches the back allowance)
//   -D 'worm_wheel_width=16'          (the wheel leaves the column layer)
//   -D 'hub_gap=3'                    (the link chain's track goes over half the shaft plate)
//   -D 'link_chain_safety=6'          (the 05B-1 link chain is too weak for that factor)

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>

show_legend = true;

// --- Presentation constants ---
line_width = 1.5;
label_size = 14;
layer_step = 0.2;
legend_dx = 60;
legend_row = 34;
legend_swatch = 24;
fn = 64;

module layer(z, c) { color(c) translate([0, 0, z * layer_step]) linear_extrude(layer_step) children(); }
module ring_stadium(c1, c2, r, w) {
  difference() {
    hull() { translate(c1) circle(r + w / 2, $fn = fn); translate(c2) circle(r + w / 2, $fn = fn); }
    hull() { translate(c1) circle(r - w / 2, $fn = fn); translate(c2) circle(r - w / 2, $fn = fn); }
  }
}
module ring(c, r, w = line_width) { translate(c) difference() { circle(r + w / 2, $fn = fn); circle(r - w / 2, $fn = fn); } }

// --- Geometry of the loops ---
r = sprocket_radius;
loop_reach = max(chain_half_width, pin_radius);    // what a column loop sweeps beyond its pitch line
function pitch_d(teeth, p = chain_pitch) = p / sin(180 / teeth);
// Strands, x: front loops lie in front of their loaded strand, back loops behind it.
f0f = front_loop_cx(lugs[0]) - r; f0r = front_strand_x(lugs[0]);
f1f = front_loop_cx(lugs[1]) - r; f1r = front_strand_x(lugs[1]);
b0f = back_strand_x(lugs[0]);     b0r = back_loop_cx(lugs[0]) + r;
b1f = back_strand_x(lugs[1]);     b1r = back_loop_cx(lugs[1]) + r;
// Couplers (proposal): [left strand, right strand, lug of the left loop, lug of the right loop, name]
coupler_pairs = [[f0r, f1f, lugs[0], lugs[1], "C1, front column"],
                 [f1r, b0f, lugs[1], lugs[0], "C3, between the columns"],
                 [b0r, b1f, lugs[0], lugs[1], "C2, back column"]];
couplers = [for (k = [0 : 2]) [(coupler_pairs[k][0] + coupler_pairs[k][1]) / 2, coupler_y[k]]];
coupler_r = [for (k = [0 : 2]) pitch_d(coupler_teeth[k]) / 2];
column_sprockets = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) for (y = [loop_bottom_y(lg), loop_top_y(lg)]) [cx, y]];
wrap_top = max([for (lg = lugs) loop_top_y(lg) + r + loop_reach]);
// The transfer dogs sweep round the loops' end sprockets.
dog_reach = transfer_radius + dog_height + dog_length / 2;
top_ends = [top_transfer_c - [transfer_straight / 2, 0], top_transfer_c + [transfer_straight / 2, 0]];
// Lugs: a tray stands fork_play behind the front column's line, fork_play in front of the back column's.
tray_x0 = [front_column_x + fork_play, back_column_x - fork_play];
back_tray_x = tray_x0[1] + tray_depth;
lug_top = max([for (lg = lugs) support_y(places_per_column - 1, lg) + lug_thickness]);

// --- The worm, the wheel and the link chain ---
link_r = link_chain_pitch / (2 * sin(180 / link_sprocket_teeth));
link_out = link_r + link_chain_half_height;
worm_y = top_y - part_clearance - max(worm_tip_diameter / 2, link_out);   // the worm shaft, along the depth, in the top band; it also carries the cross chain's sprocket
wheel = [couplers[0][0], worm_y - worm_centre_distance];                 // the worm wheel, on a shaft across, above C1

// --- Width (plan view), from the tray side (a2_start / a2_end) ---
z_roller = a2_start("chain") + chain_pin_length / 2;            // the clips face the carcass side
z_coupler = [z_roller - coupler_width / 2, z_roller + coupler_width / 2];
// The link sprocket is fixed to C1 on its carcass side (the lugs sweep the
// pins' layer on the tray side), the wheel to the top link sprocket on its
// tray side, above the loops.
z_link = [z_coupler[1] + hub_gap, z_coupler[1] + hub_gap + link_chain_width];
z_wheel = [z_link[0] - hub_gap - worm_wheel_width, z_link[0] - hub_gap];
z_worm_axis = (z_wheel[0] + z_wheel[1]) / 2;
z_worm = [z_worm_axis - worm_tip_diameter / 2, z_worm_axis + worm_tip_diameter / 2];
z_cross = [z_worm_axis - link_out, z_worm_axis + link_out];   // the cross chain's sprocket on the worm shaft

// --- Checks ---
function dist(a, b) = norm(a - b);
function nearest_sprocket(c) = min([for (s = column_sprockets) dist(c, s) - r - loop_reach]);

// Couplers (proposal): mesh both facing strands, without play and without pushing them far.
for (k = [0 : 2]) let (gp = coupler_pairs[k][1] - coupler_pairs[k][0], push = (2 * coupler_r[k] - gp) / 2) {
  assert(push >= -0.1 && push <= coupler_push_max,
         str("coupler ", coupler_pairs[k][4], ": pitch diameter ", 2 * coupler_r[k], " against a strand gap of ", gp,
             " pushes each strand ", push, " mm (play over 0.1 mm or a push over ", coupler_push_max, ")"));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], ", ", coupler_teeth[k], " teeth: each strand pushed by"), push, "within", [-0.1, coupler_push_max], "mm ok");
}
for (k = [0 : 2]) let (y = coupler_y[k], la = coupler_pairs[k][2], lb = coupler_pairs[k][3],
                       lo = max(loop_bottom_y(la), loop_bottom_y(lb)) + mesh_half,
                       hi = min(loop_top_y(la), loop_top_y(lb)) - mesh_half) {
  assert(y >= lo && y <= hi, str("coupler ", coupler_pairs[k][4], " at ", y, " is off the straight strands ", [lo, hi]));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], " on the straight strands of both loops"), y, "within", [lo, hi], "ok");
}
for (k = [0 : 2]) let (g = nearest_sprocket(couplers[k]) - coupler_r[k] - sprocket_tip) {
  assert(g >= part_clearance, str("coupler ", coupler_pairs[k][4], " comes ", g, " mm from a column sprocket's chain"));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], " clear of the column sprockets"), g, ">=", part_clearance, "ok");
}
// The column step turns C1 once, as the 13-tooth column sprockets: the turn count of drive-train-2d holds.
assert(coupler_teeth[0] == round(sprocket_teeth), "C1 does not have the column sprockets' teeth: the wheel's turns per step change");
echo("CHECK", "C1 has the column sprockets' teeth, so one wheel turn is one step (drive-train-2d)", coupler_teeth[0], "==", round(sprocket_teeth), "ok");

// Worm and wheel in the top band, above the column loops and the lugs.
worm_gap = worm_y - worm_tip_diameter / 2 - wrap_top;
assert(worm_gap >= part_clearance, str("the worm comes ", worm_gap, " mm above the column loops' tops"));
echo("CHECK", "worm in the top band, over the column loops", worm_gap, ">=", part_clearance, "mm ok");
worm_over_lugs = worm_y - worm_tip_diameter / 2 - lug_top;
assert(worm_over_lugs >= part_clearance, str("the worm comes ", worm_over_lugs, " mm above the highest lug"));
echo("CHECK", "worm over the highest lug (pins' layer)", worm_over_lugs, ">=", part_clearance, "mm ok");
// In the side view the worm overlaps the top transfer's dog sweep at its
// front end; only the width keeps them apart (the width check below).
worm_dogs = (top_ends[0][0] - dog_reach) - (wheel[0] + worm_length / 2);
wheel_gap = nearest_sprocket(wheel) - wheel_tip_diameter / 2;
assert(wheel_gap >= part_clearance, str("the worm wheel comes ", wheel_gap, " mm from a column sprocket's chain"));
echo("CHECK", "worm wheel clear of the column sprockets", wheel_gap, ">=", part_clearance, "mm ok");
top_gap = top_y - (worm_y + max(worm_tip_diameter / 2, link_out));
assert(top_gap >= part_clearance, str("the worm or the cross chain's sprocket comes ", top_gap, " mm from the carcass top"));
echo("CHECK", "worm and cross chain sprocket under the carcass top", top_gap, ">=", part_clearance, "mm ok");

// The link chain (proposal) from the wheel down to C1, in the corridor between the front loops.
corridor = min(couplers[0][0] - (f0r + chain_half_width), (f1f - chain_half_width) - couplers[0][0]);
link_gap = corridor - link_out;
assert(link_gap >= part_clearance, str("the link chain comes ", link_gap, " mm from the front loops' strands"));
echo("CHECK", "link chain from the wheel to C1 within the corridor between the front loops' plates", link_gap, ">=", part_clearance, "mm ok");
// It carries the whole column torque in the worst case (a lopsided load on one side).
link_pull = (column_imbalance + chain_friction * column_carried) * sprocket_radius / column_drive_efficiency / link_r;
assert(link_pull * link_chain_safety <= link_chain_breaking, str("the link chain pulls ", link_pull, " N, over its breaking load over ", link_chain_safety));
echo("CHECK", "link chain pull, the whole column torque on one side, against the 05B-1 breaking load over the safety factor", link_pull, "<=", link_chain_breaking / link_chain_safety, "N ok");

// The cross chain (decided) behind the back trays.
cross_back = (cross_chain_x - link_chain_width / 2) - (b1r + loop_reach);
assert(cross_back >= part_clearance, str("the cross chain comes ", cross_back, " mm from the back loop"));
echo("CHECK", "cross chain behind the back loop", cross_back, ">=", part_clearance, "mm ok");
cross_dogs = (cross_chain_x - link_chain_width / 2) - (top_ends[1][0] + dog_reach);
assert(cross_dogs >= part_clearance, str("the cross chain comes ", cross_dogs, " mm from the top transfer's dogs"));
echo("CHECK", "cross chain behind the top transfer loop's dog sweep (every layer: it crosses the width)", cross_dogs, ">=", part_clearance, "mm ok");
cross_k05 = (cross_chain_x - link_chain_width / 2) - back_tray_x;
assert(cross_k05 >= gap, str("K-05: the cross chain passes ", cross_k05, " mm behind the trays"));
echo("CHECK", "cross chain behind the back trays (K-05, D-10)", cross_k05, ">=", gap, "mm ok");
cross_end = usable_back_x - (cross_chain_x + link_chain_width / 2);
assert(cross_end >= 0, "the cross chain reaches the back allowance");
echo("CHECK", "cross chain in front of the back allowance", cross_end, ">=", 0, "mm ok");

// Width: the parts beside C1, and the shaft plate's tracks.
track = z_link[1] + hub_gap - a2_start("fixed");
notch = z_worm[1] + hub_gap - a2_start("fixed");
cross_track = z_cross[1] + hub_gap - a2_start("fixed");
assert(max(track, notch, cross_track) <= shaft_plate / 2,
       str("the shaft plate is routed ", [track, notch, cross_track], " mm deep for the link chain, the worm and the cross chain's sprocket, over half its ", shaft_plate, " mm"));
echo("CHECK", "width: shaft plate routed for the link chain, the worm and the cross chain's sprocket, at most half its thickness", [track, notch, cross_track], "<=", shaft_plate / 2, "mm ok");
assert(z_wheel[0] >= a2_start("chain"), str("the wheel reaches out of the column layer by ", a2_start("chain") - z_wheel[0], " mm"));
echo("CHECK", "width: the wheel beside the top link sprocket, within the column layer", z_wheel, ">=", a2_start("chain"), "ok");
worm_transfer = min(z_worm[0], z_cross[0]) - (a2_end("transfer") + width_clearance);
assert(worm_transfer >= 0, str("the worm or the cross chain's sprocket reaches the transfer layer by ", -worm_transfer, " mm"));
echo("CHECK", "width: the worm and the cross chain's sprocket over the pins' layer (free in the top band), clear of the transfer layer and its dogs, which the worm overlaps by", -worm_dogs, "mm in the side view", worm_transfer, ">=", 0, "mm ok");

// Information for the study.
echo("INFO", "coupler strand gaps", [for (p = coupler_pairs) p[1] - p[0]], "pitch diameters", [for (x = coupler_r) 2 * x]);
echo("INFO", "worm shaft at", worm_y, "mm; wheel at", wheel, "; lug 0's path in the front column reaches x", tray_x0[0] + lugs[0][0] + lug_length / 2);
echo("INFO", "free bands across the width: front", gap, "back", back_gap, "(", back_gap - gap, "beyond K-05 ), bottom", gap, "top", gap + tilt_allowance, "mm");
echo("INFO", "width (from the tray): coupler", z_coupler, "link chain", z_link, "wheel", z_wheel, "worm", z_worm, "cross chain sprocket", z_cross, "shaft plate from", a2_start("fixed"));
echo("INFO", "link chain: 05B-1,", link_sprocket_teeth, "teeth, pitch radius", link_r, "; worm wheel tip", wheel_tip_diameter, "worm tip", worm_tip_diameter, "; top transfer dogs reach x", top_ends[1][0] + dog_reach);
echo("INFO", "K2 attachments facing the corridor would stand", corridor + chain_half_width - attachment_face, "mm from C1's axis, the link chain's envelope", link_out, "(open point of the coupler study)");

// --- Drawing ---
module carcass() {
  difference() {
    translate([front_thickness, plinth_height]) square([carcass_depth, carcass_height]);
    translate([front_thickness - 1, bottom_y]) square([carcass_depth - back_allowance + 1, usable_height]);
  }
  translate([0, plinth_height]) square([front_thickness, carcass_height]);
}
module bands() {
  translate([usable_front_x, bottom_y]) square([gap, usable_height]);                     // front
  translate([back_tray_x, bottom_y]) square([usable_back_x - back_tray_x, usable_height]); // back
  translate([usable_front_x, bottom_y]) square([usable_depth, gap]);                       // bottom
  translate([usable_front_x, top_y - gap - tilt_allowance]) square([usable_depth, gap + tilt_allowance]); // top
}
module lug_paths() {
  for (lg = lugs) for (x0 = tray_x0)
    translate([x0 + lg[0] - lug_length / 2, support_y(0, lg)]) square([lug_length, support_y(places_per_column - 1, lg) - support_y(0, lg) + lug_thickness]);
  for (lg = [[lugs[0], 0], [lugs[1], places_per_column - 1]])
    translate([tray_x0[0] + lg[0][0] - lug_length / 2, support_y(lg[1], lg[0])])
      square([tray_x0[1] - tray_x0[0] + lug_length, lug_thickness]);
}
module loops() {
  for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)])
    layer(3, colour_chain) ring_stadium([cx, loop_bottom_y(lg)], [cx, loop_top_y(lg)], r, line_width * 2);
  for (c = [bottom_transfer_c, top_transfer_c]) {
    layer(3, colour_transfer) ring_stadium(c - [transfer_straight / 2, 0], c + [transfer_straight / 2, 0], transfer_radius, line_width * 2);
    for (e = [-1, 1]) layer(2.5, colour_dog_sweep) ring(c + [e * transfer_straight / 2, 0], dog_reach, 1);
  }
}
module drive() {
  for (k = [0 : 2]) { layer(5, colour_drive_proposed) ring(couplers[k], coupler_r[k], 2.5); layer(5, colour_drive_proposed) translate(couplers[k]) circle(shaft_radius, $fn = 24); }
  layer(5, colour_drive_proposed) ring_stadium(wheel, couplers[0], link_r, 2);
  layer(5, colour_drive) translate(wheel) circle(wheel_tip_diameter / 2, $fn = fn);
  layer(5, colour_drive) translate([wheel[0] - worm_length / 2, worm_y - worm_tip_diameter / 2]) square([worm_length, worm_tip_diameter]);
  layer(4.8, colour_drive_shaft) translate([usable_front_x, worm_y - drive_shaft_radius]) square([cross_chain_x - usable_front_x, 2 * drive_shaft_radius]);
  layer(5, colour_drive) translate([cross_chain_x - link_chain_width / 2, worm_y - link_out]) square([link_chain_width, 2 * link_out]);
}
module labels() {
  for (k = [0 : 2]) layer(7, "black") translate(couplers[k] + [coupler_r[k] + 4, -5]) text(["C1", "C3", "C2"][k], size = label_size);
  layer(7, "black") translate(wheel + [-34, 14]) text("W", size = label_size);
  layer(7, "black") translate([cross_chain_x - 70, worm_y + 24]) text("cross chain", size = label_size * 0.8);
}
module legend() {
  items = [[colour_chain, "column loops (08B), at rest"], [colour_transfer, "transfer loops (08B)"],
           [colour_dog_sweep, "sweep of the transfer dogs round the end sprockets"],
           [colour_lugpath, "lug paths (pins and transfer layers)"], [colour_band, "closing gaps of K-05 across the width (D-10)"],
           [colour_drive, "decided (ADR-0039): worm and wheel W, the cross chain's sprocket behind the back trays"],
           [colour_drive_shaft, "decided: the worm shaft along the depth"],
           [colour_drive_proposed, "proposed: couplers C1-C3, link chain (05B) from W to C1"]];
  x0 = -60;
  y0 = -legend_dx;   // under the floor line
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([x0, y0 - j * legend_row]) square([legend_swatch, legend_swatch]);
    layer(7, "black") translate([x0 + legend_row, y0 - j * legend_row + 4]) text(items[j][1], size = label_size);
  }
  layer(7, "black") translate([x0, top_y + plinth_height]) text("drive layout of one side strip, side view (ADR-0039)", size = label_size * 1.2);
}

layer(0, colour_carcass_side) carcass();
layer(1, colour_band) bands();
layer(1.5, colour_lugpath) lug_paths();
loops();
drive();
labels();
if (show_legend) legend();

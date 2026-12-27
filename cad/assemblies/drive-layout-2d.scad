// Drive layout of one side strip, side view (depth x height), at rest:
// where the column drive goes between the column loops, the transfer loops
// and the closing gaps (studies docs/02-design/drive-layout.md and
// docs/02-design/column-line.md; ADR-0039, ADR-0040).
// ADR-0039: the side's worm shaft runs along the depth in the strip's top
// band, and a chain across the width behind the back trays, on sprockets
// on the worm shafts, links the two sides.
// ADR-0040: couplers, 08B plate wheels between facing strands of two loops
// (C1 in the front column, C3 between the columns, C2 in the back column),
// tie the side's four loops, with a backing guide behind each strand at a
// mesh; an 05B link chain brings the wheel's torque down to C3.
// 2D model: the loops at rest, the lugs' paths as bands, the transfer
// dogs' sweep at the loops' ends. Checks run on every render and print
// CHECK / INFO lines; a failed check stops with ERROR.
//
// Seen from the tray, the strip's layers are (a2_layers_from_tray in
// parameters.scad): the gap, guards, the runner layer, the rail layer,
// the transfer loops, the pins, the column loops and the shaft plate. The
// width checks place the parts beside each coupler in that stack.
//
// Not drawn or checked here (later slices): the fixed parts that cross the
// column layer (transfer loop axles, shaft and guide supports; the top lug
// rail's standoffs are drawn and checked against the drive), the pin brackets, the transfer line, the handle and the
// selector.
//
// Traces to: SC-05, SC-06; F1, F4 of docs/02-design/mechanism.md; ADR-0022,
// ADR-0025, ADR-0026, ADR-0027, ADR-0028, ADR-0030, ADR-0031, ADR-0039, ADR-0040,
// ADR-0041;
// D-10; K-02, K-03, K-05; R-28, R-37, R-38; S-74, S-78, S-82, S-97, S-98.
//
// Estimates used (see cad/lib/parameters.scad): the drive layout section
// (coupler places, phase play, backing guide sizes, sprocket tips, worm and
// wheel sizes, the link sprockets, spacers, the cross chain's plane), part clearance, hub gap,
// chain and pin sizes, lug positions, the link chain's safety factor.
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/drive-layout-2d.png --projection=o \
//     --camera=0,0,0,0,0,0,2000 --viewall --autocenter --imgsize=1100,1500 \
//     --colorscheme=Tomorrow cad/assemblies/drive-layout-2d.scad
// Checks only: openscad --hardwarnings -o build/drive-layout-2d.echo cad/assemblies/drive-layout-2d.scad
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the output.
// Breaking runs (each must stop with ERROR):
//   -D 'coupler_teeth=[12, 36, 13]'   (C1 leaves the strands too far for its guides to press them in)
//   -D 'coupler_teeth=[13, 38, 13]'   (C3 pushes the strands too far)
//   -D 'coupler_y=[653, 472.15, 649.95]'  (C1 off its height in phase)
//   -D 'coupler_y=[700, 472.15, 649.95]'  (C1 off the straight strands)
//   -D 'coupler_y=[649.95, 240, 649.95]'  (C3 off the straight strands)
//   -D 'backing_width=8'              (a backing guide wider than the chain's inner width)
//   -D 'worm_diameter=40'             (the larger worm meets the link chain over its wheel)
//   -D 'coupler_link_teeth=50'        (the link chain's sprocket on C3 reaches the loops' plates)
//   -D 'coupler_link_gap=0.2'         (the worm meets the link chain over its wheel)
//   -D 'coupler_link_gap=3.5'         (the link chain's track goes over half the shaft plate)
//   -D 'cross_chain_x=540'            (the cross chain reaches the top transfer's dogs, ahead of K-05's gap)
//   -D 'cross_chain_x=556'            (the cross chain reaches the back allowance)
//   -D 'link_chain_safety=6'          (the 05B-1 link chain is too weak for that factor)
//   -D 'standoff_tab_min=30'          (a flat-bar standoff root tab beside the link chain is too narrow)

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
p = chain_pitch;
loop_reach = max(chain_half_width, pin_radius);    // what a column loop sweeps beyond its pitch line
function pitch_d(teeth, q = chain_pitch) = q / sin(180 / teeth);
// Strands, x: front loops lie in front of their loaded strand, back loops behind it.
f0r = front_strand_x(lugs[0]);
f1f = front_loop_cx(lugs[1]) - r; f1r = front_strand_x(lugs[1]);
b0f = back_strand_x(lugs[0]);     b0r = back_loop_cx(lugs[0]) + r;
b1f = back_strand_x(lugs[1]);
// Roller (joint) heights on a strand near y, the chain moved d along its
// path: pins sit at the centres of links, every `pitch` along the chain
// from s = 0, so the joints lie half a link off (kinematics.scad, pin_on).
function strand_joints(f, xs, y, d = 0) = [for (j = [0 : pins_per_loop * links_per_pitch - 1])
  let (q = f(j * p + p / 2 + d)) if (abs(q[0] - xs) < 0.01 && abs(q[1] - y) <= p) q[1]];
function fold(v) = let (m = v - floor(v / p) * p) m > p / 2 ? m - p : m;
// Couplers: [left strand x, right strand x, lug of the left loop, lug of the right loop, name,
//            left loop's point function, right loop's point function]
coupler_pairs = [[f0r, f1f, lugs[0], lugs[1], "C1, front column",
                  function (s) front_loop_point(s, lugs[0]), function (s) front_loop_point(s, lugs[1])],
                 [f1r, b0f, lugs[1], lugs[0], "C3, between the columns",
                  function (s) front_loop_point(s, lugs[1]), function (s) back_loop_point(s, lugs[0])],
                 [b0r, b1f, lugs[0], lugs[1], "C2, back column",
                  function (s) back_loop_point(s, lugs[0]), function (s) back_loop_point(s, lugs[1])]];
coupler_names = ["C1", "C3", "C2"];
nc = len(coupler_pairs);
couplers = [for (k = [0 : nc - 1]) [(coupler_pairs[k][0] + coupler_pairs[k][1]) / 2, coupler_y[k]]];
coupler_r = [for (k = [0 : nc - 1]) pitch_d(coupler_teeth[k]) / 2];
cd = couplers[driven_coupler];
column_sprockets = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) for (y = [loop_bottom_y(lg), loop_top_y(lg)]) [cx, y]];
wrap_top = max([for (lg = lugs) loop_top_y(lg) + r + loop_reach]);
// The transfer dogs sweep round the loops' end sprockets.
dog_reach = transfer_radius + dog_height + dog_length / 2;
top_ends = [top_transfer_c - [transfer_straight / 2, 0], top_transfer_c + [transfer_straight / 2, 0]];
// Lugs: a tray stands fork_play behind the front column's line, fork_play in front of the back column's.
tray_x0 = [front_column_x + fork_play, back_column_x - fork_play];
back_tray_x = tray_x0[1] + tray_depth;
lug_top = max([for (lg = lugs) support_y(places_per_column - 1, lg) + lug_thickness]);

// --- Worm, wheel and link chain: the wheel above C3 ---
link_r = link_chain_pitch / (2 * sin(180 / link_sprocket_teeth));
link_out = link_r + link_chain_half_height;
link_r_low = link_chain_pitch / (2 * sin(180 / coupler_link_teeth));   // the link chain's sprocket on C3
link_out_low = link_r_low + link_chain_half_height;
worm_y = top_y - part_clearance - max(worm_tip_diameter / 2, link_out);   // the worm shaft, along the depth, in the top band; it also carries the cross chain's sprocket
wheel = [cd[0], worm_y - worm_centre_distance];

// --- Width (plan view), from the tray side (a2_start / a2_end) ---
z_roller = a2_start("chain") + chain_pin_length / 2;            // the clips face the carcass side
z_coupler = [z_roller - coupler_width / 2, z_roller + coupler_width / 2];
z_backing = [z_roller - backing_width / 2, z_roller + backing_width / 2];
// The link sprocket is fixed to C3 on the carcass side (the lugs sweep the
// pins' layer on the tray side), a spacer between them. The worm
// sits as near the tray as the transfer layer lets it, so the link chain
// wrapping the top of the wheel's link sprocket passes under it; the wheel
// is in the worm's plane, on the tray side of its link sprocket.
z_link = [z_coupler[1] + coupler_link_gap, z_coupler[1] + coupler_link_gap + link_chain_width];
z_worm_axis = a2_end("transfer") + width_clearance + worm_tip_diameter / 2;
z_worm = [z_worm_axis - worm_tip_diameter / 2, z_worm_axis + worm_tip_diameter / 2];
z_wheel = [z_worm_axis - worm_wheel_width / 2, z_worm_axis + worm_wheel_width / 2];
z_cross = [z_worm_axis - link_out, z_worm_axis + link_out];   // the cross chain's sprocket on the worm shaft

// --- Checks ---
function dist(a, b) = norm(a - b);
function nearest_sprocket(c) = min([for (s = column_sprockets) dist(c, s) - r - loop_reach]);

// Couplers: mesh both facing strands, pushing them only a little out of
// line (push > 0); where the strand gap is wider than the pitch diameter
// (push < 0), the backing guides close it, pressing the strands in onto
// the teeth.
for (k = [0 : nc - 1]) let (gp = coupler_pairs[k][1] - coupler_pairs[k][0], push = (2 * coupler_r[k] - gp) / 2) {
  assert(push <= coupler_push_max && -push <= coupler_press_max,
         str("coupler ", coupler_pairs[k][4], ": pitch diameter ", 2 * coupler_r[k], " against a strand gap of ", gp,
             " moves each strand ", push, " mm out of line (push over ", coupler_push_max, " or press-in over ", coupler_press_max, ")"));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], ", ", coupler_teeth[k], " teeth: each strand pushed out (+) or pressed in by its guides (-) by"), push, "within", [-coupler_press_max, coupler_push_max], "mm ok");
}
for (k = [0 : nc - 1]) let (y = coupler_y[k], la = coupler_pairs[k][2], lb = coupler_pairs[k][3],
                       lo = max(loop_bottom_y(la), loop_bottom_y(lb)) + max(mesh_half, backing_length / 2),
                       hi = min(loop_top_y(la), loop_top_y(lb)) - max(mesh_half, backing_length / 2)) {
  assert(y >= lo && y <= hi, str("coupler ", coupler_pairs[k][4], " at ", y, " is off the straight strands ", [lo, hi]));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], " and its guides on the straight strands of both loops"), y, "within", [lo, hi], "ok");
}
for (k = [0 : nc - 1]) let (g = nearest_sprocket(couplers[k]) - coupler_r[k] - sprocket_tip) {
  assert(g >= part_clearance, str("coupler ", coupler_pairs[k][4], " comes ", g, " mm from a column sprocket's chain"));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], " clear of the column sprockets"), g, ">=", part_clearance, "ok");
}
// Phase: a coupler meshes its two strands mirrored through its centre: as
// it turns, its seat at one tangent moves down as much as the one at the
// other moves up, so a roller at y_c + h on one strand needs a roller at
// y_c - h on the other, half a link more with an odd tooth count. The
// misfit, a + b - 2 y_c (less p/2 if odd), folded to one link, stays the
// same as the loops run (checked with the chains moved 3 mm) and depends on
// the coupler's height: moving a coupler by up to a quarter link puts it in
// phase (its height is set so in parameters.scad).
function phase_misfit(k, d = 0) = let (y = coupler_y[k],
  a = strand_joints(coupler_pairs[k][5], coupler_pairs[k][0], y, d)[0],
  b = strand_joints(coupler_pairs[k][6], coupler_pairs[k][1], y, d)[0])
  fold(a + b - 2 * y - (coupler_teeth[k] % 2 == 1 ? p / 2 : 0));
coupler_phase = [for (k = [0 : nc - 1]) phase_misfit(k)];
phase_height = [for (k = [0 : nc - 1]) coupler_y[k] + coupler_phase[k] / 2];   // the nearest height in phase
for (k = [0 : nc - 1]) {
  assert(abs(coupler_phase[k]) <= coupler_phase_max,
         str("coupler ", coupler_pairs[k][4], ": the strands' rollers are ", coupler_phase[k], " mm out of phase; set it at y ", phase_height[k]));
  assert(abs(fold(phase_misfit(k, 3) - coupler_phase[k])) < 1e-6, str("coupler ", coupler_pairs[k][4], ": the phase measure changes as the chains run"));
  echo("CHECK", str("coupler ", coupler_pairs[k][4], " in phase with the rollers of both strands, the same with the chains moved 3 mm"), coupler_phase[k], "within +-", coupler_phase_max, "mm ok");
}

// Backing guides: inside each loop, behind its strand at the coupler, the
// rollers rolling on them; between the inner plates, so whichever way the
// one-sided K2 attachments face (outer plates, tray side), neither the
// coupler's teeth nor the guide meets them; past the plates' edges, so the
// guide's mount reaches the shaft plate without crossing the chain.
assert(coupler_width <= chain_inner_width && backing_width < chain_inner_width,
       str("a coupler (", coupler_width, ") or a backing guide (", backing_width, ") is not within the chain's inner width ", chain_inner_width));
echo("CHECK", "coupler teeth and backing guides within the chain's inner width (clear of the outer plates and their attachments)", [coupler_width, backing_width], "<", chain_inner_width, "mm ok");
guide_past_plates = roller_radius + backing_depth - (chain_half_width + width_clearance);
assert(guide_past_plates >= 0, str("a backing guide ends ", -guide_past_plates, " mm inside the plates' edges"));
echo("CHECK", "backing guide reaches past the plates' edges to its mount", roller_radius + backing_depth, ">=", chain_half_width + width_clearance, "mm ok");
// No loop has guides facing each other: each loop's guides stand at
// different heights (f1 at C1 and C3, b0 at C3 and C2).
guide_room = 2 * r - (roller_radius + backing_depth) - chain_half_width;
assert(guide_room >= part_clearance, str("a backing guide would leave ", guide_room, " mm to its loop's other strand"));
echo("CHECK", "backing guide inside its loop, clear of the plates of the loop's other strand", guide_room, ">=", part_clearance, "mm ok");

// The worm and the wheel in the top band, above the column loops and the lugs.
worm_gap = worm_y - worm_tip_diameter / 2 - wrap_top;
assert(worm_gap >= part_clearance, str("the worm comes ", worm_gap, " mm above the column loops' tops"));
echo("CHECK", "worm in the top band, over the column loops", worm_gap, ">=", part_clearance, "mm ok");
worm_over_lugs = worm_y - worm_tip_diameter / 2 - lug_top;
assert(worm_over_lugs >= part_clearance, str("the worm comes ", worm_over_lugs, " mm above the highest lug"));
echo("CHECK", "worm over the highest lug (pins' layer)", worm_over_lugs, ">=", part_clearance, "mm ok");
// In the side view the worm and the wheel stand over the top transfer
// loop; only the width keeps them apart (the width checks below).
wheel_gap = nearest_sprocket(wheel) - wheel_tip_diameter / 2;
assert(wheel_gap >= part_clearance, str("the worm wheel comes ", wheel_gap, " mm from a column sprocket's chain"));
echo("CHECK", "worm wheel clear of the column sprockets", wheel_gap, ">=", part_clearance, "mm ok");
top_gap = top_y - (worm_y + max(worm_tip_diameter / 2, link_out));
assert(top_gap >= part_clearance, str("the worm or the cross chain's sprocket comes ", top_gap, " mm from the carcass top"));
echo("CHECK", "worm and cross chain sprocket under the carcass top", top_gap, ">=", part_clearance, "mm ok");

// The link chain from the wheel down to C3, in the middle between the
// columns, where only the column layer is free.
corridor = min(cd[0] - (coupler_pairs[driven_coupler][0] + chain_half_width), (coupler_pairs[driven_coupler][1] - chain_half_width) - cd[0]);
link_gap = corridor - max(link_out, link_out_low);
assert(link_gap >= part_clearance, str("the link chain comes ", link_gap, " mm from the loops' plates"));
echo("CHECK", "link chain from the wheel to C3, on its", coupler_link_teeth, "tooth sprocket, between the loops' plates", link_gap, ">=", part_clearance, "mm ok");
// The link chain carries a side's whole column torque in the worst case (a lopsided load).
link_pull = column_wheel_torque / (link_r * cos(180 / link_sprocket_teeth));   // the peak, at the 9-tooth sprocket's least effective radius (chordal action)
assert(link_pull * link_chain_safety <= link_chain_breaking, str("the link chain pulls ", link_pull, " N, over its breaking load over ", link_chain_safety));
echo("CHECK", "link chain peak pull (chordal action), the whole column torque on one side, against the 05B-1 breaking load over the safety factor", link_pull, "<=", link_chain_breaking / link_chain_safety, "N ok");
// The link chain wraps the top of its sprocket on the wheel's shaft, under
// the worm: across the width they overlap, so in the side view the worm's
// section at the link chain's tray edge must clear the chain.
worm_at_link = let (dz = z_link[0] - z_worm_axis) dz >= worm_tip_diameter / 2 ? 0 : sqrt(pow(worm_tip_diameter / 2, 2) - dz * dz);
worm_link = worm_centre_distance - link_out - worm_at_link;
assert(worm_link >= drive_side_clearance, str("the worm comes ", worm_link, " mm from the link chain over its wheel"));
echo("CHECK", "worm over the link chain that wraps the wheel's link sprocket (side view, where they overlap across the width)", worm_link, ">=", drive_side_clearance, "mm ok");

// The top lug rail's standoffs (ADR-0028, kinematics.scad rail_posts) cross
// the column layer to the shaft plate. The link chain to C3 passes the flat
// bar's root: the bar keeps its full width on the tray side of the link
// chain's layer, and its root splits into two tabs either side of the
// chain, each at least standoff_tab_min wide; the tabs may grow deeper in
// the column layer, where no lug passes, to keep the bar's root stiffness.
flat_bar = rail_posts[1];
fb_y = flat_bar[0][1] + flat_bar[1][1] / 2;
function link_half_at(y) = link_out_low + (link_out - link_out_low) * (y - cd[1]) / (wheel[1] - cd[1]);
fb_tabs = [[flat_bar[0][0], cd[0] - link_half_at(fb_y) - part_clearance],
           [cd[0] + link_half_at(fb_y) + part_clearance, flat_bar[0][0] + flat_bar[1][0]]];
fb_tab_widths = [for (t = fb_tabs) t[1] - t[0]];
assert(min(fb_tab_widths) >= standoff_tab_min, str("the flat-bar standoff's root tabs either side of the link chain are only ", fb_tab_widths, " mm wide"));
echo("CHECK", "the top lug rail's flat-bar standoff: its root split either side of the link chain into tabs", fb_tab_widths, ">=", standoff_tab_min, "mm ok");
fb_tab_depth = flat_bar[1][1] * pow(flat_bar[1][0] / (fb_tab_widths[0] + fb_tab_widths[1]), 1 / 3);
z_fb_full = z_link[0] - width_clearance;   // the bar keeps its full width up to here
// Couplers and the wheel against both standoffs in the side view.
function rect_gap(rc, c, rad) = let (dx = max(rc[0][0] - c[0], 0, c[0] - (rc[0][0] + rc[1][0])), dy = max(rc[0][1] - c[1], 0, c[1] - (rc[0][1] + rc[1][1]))) norm([dx, dy]) - rad;
post_gap = min([for (rc = rail_posts) for (q = concat([for (k = [0 : nc - 1]) [couplers[k], coupler_r[k] + sprocket_tip]], [[wheel, wheel_tip_diameter / 2]])) rect_gap(rc, q[0], q[1])]);
assert(post_gap >= part_clearance, str("a coupler or the wheel comes ", post_gap, " mm from a top lug rail standoff"));
echo("CHECK", "couplers and wheel clear of the top lug rail's standoffs (side view)", post_gap, ">=", part_clearance, "mm ok");

// The cross chain behind the back trays.
cross_back = (cross_chain_x - link_chain_width / 2) - (b1f + 2 * r + loop_reach);
assert(cross_back >= part_clearance, str("the cross chain comes ", cross_back, " mm from the back loop"));
echo("CHECK", "cross chain behind the back loop", cross_back, ">=", part_clearance, "mm ok");
cross_dogs = (cross_chain_x - link_chain_width / 2) - (top_ends[1][0] + dog_reach);
assert(cross_dogs >= part_clearance, str("the cross chain comes ", cross_dogs, " mm from the top transfer's dogs"));
echo("CHECK", "cross chain behind the top transfer loop's dog sweep (every layer: it crosses the width; its sprocket, from z", z_cross[0], ", stands", z_cross[0] - a2_end("transfer"), "mm off the transfer layer, inside the width clearance, safe only for this)", cross_dogs, ">=", part_clearance, "mm ok");
cross_k05 = (cross_chain_x - link_chain_width / 2) - back_tray_x;
assert(cross_k05 >= gap, str("K-05: the cross chain passes ", cross_k05, " mm behind the trays"));
echo("CHECK", "cross chain behind the back trays (K-05, D-10)", cross_k05, ">=", gap, "mm ok");
cross_end = usable_back_x - (cross_chain_x + link_chain_width / 2);
assert(cross_end >= 0, "the cross chain reaches the back allowance");
echo("CHECK", "cross chain in front of the back allowance", cross_end, ">=", 0, "mm ok");

// Width: the parts beside each coupler and wheel, and the shaft plate's tracks.
track = z_link[1] + hub_gap - a2_start("fixed");
notch = z_worm[1] + hub_gap - a2_start("fixed");
cross_track = z_cross[1] + hub_gap - a2_start("fixed");
assert(max(track, notch, cross_track) <= shaft_plate / 2,
       str("the shaft plate is routed ", [track, notch, cross_track], " mm deep for the link chain, the worm and the cross chain's sprocket, over half its ", shaft_plate, " mm"));
echo("CHECK", "width: shaft plate routed for the link chain, the worm and the cross chain's sprocket (a negative depth needs no track), at most half its thickness", [track, notch, cross_track], "<=", shaft_plate / 2, "mm ok");
wheel_spacer = z_link[0] - z_wheel[1];
assert(wheel_spacer >= hub_gap && z_wheel[0] >= a2_end("pins"),
       str("the wheel (", z_wheel, ") overlaps its link sprocket (from ", z_link[0], ") or reaches the pins' layer (to ", a2_end("pins"), ")"));
echo("CHECK", "width: the wheel between the pins' layer and its link sprocket; the spacer", [z_wheel[0], wheel_spacer], ">=", [a2_end("pins"), hub_gap], "mm ok");
// The worm is set at the transfer layer's width clearance by construction
// (z_worm_axis): its place, not a check.
echo("INFO", "width: the worm over the pins' layer (free in the top band), set", z_worm[0] - a2_end("transfer"), "mm off the transfer layer and its dogs (the width clearance)");

// Information for the study.
c3_strand_force = max([for (c = [0, 1]) sum_widths([for (k = [0, 1]) (column_rising * loaded_share[c][k] + loop_friction) / pow(coupler_mesh, loop_meshes[c][k] - 1)])]);
echo("INFO", "coupler strand gaps", [for (q = coupler_pairs) q[1] - q[0]], "pitch diameters", [for (x = coupler_r) 2 * x], "; phase misfit", coupler_phase, "mm; heights in phase", phase_height);
echo("INFO", "worm shaft at", worm_y, "mm; wheel at", wheel, "; couplers at", couplers, "; the wheel turns", wheel_turns_per_step, "times a step", "; lug 0's path in the front column reaches x", tray_x0[0] + lugs[0][0] + lug_length / 2);
echo("INFO", "free bands across the width: front", gap, "back", back_gap, "(", back_gap - gap, "beyond K-05 ), bottom", gap, "top", gap + tilt_allowance, "mm");
echo("INFO", "width (from the tray): roller plane", z_roller, "coupler", z_coupler, "backing guide", z_backing, "link chain", z_link, "wheel", z_wheel, "worm", z_worm, "cross chain sprocket", z_cross, "shaft plate from", a2_start("fixed"));
echo("INFO", "flat-bar standoff: full width", flat_bar[1][0], "mm up to z", z_fb_full, "; root tabs", fb_tabs, "need a depth of", fb_tab_depth, "mm in the column layer for the full bar's root stiffness (shaft plate slice)");
echo("INFO", "link chain: 05B-1,", link_sprocket_teeth, "teeth, pitch radius", link_r, "; worm wheel tip", wheel_tip_diameter, "worm tip", worm_tip_diameter, "; top transfer dogs reach x", top_ends[1][0] + dog_reach);
echo("INFO", "column line: wheel torque", column_wheel_torque / 1000, "N m, equivalent efficiency", column_drive_efficiency, "(link chain", link_chain_efficiency, ", each mesh", coupler_mesh, "=", coupler_mesh_efficiency, "x backing", 1 - backing_friction * mesh_separation, "); the strand C3 pulls toward the rising column carries up to", c3_strand_force, "N and pushes its guide with up to", mesh_separation * c3_strand_force, "N");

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
module belt(c1, r1, c2, r2, w) {
  difference() {
    hull() { translate(c1) circle(r1 + w / 2, $fn = fn); translate(c2) circle(r2 + w / 2, $fn = fn); }
    hull() { translate(c1) circle(r1 - w / 2, $fn = fn); translate(c2) circle(r2 - w / 2, $fn = fn); }
  }
}
module drive() {
  for (k = [0 : nc - 1]) {
    layer(5, colour_column_line) ring(couplers[k], coupler_r[k], 2.5);
    layer(5, colour_column_line) translate(couplers[k]) circle(shaft_radius, $fn = 24);
    // the backing guides, inside each loop behind its strand
    for (side = [[coupler_pairs[k][0], -1], [coupler_pairs[k][1], 1]])
      layer(5, colour_backing) translate([side[0] + side[1] * roller_radius + (side[1] < 0 ? -backing_depth : 0), coupler_y[k] - backing_length / 2])
        square([backing_depth, backing_length]);
  }
  layer(5, colour_column_line) belt(wheel, link_r, cd, link_r_low, 2);
  layer(5, colour_drive) translate(wheel) circle(wheel_tip_diameter / 2, $fn = fn);
  layer(5, colour_drive) translate([wheel[0] - worm_length / 2, worm_y - worm_tip_diameter / 2]) square([worm_length, worm_tip_diameter]);
  layer(4.8, colour_drive_shaft) translate([usable_front_x, worm_y - drive_shaft_radius]) square([cross_chain_x - usable_front_x, 2 * drive_shaft_radius]);
  layer(5, colour_drive) translate([cross_chain_x - link_chain_width / 2, worm_y - link_out]) square([link_chain_width, 2 * link_out]);
  // the top lug rail's standoffs: the post, and the flat bar's root tabs
  layer(4.5, colour_rail) translate(rail_posts[0][0]) square(rail_posts[0][1]);
  for (t = fb_tabs) layer(4.5, colour_rail) translate([t[0], flat_bar[0][1]]) square([t[1] - t[0], flat_bar[1][1]]);
}
module labels() {
  for (k = [0 : nc - 1]) layer(7, "black") translate(couplers[k] + [-10, -coupler_r[k] - 20]) text(coupler_names[k], size = label_size);
  layer(7, "black") translate(wheel + [-wheel_tip_diameter / 2 - 22, -6]) text("W", size = label_size);
  layer(7, "black") translate([cross_chain_x - 70, worm_y + 24]) text("cross chain", size = label_size * 0.8);
}
module legend() {
  items = [[colour_chain, "column loops (08B), at rest"], [colour_transfer, "transfer loops (08B)"],
           [colour_dog_sweep, "sweep of the transfer dogs round the end sprockets"],
           [colour_lugpath, "lug paths (pins and transfer layers)"], [colour_band, "closing gaps of K-05 across the width (D-10)"],
           [colour_drive, "worm and wheel W; the cross chain's sprocket behind the back trays (ADR-0039)"],
           [colour_drive_shaft, "the worm shaft along the depth"],
           [colour_column_line, "couplers C1, C3, C2 and the link chain (05B) from W to C3 (ADR-0040)"],
           [colour_backing, "backing guides behind the strands at the couplers (ADR-0040)"],
           [colour_rail, "the top lug rail's standoffs: post, flat bar's root tabs either side of the link chain (ADR-0028, ADR-0040)"]];
  x0 = -60;
  y0 = -legend_dx;   // under the floor line
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([x0, y0 - j * legend_row]) square([legend_swatch, legend_swatch]);
    layer(7, "black") translate([x0 + legend_row, y0 - j * legend_row + 4]) text(items[j][1], size = label_size);
  }
  layer(7, "black") translate([x0, top_y + plinth_height]) text("drive layout of one side strip, side view (ADR-0039, ADR-0040)", size = label_size * 1.2);
}

layer(0, colour_carcass_side) carcass();
layer(1, colour_band) bands();
layer(1.5, colour_lugpath) lug_paths();
loops();
drive();
labels();
if (show_legend) legend();

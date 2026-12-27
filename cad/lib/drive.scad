// Geometry of the drive in one side strip (ADR-0039, ADR-0040): the column
// loops' strands, the couplers, the column sprockets, the worm, the wheel
// and the link chain, in the side view (x along the depth, y up) and
// across the width (z from the tray). Shared by drive-layout-2d.scad, which
// checks the layout, and the shaft plate's part model, which carries it.
//
// Traces to: ADR-0039, ADR-0040, ADR-0041, ADR-0042.

include <kinematics.scad>   // includes parameters.scad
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

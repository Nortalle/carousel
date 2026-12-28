// Shaft plate, P-14, and the column line's mountings (ADR-0042): one plate
// of 6 mm EN AW-6082-T6 aluminium per side (H-16), screwed flat against the
// carcass side and standing on the carcass bottom. The CNC router cuts its
// outline, pockets and track and engraves a mark at each small hole, which
// is drilled on the drill press and tapped by hand. It carries, per side:
//   - the eight idlers of the four column loops and the couplers C1 and
//     C2, each on a 6000-2RS bearing (H-18) round a steel sleeve (H-29) on
//     a DIN 7984 low-head M8 screw (H-17, H-24), whose 5 mm head stays out
//     of the pins' layer that the lugs sweep: the top idlers screwed into
//     the plate through a spacer disc (P-17), the bottom ones on tension
//     blocks (P-16) that slide down their slots to tension the loops, C1
//     and C2 on coupler blocks (P-15) that slide along the strands to
//     re-phase them (column-line.md G4); four M8 clamp screws hold each
//     block;
//   - the coupler C3, on two 6000-2RS bearings and an ISO 7379 shoulder
//     screw (H-21) that stands on a core of full plate left inside the
//     link chain's track and is held at both ends: in the plate and in a
//     bridge (P-18) on two spacer sleeves (H-20) and M8 x 30 screws (H-26);
//   - the six backing guides: a lip (P-19) of 30 x 6 mm bright flat bar
//     (H-28) on a pad (P-20) of 20 x 10 mm bright flat bar (H-19), the pad
//     located in a pocket, the lip centred by countersunk screws (H-23);
//   - reliefs routed under each column loop's path (over the tension
//     travel) and under the block stubs' ends, the link chain's track, and
//     the 3.5 x 20 wood screws (H-08) into the carcass side.
// DIN 988 shims 10 x 14 (H-22) set each bearing near the roller plane. The
// wheel's axle, the worm's bearings, the transfer line (ADR-0043,
// cad/lib/transfer.scad) and the top lug rail's standoffs come in their own slices: the model draws their zones
// and keeps every hole of this slice out of them.
//
// Coordinates: x along the depth from the carcass front, y up from the
// floor, as the side view; z across the width from the tray (drive.scad).
// The plate's face toward the tray is at z = a2_end("chain").
//
// Traces to: P-14 to P-20, H-08, H-16 to H-29; F1, F4; SC-05, SC-06,
// SC-09, SC-17, SC-21, SC-28, SC-42, SC-44; ADR-0039, ADR-0040, ADR-0041,
// ADR-0042; K-07, K-08, K-11, K-15; R-37, R-38, R-39; S-99.
//
// Estimates used (see cad/lib/parameters.scad): load factor, yield margin,
// chain pretension and wear limit, the screws' preload and slip factor, the
// thread strength, edge distances, the reliefs and pockets, the grid of the
// carcass screws, the zones kept for later slices.
//
// Breaking runs (each must stop with ERROR):
//   -D 'stub_block_width=34'        (a stub block reaches the chain's plates)
//   -D 'tension_travel=40'          (a tension block's screw heads reach its sprocket at the end of its travel)
//   -D 'tension_travel=5'           (the tension travel falls short of the chain's wear limit)
//   -D 'clamp_preload=1500'         (a tension block slips on the plate)
//   -D 'clamp_preload=8000'         (a top idler's stub strips its thread in the plate)
//   -D 'chain_pretension=400'       (a top idler's stub bends past its limit)
//   -D 'bridge_span=120'            (C3's bridge sleeves reach the track)
//   -D 'bridge_spacer=10'           (a bridge screw comes through the plate)
//   -D 'backing_depth=40'           (a guide's lip reaches its loop's other strand)
//   -D 'guide_pad_offset=4'         (a guide's pad reaches the chain's plates)
//   -D 'shaft_plate=5.5'            (the track's floor too thin)
//   -D 'stub_screw_head=[13, 8]'    (a stub's bearing pushed too far off the roller plane)
//   -D 'block_screws_tension=[40, 58, 76, 94]'  (a clamp screw's head reaches its sprocket's teeth)
//   -D 'carcass_screw_length=25'    (the carcass screws reach the side's outer face)
//   -D 'backing_length=30'          (a re-phased coupler's mesh runs off its guide)
//
// Render: scripts/render-parts.sh (build/parts/shaft-plate.png and the
// cut, mark and pocket DXF files of P-14 to P-18).

include <../lib/transfer.scad>   // includes drive.scad, kinematics.scad and parameters.scad
include <../lib/colours.scad>

part = "assembly";   // "assembly" (side view, coloured), "plate", "coupler-block", "tension-block", "disc", "bridge" (each with op), "relief", "track", "pads" (pockets by depth)
op = "cut";          // with a flat part: "cut" (outline and routed slots) or "mark" (a 1 mm circle engraved at each hole, drilled on the drill press)
fn = 48;
label_size = 12;

// --- The plate ---
plate_x = [usable_front_x + plate_margin, usable_front_x + usable_depth - plate_margin];
plate_y = [bottom_y, top_y - plate_margin];   // it stands on the carcass bottom
plate_size = [plate_x[1] - plate_x[0], plate_y[1] - plate_y[0]];
plate_mass = plate_size[0] * plate_size[1] * shaft_plate * aluminium_density;
z_face = a2_end("chain");
track_floor = shaft_plate - (z_link[1] - z_face + hub_gap);   // what the link chain's track leaves of the plate

// --- The column loops: [x of the sprockets, bottom y (new chain), top y] ---
loops = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) [cx, loop_bottom_y(lg), loop_top_y(lg)]];
free_half = r - chain_half_width - part_clearance;   // half-width free inside a loop, or between two facing strands, in the side view
tip_r = r + sprocket_tip;                            // a 13-tooth sprocket's tips

// --- Loads, N (the worst lug share) ---
// A loop reached through C1 or C2 (lug 0 front, lug 1 back) needs its trays'
// share and its losses: strand_max. A free coupler balances in torque, so its
// two strands pull it the same way, the delivering one by a mesh's loss more.
// The pull from C3 to C1 or C2 runs round the bottom idler of the loop that
// links them (lug 1 front, lug 0 back); every tension block is made for it.
strand_max = column_rising * max(loaded_share[0][0], loaded_share[1][1]) + loop_friction;
top_idler_load = 2 * (strand_max + chain_pretension);                     // both strands over it (an upper bound)
coupler_load = strand_max * (1 + 1 / coupler_mesh);                        // C1 or C2; the strands' separating forces push opposite ways
bottom_idler_load = 2 * (strand_max / coupler_mesh + chain_pretension);    // the linked loops' bottom idlers
bottom_idler_plain = 2 * (chain_pretension + loop_friction);               // the other loops'
link_pull_peak = column_wheel_torque / (link_r * cos(180 / link_sprocket_teeth));
c3_load = link_pull_peak + coupler_load;   // an upper bound: the link chain's pull and the strands' are added, though they oppose

// --- The stubs of the idlers, C1 and C2: head, bearing, shims, seat ---
// The head's tray-side face stays out of the pins' layer; the bearing sits
// as near the roller plane as that allows, its offset taken by the sprocket.
seat = z_face - shaft_plate;                                  // a block's or a disc's face toward the tray
bearing_face = max(z_roller - stub_bearing[2] / 2, a2_start("chain") + stub_screw_head[1]);
bearing_centre = bearing_face + stub_bearing[2] / 2;
shim_stack = seat - (bearing_face + stub_bearing[2]);         // DIN 988 shims between the inner ring and the seat
function shim_set(t, i = 0) = t < 0.05 || i >= len(shim_sizes) ? [] :
  shim_sizes[i] <= t + 1e-6 ? concat([shim_sizes[i]], shim_set(t - shim_sizes[i], i)) : shim_set(t, i + 1);
head_to_seat = seat - bearing_face;                           // the screw's length to the seat
function screw_for(room) = max([for (l = stub_screw_lengths) if (l <= room + 1e-6) l]);
stub_screw_block = screw_for(head_to_seat + shaft_plate + loop_relief - 0.5);           // its end may enter the relief under the block
stub_screw_disc = screw_for(head_to_seat + shaft_plate + shaft_plate - c3_thread_gap);  // its end short of the plate's back face
engaged_block = min(stub_screw_block - head_to_seat, shaft_plate);
engaged_disc = stub_screw_disc - head_to_seat - shaft_plate;
stub_w = PI * pow(stub_screw_core, 3) / 32;
function stub_stress(f) = load_factor * f * (seat - bearing_centre) / stub_w;   // bending at the seat, on the screw's core alone
allowed_stub = stub_screw_yield / yield_safety;
function thread_capacity(d, engaged) = 0.5 * PI * d * engaged * thread_strength;   // the aluminium's thread shears over half its engaged area
seat_pressure = clamp_preload / (PI / 4 * (pow(shim[1], 2) - pow(shim[0], 2)));

// --- Blocks: [stub centre at mid-travel, direction along the block (+1 up, -1 down), length, screw offsets, travel either way, name, load] ---
couplers_on_blocks = [0, 2];   // C1 and C2 (C3, the driven coupler, is on its bridge)
coupler_blocks = [for (k = couplers_on_blocks) [couplers[k], -1, coupler_block_length, block_screws_coupler, phase_travel, coupler_names[k], coupler_load]];
tension_blocks = [for (l = loops) [[l[0], l[1] - tension_travel / 2], 1, tension_block_length, block_screws_tension, tension_travel / 2, "tension", bottom_idler_load]];
blocks = concat(coupler_blocks, tension_blocks);
discs = [for (l = loops) [l[0], l[2]]];   // the top idlers
idlers = concat([for (l = loops) [l[0], l[1]]], discs);
// A block's outline: round about its stub, then straight along its direction.
module block_shape(b, grow = 0) {
  c = b[0]; dir = b[1]; len = b[2] - stub_block_width / 2;
  hull() {
    translate(c) circle(stub_block_width / 2 + grow, $fn = fn);
    translate(c + [-stub_block_width / 2 - grow, dir > 0 ? 0 : -len - grow]) square([stub_block_width + 2 * grow, len + grow]);
  }
}
function block_far_end(b) = b[0][1] + b[1] * (b[2] - stub_block_width / 2);
function block_screw(b, i) = b[0] + [0, b[1] * b[3][i]];
longest_loop = max([for (l = loops) 2 * (l[2] - l[1]) + 2 * PI * r]);

// --- Guides: [strand x, side into its loop (-1 or +1), y, coupler] ---
guides = [for (k = [0 : nc - 1]) each [[coupler_pairs[k][0], -1, coupler_y[k], coupler_names[k]], [coupler_pairs[k][1], 1, coupler_y[k], coupler_names[k]]]];
function lip_x(g) = let (a = g[0] + g[1] * roller_radius, b = g[0] + g[1] * (roller_radius + backing_depth)) [min(a, b), max(a, b)];
function pad_x(g) = let (a = g[0] + g[1] * guide_pad_offset, b = g[0] + g[1] * (guide_pad_offset + guide_pad[0])) [min(a, b), max(a, b)];
function guide_screws(g) = [for (s = [-1, 1]) [(pad_x(g)[0] + pad_x(g)[1]) / 2, g[2] + s * (backing_length / 2 - guide_screw_inset)]];

// --- C3's bridge: two spacer sleeves below C3, either side of its stub ---
c3 = couplers[driven_coupler];
c3_reach = coupler_r[driven_coupler] + sprocket_tip;
c3_core = link_r_low - link_chain_half_height - c3_core_margin;   // full plate under C3's stub, inside the link chain
standoff_corner = bridge_sleeve / 2;   // the spacer sleeve's radius
bridge_drop = sqrt(pow(c3_reach + part_clearance + standoff_corner, 2) - pow(bridge_span / 2, 2));
standoffs = [for (s = [-1, 1]) c3 + [s * bridge_span / 2, -bridge_drop]];
z_bridge = [z_face - bridge_spacer - shaft_plate, z_face - bridge_spacer];
thread_c3 = min(c3_thread_length, shaft_plate - c3_thread_gap);

// --- Zones of later slices and the lugs' paths ---
reserved = [
  ["wheel's axle and its bridge", wheel, (worm_ratio + 2) * worm_module / 2 + reserved_wheel_margin],
  ["top transfer shaft, front", top_ends[0], transfer_radius + reserved_shaft_margin], ["top transfer shaft, back", top_ends[1], transfer_radius + reserved_shaft_margin],
  ["bottom transfer shaft, front", bottom_transfer_c - [transfer_straight / 2, 0], transfer_radius + reserved_shaft_margin],
  ["bottom transfer shaft, back", bottom_transfer_c + [transfer_straight / 2, 0], transfer_radius + reserved_shaft_margin],
  each transfer_plate_zones];   // the transfer line's bearings (ADR-0043)
reserved_boxes = concat([for (p = rail_posts) [[p[0][0] - part_clearance, p[0][0] + p[1][0] + part_clearance], [p[0][1] - part_clearance, p[0][1] + p[1][1] + part_clearance]]],   // the top lug rail's standoffs
                        [for (b = transfer_plate_boxes) b[1]]);   // the transfer line's shafts, bearings and pocket (ADR-0043)
worm_band = worm_y - worm_tip_diameter / 2 - part_clearance;   // above this: the worm's bearings (handle slice)
// The bands the lugs sweep in the pins' layer (as drive-layout-2d draws them).
lug_boxes = concat(
  [for (lg = lugs) for (x0 = tray_x0) [[x0 + lg[0] - lug_length / 2, x0 + lg[0] + lug_length / 2], [support_y(0, lg), support_y(places_per_column - 1, lg) + lug_thickness]]],
  [for (e = [[lugs[0], 0], [lugs[1], places_per_column - 1]]) [[tray_x0[0] + e[0][0] - lug_length / 2, tray_x0[1] + e[0][0] + lug_length / 2], [support_y(e[1], e[0]), support_y(e[1], e[0]) + lug_thickness]]]);

// --- Geometry helpers ---
function d2(a, b) = norm(a - b);
function track_half(y) = link_out_low + (link_out - link_out_low) * (y - c3[1]) / (wheel[1] - c3[1]);
function in_track(q, grow) = q[1] >= c3[1] - link_out_low - track_margin - grow && q[1] <= wheel[1] + link_out + track_margin + grow &&
  abs(q[0] - c3[0]) <= track_half(min(max(q[1], c3[1]), wheel[1])) + track_margin + grow;
// A loop's path, its bottom idler anywhere in its travel (new chain at the top of it).
function loop_dist(q, l, t) = let (b = l[1] - t, dy = q[1] < b ? b - q[1] : (q[1] > l[2] ? q[1] - l[2] : 0))
  dy > 0 ? norm([q[0] - l[0], dy]) : abs(q[0] - l[0]);
function on_relief(q, grow) = len([for (l = loops) for (t = [0 : 2 : tension_travel]) if (abs(loop_dist(q, l, t) - r) < loop_relief_half + grow) 1]) > 0;
function box_dist(q, b) = norm([max(b[0][0] - q[0], 0, q[0] - b[0][1]), max(b[1][0] - q[1], 0, q[1] - b[1][1])]);
function box_gap(p, q) = max(p[0][0] - q[0][1], q[0][0] - p[0][1], p[1][0] - q[1][1], q[1][0] - p[1][1]);
function guide_box(g) = [[min(lip_x(g)[0], pad_x(g)[0]), max(lip_x(g)[1], pad_x(g)[1])], [g[2] - backing_length / 2, g[2] + backing_length / 2]];
function block_box(b) = let (ends = [b[0][1] - b[1] * stub_block_width / 2, block_far_end(b)])   // round end about the stub, far end
  [[b[0][0] - stub_block_width / 2, b[0][0] + stub_block_width / 2], [min(ends) - b[4], max(ends) + b[4]]];
function in_parts(q, grow) = len([for (b = blocks) if (box_dist(q, block_box(b)) < grow) 1]) +
  len([for (i = idlers) if (d2(q, i) < tip_r + grow) 1]) +
  len([for (k = [0 : nc - 1]) if (d2(q, couplers[k]) < coupler_r[k] + sprocket_tip + grow) 1]) +
  len([for (g = guides) if (box_dist(q, guide_box(g)) < grow) 1]) +
  len([for (s = standoffs) if (d2(q, s) < standoff_corner + grow) 1]) > 0;
function in_reserved(q, grow) = q[1] > worm_band - grow || len([for (z = reserved) if (d2(q, z[1]) < z[2] + grow) 1]) > 0 ||
  len([for (b = reserved_boxes) if (box_dist(q, b) < grow) 1]) > 0;

// --- Wood screws into the carcass side (flush countersunk heads): a grid, every point of it clear ---
wood_hole = wood_screw_hole;
function grid(a, b, p) = let (n = max(1, floor((b - a) / p))) [for (i = [0 : n]) a + i * (b - a) / n];
wood_screws = [for (x = grid(plate_x[0] + wood_screw_edge, plate_x[1] - wood_screw_edge, wood_screw_pitch[0]))
               for (y = grid(plate_y[0] + wood_screw_edge, plate_y[1] - wood_screw_edge, wood_screw_pitch[1]))
                 let (q = [x, y]) if (!in_track(q, wood_hole) && !on_relief(q, wood_hole) && !in_parts(q, wood_hole) && !in_reserved(q, wood_hole)) q];

// --- Checks ---
// 1. The plate and its mass.
echo("INFO", "shaft plate P-14:", plate_size, "mm, 6 mm EN AW-6082-T6,", plate_mass, "kg each; its face at z", z_face);
// 2. The track's floor under the link chain; C3's stub stands on a full-thickness core.
assert(track_floor >= track_floor_min, str("the link chain's track leaves ", track_floor, " mm of plate"));
echo("CHECK", "the link chain's track leaves enough plate under the chain", track_floor, ">=", track_floor_min, "mm ok");
assert(c3_core >= c3_shoulder / 2 + 5, "the track's core under C3's stub is too small for its seat");
echo("CHECK", "C3's stub seats on a core of full plate inside the link chain's track (radius)", c3_core, ">=", c3_shoulder / 2 + 5, "mm ok");
// 3. Blocks inside the free width, clear of guides; the tension travel covers the chain's wear.
assert(stub_block_width / 2 <= free_half, str("a stub block (", stub_block_width, " mm) reaches the chain's plates: ", free_half, " mm free each side"));
echo("CHECK", "stub blocks within the free width between the strands, round about their stubs (half-width)", stub_block_width / 2, "<=", free_half, "mm ok");
block_guide_gap = min([for (b = blocks) for (g = guides) box_gap(block_box(b), guide_box(g))]);
assert(block_guide_gap >= part_clearance, str("a block comes ", block_guide_gap, " mm from a guide"));
echo("CHECK", "blocks with their travel clear of the guides", block_guide_gap, ">=", part_clearance, "mm ok");
wear_take_up = chain_wear_limit * longest_loop / 2;
assert(tension_travel >= wear_take_up, str("the tension travel (", tension_travel, " mm) does not reach the chain's wear limit (", wear_take_up, " mm)"));
echo("CHECK", "a tension block's travel takes up the longest loop's wear to its limit (half its elongation)", tension_travel, ">=", wear_take_up, "mm ok");
// 4. The stubs: head out of the pins' layer, bending, bearings, shims, threads.
stub_head_z = bearing_face - stub_screw_head[1];
assert(stub_head_z >= a2_start("chain") - 1e-6, str("a stub's head reaches the pins' layer, z ", stub_head_z));
assert(bearing_centre - z_roller <= stub_offset_max, str("a stub's bearing stands ", bearing_centre - z_roller, " mm off the roller plane"));
echo("CHECK", "the idlers', C1's and C2's stub heads out of the pins' layer that the lugs sweep (z), the bearing near the roller plane", [stub_head_z, bearing_centre - z_roller], ">=", [a2_start("chain"), "<=", stub_offset_max], "ok");
echo("INFO", "stub stack (z): head", [stub_head_z, bearing_face], "bearing", [bearing_face, bearing_face + stub_bearing[2]], ", its centre", bearing_centre - z_roller,
     "mm off the roller plane (the sprocket's bore takes it), shims", shim_stack, "mm", shim_set(shim_stack), ", seat", seat);
assert(stub_screw_head[0] <= stub_abutment && shim[1] <= stub_abutment, "a stub's head or shims reach past the inner ring onto the seals");
for (c = [["top idler", top_idler_load], ["coupler C1 or C2", coupler_load], ["linked bottom idler", bottom_idler_load]]) {
  assert(stub_stress(c[1]) <= allowed_stub, str("the ", c[0], "'s stub bends to ", stub_stress(c[1]), " N/mm2"));
  echo("CHECK", str(c[0], ": M8 stub bending at its seat (core alone), load ", c[1], " N x ", load_factor), stub_stress(c[1]), "<=", allowed_stub, "N/mm2 ok");
}
stub_static = load_factor * max(top_idler_load, bottom_idler_load, coupler_load);
assert(stub_static <= stub_bearing_static, "an idler's or coupler's bearing is over its static rating");
echo("CHECK", "the most loaded single 6000-2RS bearing, static, factored", stub_static, "<=", stub_bearing_static, "N ok");
assert(load_factor * c3_load / c3_bearings <= stub_bearing_static, "C3's bearings are over their static rating");
echo("CHECK", "C3's two 6000-2RS bearings, static, factored, each", load_factor * c3_load / c3_bearings, "<=", stub_bearing_static, "N ok");
// Each screw: long enough to engage, never through the plate.
assert(min(engaged_block, engaged_disc) >= thread_engaged_min, str("a stub screw engages ", [engaged_block, engaged_disc], " mm"));
assert(stub_screw_block - head_to_seat - shaft_plate <= loop_relief - 0.5 && engaged_disc <= shaft_plate - c3_thread_gap, "a stub screw reaches through the plate");
echo("CHECK", "stub screws DIN 7984 M8 x", [stub_screw_block, stub_screw_disc], "(block, top idler): engaged", [engaged_block, engaged_disc], ">=", thread_engaged_min, "mm, none through the plate ok");
// A top idler's screw tips its disc about the disc's edge; a block's tips about its shims' edge.
disc_pull = load_factor * top_idler_load * (z_face - bearing_centre) / (spacer_disc / 2) + clamp_preload;
assert(disc_pull <= thread_capacity(stub_screw, engaged_disc), str("a top idler's stub pulls ", disc_pull, " N on its thread"));
echo("CHECK", "top idler's stub thread in the plate, preload and tipping", disc_pull, "<=", thread_capacity(stub_screw, engaged_disc), "N ok");
block_stub_pull = load_factor * max(coupler_load, bottom_idler_load) * (seat - bearing_centre) / (shim[1] / 2) + clamp_preload;
assert(block_stub_pull <= thread_capacity(stub_screw, engaged_block), str("a block's stub pulls ", block_stub_pull, " N on its thread"));
echo("CHECK", "a block's stub thread in the block, preload and tipping", block_stub_pull, "<=", thread_capacity(stub_screw, engaged_block), "N ok");
assert(seat_pressure <= aluminium_yield / yield_safety, str("a stub's shims press their aluminium seat at ", seat_pressure, " N/mm2"));
echo("CHECK", "a stub's shims on their aluminium seat, preload", seat_pressure, "<=", aluminium_yield / yield_safety, "N/mm2 ok");
// 5. The blocks' clamp screws: heads clear of the sprocket, slip, tipping, thread, slot ends.
clamp_tooth_gap = min([for (b = [coupler_blocks[0], tension_blocks[0]]) b[3][0] - b[4] - clamp_head[0] / 2 - tip_r]);
assert(clamp_tooth_gap >= part_clearance, str("a block's clamp screw head comes ", clamp_tooth_gap, " mm from its sprocket's teeth"));
echo("CHECK", "the blocks' clamp screw heads outside their sprocket's teeth, block at the end of its travel", clamp_tooth_gap, ">=", part_clearance, "mm ok");
clamp_engaged = min(shaft_plate, clamp_screw_length - shaft_plate - washer[2]);
for (b = [coupler_blocks[0], tension_blocks[0]]) let (f = b[6], n = len(b[3]),
     slip = n * clamp_preload * plate_slip, tip = load_factor * f * (z_face - bearing_centre) / b[3][0]) {
  assert(load_factor * f <= slip, str("a ", b[5], " block slips: ", load_factor * f, " N against ", slip));
  echo("CHECK", str(b[5], " block: its ", n, " clamp screws hold it against slipping along its slots"), load_factor * f, "<=", slip, "N ok");
  assert(clamp_preload + tip <= thread_capacity(clamp_thread, clamp_engaged), str("a ", b[5], " block's screw pulls ", clamp_preload + tip, " N on a ", clamp_engaged, " mm thread"));
  echo("CHECK", str(b[5], " block: a clamp screw's preload and tipping on its thread in the plate"), clamp_preload + tip, "<=", thread_capacity(clamp_thread, clamp_engaged), "N ok");
  assert(b[2] - stub_block_width / 2 - b[3][n - 1] - b[4] >= min_edge * clamp_thread, str("a ", b[5], " block's slot runs to its end"));
}
echo("CHECK", "the blocks' slots end clear of their far ends (1.5 d)", min([for (b = [coupler_blocks[0], tension_blocks[0]]) b[2] - stub_block_width / 2 - b[3][len(b[3]) - 1] - b[4]]), ">=", min_edge * clamp_thread, "mm ok");
clamp_head_z = seat - washer[2] - clamp_head[1];
assert(clamp_head_z >= a2_start("chain") - 1e-6, "a block's clamp screw head reaches the pins' layer");
echo("CHECK", "the blocks' clamp screw heads out of the pins' layer (z)", clamp_head_z, ">=", a2_start("chain"), "ok");
echo("INFO", "loads, N: top idler", top_idler_load, ", bottom idler (linked loops)", bottom_idler_load, "(the others", bottom_idler_plain, "), C1 or C2", coupler_load, ", C3 (upper bound)", c3_load);
// 6. The guides.
guide_room = 2 * r - (roller_radius + backing_depth) - chain_half_width;
assert(guide_room >= part_clearance, str("a guide's lip comes ", guide_room, " mm from its loop's other strand"));
echo("CHECK", "guide lip clear of its loop's other strand", guide_room, ">=", part_clearance, "mm ok");
// The guides stay put while C1's and C2's blocks slide to re-phase: the mesh must stay on its guide.
guide_cover = backing_length / 2 - phase_travel;
assert(guide_cover >= mesh_half, str("a re-phased coupler's mesh runs to ", guide_cover, " mm from its guide's end"));
echo("CHECK", "a coupler moved its whole phase travel still meshes over its guide (half-length left)", guide_cover, ">=", mesh_half, "mm ok");
assert(guide_pad_offset + guide_pad[0] <= roller_radius + backing_depth - 2, "a guide's pad runs past its lip");
assert(guide_pad_offset - chain_half_width >= pad_clearance, str("a guide's pad comes ", guide_pad_offset - chain_half_width, " mm from the chain's plates"));
echo("CHECK", "guide pad clear of the chain's plates, under its lip", guide_pad_offset - chain_half_width, ">=", pad_clearance, "mm ok");
// A guide takes the delivering strand's separating force at the lip: its
// two M4 screws hold it against tipping about the pad's edge.
guide_load = mesh_separation * strand_max / coupler_mesh;
guide_screw_engaged = guide_screw_length - backing_width - guide_pad[1] + pad_pocket;
guide_screw_pull = load_factor * guide_load * (guide_pad[1] + backing_width / 2) / (guide_pad[0] / 2) / 2 + clamp_preload_m4;
assert(guide_screw_engaged <= shaft_plate - pad_pocket, "a guide screw comes through the plate");
assert(guide_screw_pull <= thread_capacity(screw_small, guide_screw_engaged), str("a guide screw pulls ", guide_screw_pull, " N on its thread"));
echo("CHECK", "guide's M4 x 20 screws: thread in the plate (not through it), preload and tipping", guide_screw_pull, "<=", thread_capacity(screw_small, guide_screw_engaged), "N ok");
assert(z_face + pad_pocket - guide_pad[1] - backing_width <= z_backing[0] + 1e-6, "the guide's lip does not reach the roller plane");
echo("CHECK", "guide: pad under its lip, the lip between the inner plates (z)", [z_face + pad_pocket - guide_pad[1] - backing_width, z_face + pad_pocket - guide_pad[1]], "=", z_backing, "ok");
// 7. C3's bridge.
standoff_c3 = min([for (s = standoffs) d2(s, c3) - standoff_corner - c3_reach]);
standoff_strand = min([for (s = concat(standoffs, [c3])) min(abs(s[0] - coupler_pairs[driven_coupler][0]), abs(s[0] - coupler_pairs[driven_coupler][1])) - max(standoff_corner, bridge_boss) - chain_half_width]);
standoff_track = min([for (s = standoffs) s[1] + standoff_corner < c3[1] - link_out_low - track_margin ? 99 : abs(s[0] - c3[0]) - track_half(c3[1]) - track_margin - standoff_corner]);
assert(standoff_c3 >= part_clearance - 1e-6 && standoff_strand >= part_clearance && standoff_track >= part_clearance,
       str("a sleeve of C3's bridge comes ", [standoff_c3, standoff_strand, standoff_track], " mm from C3's teeth, a strand or the track"));
echo("CHECK", "C3's bridge: sleeves clear of C3's teeth and the track, the bridge and sleeves clear of the strands", [standoff_c3, standoff_strand, standoff_track], ">=", part_clearance, "mm ok");
// C3's stub is a beam on two supports, its thread in the plate's core and
// the bridge; the link chain pulls at its own plane, the strands at the rollers'.
z_plate_support = z_face + thread_c3 / 2;
z_bridge_mid = (z_bridge[0] + z_bridge[1]) / 2;
c3_plate = (link_pull_peak * ((z_link[0] + z_link[1]) / 2 - z_bridge_mid) + coupler_load * (z_roller - z_bridge_mid)) / (z_plate_support - z_bridge_mid);
plate_bearing = load_factor * c3_plate / (stub_screw * thread_c3);
assert(plate_bearing <= aluminium_yield / yield_safety, str("C3's stub bears ", plate_bearing, " N/mm2 on its thread in the plate"));
echo("CHECK", "C3's stub on its thread in the plate's core, bearing", plate_bearing, "<=", aluminium_yield / yield_safety, "N/mm2 ok");
assert(clamp_preload <= thread_capacity(stub_screw, thread_c3), str("C3's stub's preload strips its ", thread_c3, " mm thread"));
echo("CHECK", "C3's shoulder screw: thread sawn to", thread_c3, "mm in the plate's core, preload", clamp_preload, "<=", thread_capacity(stub_screw, thread_c3), "N ok");
echo("INFO", "C3's load shared: plate", c3_plate / c3_load, ", bridge", 1 - c3_plate / c3_load);
// Each sleeve, fixed at both ends, bends as a portal post under half the bridge's share.
standoff_root = load_factor * (c3_load - c3_plate) / 2 * bridge_spacer / 2;
standoff_pull = standoff_root / (bridge_sleeve / 2) + clamp_preload;   // the sleeve tips about its edge, its radius off the axis
bridge_engaged = bridge_screw_length - shaft_plate - bridge_spacer;
assert(bridge_engaged <= shaft_plate, "a bridge screw comes through the plate into the carcass side");
assert(standoff_pull <= thread_capacity(clamp_thread, bridge_engaged), str("a bridge screw pulls ", standoff_pull, " N on ", bridge_engaged, " mm of thread"));
echo("CHECK", "C3's bridge screws M8 x 30: thread in the plate (not through it), preload and the portal's moment", standoff_pull, "<=", thread_capacity(clamp_thread, bridge_engaged), "N ok");
c3_head_z = z_bridge[0] - c3_head[1];
assert(c3_head_z >= a2_start("transfer"), "C3's stub head reaches into the tray's side");
assert(z_bridge[1] <= z_coupler[0] - hub_gap, "C3's bridge reaches C3");
// C3's shoulder runs from the plate's face through the bridge: two bearings and shims between.
c3_need = z_face - z_bridge[0];
c3_len = min([for (l = c3_shoulder_lengths) if (l >= c3_need - 1e-6) l]);
c3_shims = z_face - z_bridge[1] - c3_bearings * stub_bearing[2];
assert(abs(c3_len - c3_need) < 1e-6 && c3_shims >= 0, str("C3's shoulder screw (", c3_len, " mm) does not match its span (", c3_need, " mm), shims ", c3_shims));
echo("CHECK", "C3's ISO 7379 10 x", c3_len, "shoulder: plate to the bridge's far face; between the bridge and the plate two bearings and shims", c3_shims, "mm", shim_set(c3_shims), "ok");
// The bridge and C3's head stand in the pins' layer: clear of the lugs' paths.
bridge_lug_gap = min([for (b = lug_boxes) for (q = concat([c3], standoffs)) box_dist(q, b) - bridge_boss]);
assert(bridge_lug_gap >= part_clearance, str("C3's bridge or head comes ", bridge_lug_gap, " mm from a lug's path"));
echo("CHECK", "C3's bridge and head (z", [c3_head_z, z_bridge[1]], ", in the pins' layer) clear of the lugs' paths in the side view", bridge_lug_gap, ">=", part_clearance, "mm ok");
echo("INFO", "C3's bridge at z", z_bridge, "; sleeves at", standoffs);
// 8. Holes: edges, track, reliefs, later zones; the carcass screws.
clamp_holes = concat([for (b = blocks) for (i = [0 : len(b[3]) - 1]) block_screw(b, i)], standoffs);
m8_holes = concat([c3], discs, clamp_holes);   // C3's stub stands on the track's core, on purpose
m4_holes = [for (g = guides) each guide_screws(g)];
function edge(q) = min(q[0] - plate_x[0], plate_x[1] - q[0], q[1] - plate_y[0], plate_y[1] - q[1]);
hole_edge = min(concat([for (q = m8_holes) edge(q) / clamp_thread], [for (q = m4_holes) edge(q) / screw_small], [for (q = wood_screws) edge(q) / wood_hole]));
assert(hole_edge >= min_edge, str("a hole stands ", hole_edge, " diameters from the plate's edge"));
echo("CHECK", "holes from the plate's edges, in diameters", hole_edge, ">=", min_edge, "ok");
clashes = [for (q = concat(clamp_holes, m4_holes, discs)) if (in_track(q, clamp_thread) || on_relief(q, clamp_thread / 2)) q];
assert(len(clashes) == 0, str("holes in the track or a loop's relief: ", clashes));
echo("CHECK", "tapped holes out of the link chain's track and the loops' reliefs", len(clashes), "==", 0, "ok");
pad_relief = min([for (g = guides) for (q = t_bones([pad_x(g)[0], g[2] - backing_length / 2], [guide_pad[0], backing_length]))
  min([for (l = loops) for (t = [0 : 2 : tension_travel]) abs(loop_dist(q, l, t) - r)]) - loop_relief_half - router_bit / 2]);
assert(pad_relief >= pad_clearance / 2 - 1e-6, str("a pad's pocket comes ", pad_relief, " mm from a loop's relief"));
echo("CHECK", "the pads' pockets and their T-bones clear of the loops' reliefs", pad_relief, ">=", pad_clearance / 2, "mm ok");
later = [for (q = concat(m8_holes, m4_holes)) if (in_reserved(q, clamp_thread)) q];
assert(len(later) == 0, str("holes of this slice in a later slice's zone: ", later));
echo("CHECK", "this slice's holes out of the zones kept for the wheel, the worm, the transfer shafts and the top lug rail's standoffs", len(later), "==", 0, "ok");
assert(len(wood_screws) >= wood_screws_min, str("only ", len(wood_screws), " carcass screws find room on the plate"));
echo("CHECK", "carcass screws on the grid, each clear of parts, sprockets, pockets, reliefs and the later zones", len(wood_screws), ">=", wood_screws_min, "ok");
carcass_bite = carcass_screw_length - shaft_plate;
assert(carcass_bite >= carcass_bite_min * wood_screw && carcass_bite <= board_thickness - 3, str("the carcass screws bite ", carcass_bite, " mm into the ", board_thickness, " mm side"));
echo("CHECK", "carcass screws 3.5 x 20: bite into the side, short of its outer face", carcass_bite, "in [", carcass_bite_min * wood_screw, ",", board_thickness - 3, "] mm ok");
assert(max(plate_size) <= max(router_sheet) && min(plate_size) <= min(router_sheet), "the plate does not fit the router");
echo("CHECK", "plate within the reference router's area (K-11)", plate_size, "<=", router_sheet, "mm ok");
// Later slices: what this slice leaves them.
bottom_axles = [bottom_transfer_c - [transfer_straight / 2, 0], bottom_transfer_c + [transfer_straight / 2, 0]];
echo("INFO", "bottom transfer axles from the nearest bottom idler", [for (a = bottom_axles) min([for (l = loops) d2(a, [l[0], l[1]])])],
     "mm, inside the chain's wrap", [r - chain_half_width, r + chain_half_width], "mm: their slice must carry them from elsewhere");
echo("INFO", "top transfer shafts: room outside the column chain's wrap", [for (e = top_ends) min([for (l = loops) d2(e, [l[0], l[2]]) - r - chain_half_width])],
     "mm; the zones drawn overlap the top idlers, so the transfer slice has less than they show");
echo("INFO", "pocket depths, mm: reliefs (loops and block stubs)", loop_relief, "track", shaft_plate - track_floor, "pads", pad_pocket, "; carcass screws", len(wood_screws));

// --- Drawing ---
module relief_path(l, w) {
  for (t = [0 : 1 : tension_travel]) difference() {
    hull() { translate([l[0], l[1] - t]) circle(r + w, $fn = fn); translate([l[0], l[2]]) circle(r + w, $fn = fn); }
    hull() { translate([l[0], l[1] - t]) circle(r - w, $fn = fn); translate([l[0], l[2]]) circle(r - w, $fn = fn); }
  }
}
module track() { hull() { translate(c3) circle(link_out_low + track_margin, $fn = fn); translate(wheel) circle(link_out + track_margin, $fn = fn); } }
module marks_2d(holes) for (q = holes) translate(q) circle(d = 1, $fn = 12);
// The pockets, one cut file per depth: the loops' reliefs and the block
// stubs' end reliefs, the track, the guides' pads.
module pockets(depth = "all") {
  if (depth == "all" || depth == "relief") {
    for (l = loops) relief_path(l, loop_relief_half);
    for (b = blocks) hull() for (t = [-b[4], b[4]]) translate(b[0] + [0, t]) circle(stub_screw / 2 + 1, $fn = fn);
  }
  if (depth == "all" || depth == "track") difference() { track(); translate(c3) circle(c3_core, $fn = fn); }
  if (depth == "all" || depth == "pads") for (g = guides) dog_boned([pad_x(g)[0], g[2] - backing_length / 2], [guide_pad[0], backing_length]);
}
// A rectangle with a T-bone at each corner, along its length (y), so the
// square-cornered bar seats in it and the pocket stays within its width.
function t_bones(o, size) = [for (cx = [0, 1], cy = [0, 1]) o + [cx == 0 ? router_bit / 2 : size[0] - router_bit / 2, cy * size[1]]];
module dog_boned(o, size) {
  translate(o) square(size);
  for (c = t_bones(o, size)) hull() for (t = [0, cy_sign(c, o) * router_bit / 2]) translate(c + [0, t]) circle(router_bit / 2, $fn = fn);
}
function cy_sign(c, o) = c[1] > o[1] ? -1 : 1;   // each T-bone runs back into the pocket
plate_holes = concat(m8_holes, m4_holes, wood_screws);
module plate_2d(o = "cut") {
  if (o == "cut") translate([plate_x[0], plate_y[0]]) square(plate_size);
  else marks_2d(plate_holes);
}
module block_2d(b, o = "cut") {
  if (o == "cut") difference() {
    translate(-b[0]) block_shape(b);
    for (i = [0 : len(b[3]) - 1]) hull() for (t = [-b[4], b[4]]) translate([0, b[1] * b[3][i] + t]) circle(screw_large_hole / 2, $fn = fn);
  }
  else marks_2d([[0, 0]]);   // the stub's M8 thread, drilled and tapped
}
module bridge_2d(o = "cut") {
  if (o == "cut") hull() { translate(c3) circle(bridge_boss, $fn = fn); for (s = standoffs) translate(s) circle(bridge_boss, $fn = fn); }
  else marks_2d(concat([c3], standoffs));
}
module layer(z, c) { color(c) translate([0, 0, z * 0.2]) linear_extrude(0.2) children(); }

if (part == "plate") plate_2d(op);
else if (part == "relief" || part == "track" || part == "pads") pockets(part);
else if (part == "coupler-block") block_2d(coupler_blocks[0], op);
else if (part == "tension-block") block_2d(tension_blocks[0], op);
else if (part == "disc") { if (op == "cut") circle(spacer_disc / 2, $fn = fn); else marks_2d([[0, 0]]); }
else if (part == "bridge") translate(-c3) bridge_2d(op);
else {
  layer(0, colour_plate) difference() { plate_2d(); for (q = plate_holes) translate(q) circle(2, $fn = 16); }
  for (z = reserved) layer(0.5, colour_reserved) translate(z[1]) circle(z[2], $fn = fn);
  for (b = reserved_boxes) layer(0.5, colour_reserved) translate([b[0][0], b[1][0]]) square([b[0][1] - b[0][0], b[1][1] - b[1][0]]);
  layer(0.5, colour_reserved) translate([plate_x[0], worm_band]) square([plate_size[0], plate_y[1] - worm_band]);
  layer(1, colour_pocket) pockets();
  for (b = lug_boxes) layer(1.5, colour_lugpath) translate([b[0][0], b[1][0]]) square([b[0][1] - b[0][0], b[1][1] - b[1][0]]);
  for (l = loops) layer(2, colour_chain) difference() {
    hull() { translate([l[0], l[1]]) circle(r + 0.75, $fn = fn); translate([l[0], l[2]]) circle(r + 0.75, $fn = fn); }
    hull() { translate([l[0], l[1]]) circle(r - 0.75, $fn = fn); translate([l[0], l[2]]) circle(r - 0.75, $fn = fn); }
  }
  for (b = blocks) layer(3, colour_block) block_shape(b);
  for (dsc = discs) layer(3, colour_block) translate(dsc) circle(spacer_disc / 2, $fn = fn);
  for (i = concat([for (l = loops) [l[0], l[1]]], discs)) layer(4, colour_chain) translate(i) difference() { circle(tip_r, $fn = fn); circle(tip_r - 1.5, $fn = fn); }
  for (k = [0 : nc - 1]) layer(4, colour_column_line) translate(couplers[k]) difference() { circle(coupler_r[k], $fn = 96); circle(coupler_r[k] - 1.5, $fn = 96); }
  for (g = guides) layer(5, colour_backing) translate([lip_x(g)[0], g[2] - backing_length / 2]) square([backing_depth, backing_length]);
  for (b = blocks) for (i = [0 : len(b[3]) - 1]) layer(5, "black") translate(block_screw(b, i)) circle(clamp_head[0] / 2, $fn = 24);
  for (i = concat([for (b = coupler_blocks) b[0]], [for (l = loops) [l[0], l[1]]], discs)) layer(5, "black") translate(i) circle(stub_screw_head[0] / 2, $fn = 24);
  layer(6, colour_block) bridge_2d();
  layer(6.5, "black") translate(c3) circle(c3_head[0] / 2, $fn = 24);
  layer(7, "black") for (q = wood_screws) translate(q) difference() { circle(wood_hole / 2 + 1.5, $fn = 16); circle(wood_hole / 2, $fn = 16); }
  for (k = [0 : nc - 1]) layer(7, "black") translate(couplers[k] + [-8, coupler_r[k] + 6]) text(coupler_names[k], size = label_size);
  // Title and legend.
  items = [[colour_plate, "shaft plate P-14, 6 mm EN AW-6082-T6 (holes: dots)"], [colour_pocket, "reliefs 1 mm (loops over the tension travel, block stubs), track 2.9 mm, pad pockets 0.6 mm"],
           [colour_block, "coupler blocks P-15, tension blocks P-16 (mid-travel), spacer discs P-17, C3's bridge P-18"],
           [colour_chain, "column loops (new chain) and idler sprockets, 13 teeth"], [colour_column_line, "couplers C1, C3, C2"],
           [colour_backing, "backing guides: lip P-19 on pad P-20"], ["black", "screw heads: stubs DIN 7984 M8, clamps ISO 4762 M8, C3 ISO 7379; carcass screws (rings)"],
           [colour_lugpath, "lugs' paths, in the pins' layer"], [colour_reserved, "zones kept for later slices: wheel, worm, transfer shafts, top lug rail's standoffs"]];
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([plate_x[0], plate_y[0] - 40 - j * 22]) square([14, 14]);
    layer(7, "black") translate([plate_x[0] + 22, plate_y[0] - 38 - j * 22]) text(items[j][1], size = label_size);
  }
  layer(7, "black") translate([plate_x[0], plate_y[1] + 16]) text("shaft plate of one side, seen from the tray (ADR-0042)", size = label_size * 1.3);
}

// --- For the bill of materials (use <shaft-plate.scad>) ---
function shaft_plate_wood_screws() = len(wood_screws);
function shaft_plate_size() = plate_size;
function shaft_plate_stub_screws() = [len(blocks), len(discs), stub_screw_block, stub_screw_disc];   // per side: block stubs, top idlers, and their lengths
function shaft_plate_shims() = (len(blocks) + len(discs)) * len(shim_set(shim_stack)) + len(shim_set(c3_shims));   // per side
function shaft_plate_shim_set() = shim_set(shim_stack);
function shaft_plate_c3_screw() = c3_len;
function shaft_plate_clamp_screws() = len([for (b = blocks) each b[3]]);   // per side
function shaft_plate_sleeve() = [stub_sleeve[0], stub_sleeve[1], stub_bearing[2] + shim_stack - 0.1];
// Aluminium of one side, m2: the plate (bought cut to size) and its small
// parts (nested on an offcut, as bounding rectangles).
function shaft_plate_area() = plate_size[0] * plate_size[1] / 1e6;
function shaft_plate_small_area() = (len(coupler_blocks) * stub_block_width * coupler_block_length + len(tension_blocks) * stub_block_width * tension_block_length
  + len(discs) * spacer_disc * spacer_disc + (bridge_span + 2 * bridge_boss) * (bridge_drop + 2 * bridge_boss)) / 1e6;
// For the 3D assembly (cabinet-3d.scad): the parts on the plate's tray face
// in the side view, the coupler and tension blocks (P-15, P-16, mid-travel)
// and the top idlers' spacer discs (P-17); C3's bridge (P-18) is bridge_2d()
// at shaft_plate_bridge_z().
module shaft_plate_parts_2d() {
  for (b = blocks) block_shape(b);
  for (dsc = discs) translate(dsc) circle(spacer_disc / 2, $fn = fn);
}
function shaft_plate_bridge_z() = z_bridge;
function shaft_plate_box() = [plate_x, plate_y];   // the plate in the side view, [x span, y span]

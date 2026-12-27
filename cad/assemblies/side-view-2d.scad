// Side view (depth x height) of the stepwise paternoster in the reference
// cabinet: carcass, fixed front and flap, trays with a low front wall,
// column loops with support pins and two lugs per tray side (F1-A2), transfer loops with
// forks of two dogs (F2-A), and guard envelopes. 2D kinematic model:
// everything moves with the cycle and the phase. Checks run on every
// render and print CHECK / INFO lines; a failed check stops with ERROR.
//
// Traces to: SC-01, SC-02, SC-07, SC-08, SC-09, SC-46; F1, F2, F5, F6 of
// docs/02-design/mechanism.md; ADR-0020, ADR-0021, ADR-0023, ADR-0024,
// ADR-0025, ADR-0026, ADR-0027, ADR-0028, ADR-0029, ADR-0030, ADR-0031 (side
// frame plate), ADR-0033, ADR-0034 (tray roll), ADR-0035 (tipping at places
// 1 and 2); D-12, D-14, D-15, D-16; K-05, K-16, K-19;
// R-01, R-13, R-25, R-29, R-31, R-32, R-36.
//
// Estimates used (see cad/lib/parameters.scad): back allowance, plinth,
// front thickness and clearance, worktop, chain, pin, lug, dog and
// transfer sprocket sizes, lug positions, pin overhang direction and
// offset, support error limit, shaft bracket depth, transfer supports
// (rails, runners, lip, plays, tilt allowance, lead-in, load, its position
// and friction),
// standoffs of the top lug rail (post_width, post_height, post_flat_min),
// stiffness requirements (top_support_sag, tab_give), the tray's roll
// (tray_roll_stiffness, plywood_creep, tray_mass with its top frame), lug reach,
// part clearance, front wall, hand allowance.
// Two lugs per side and their four column loops (F1-A2, ADR-0026); pins
// on one-attachment brackets, every other one overhanging (ADR-0027). The
// width layers are in side-strip-plan-2d.scad.
//
// Render (devcontainer image), one frame:
//   openscad --hardwarnings -D 'cycle=0' -D 'phase=0.75' \
//     -o build/side-view-2d.png --projection=o --camera=0,0,0,0,0,0,2000 \
//     --viewall --autocenter --imgsize=1000,900 --colorscheme=Tomorrow \
//     cad/assemblies/side-view-2d.scad
// All frames and the viewer: scripts/render-side-view.sh
// Checks only: openscad --hardwarnings -o build/side-view-2d.echo cad/assemblies/side-view-2d.scad
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the output.
// Breaking runs: -D 'pin_support_error_max=0.5' (overhanging pins, ADR-0027),
// -D 'pin_offset=8.9' (pin left on the attachment face, ADR-0027),
// -D 'gap=20' (K-05), -D 'a2_lug_low=45' (bottom transfer loop),
// -D 'a2_lug_rise=17' (lugs against the other loop's pins),
// -D 'front_wall_height=21' (front access, SC-07: 20 mm is the highest wall that passes with items of 123.45 mm, ADR-0034),
// -D 'hold_down_gap=0.5' (lip play under the pin error, ADR-0028),
// -D 'tilt_allowance=1' (tilted top tray, K-05),
// -D 'runner_thickness=3' (the side frame body between runner and tab reaches the runner rail),
// -D 'runner_rail_drop=0.5' (runner rail drop under the pin error, ADR-0028),
// -D 'post_width=20' and -D 'post_flat_min=5' (standoff sizes, ADR-0028),
// -D 'rail_posts=[[[400, 719.3], [16.5, 10]], [[231.4, 725.3], [111.6, 4]]]'
// (the first standoff position, against a pin, ADR-0028),
// -D 'top_support_sag=0.3' (support give over the tilt allowance, ADR-0028),
// -D 'wall_above_slot_min=60' (a boss over a lug slot rises past the tray height, ADR-0031),
// -D 'rail_support_min=3' (the lug's flat borne over less than asked, review N5),
// -D 'temperature_swing=40' (the runner rail's growth eats the runner margin, ADR-0033),
// -D 'tray_roll_stiffness=0.65e6' (the tray's roll eats the runner margin, ADR-0034),
// -D 'plywood_creep=1.0' (the tray's creep eats the runner margin, ADR-0034).
// The K-19 reach holds by construction: the tray depth is derived from it
// in parameters.scad, so its check guards that derivation. So does the
// plywood above each lug slot: the boss is built from wall_above_slot_min,
// and its check fails only when the boss would rise past the tray height.

include <../lib/kinematics.scad>   // includes parameters.scad

// --- View ---
cycle = 0;          // cycle shown, 0 to 5
phase = 0;          // phase shown, 0 to 1
flap_angle = 0;     // 0 closed, 180 open hanging down
show_legend = true;
run_checks = true;  // false samples the motion coarsely (animation frames); the checks then prove nothing

// --- Presentation constants ---
line_width = 2;
label_size = 18;
layer_step = 0.2;
legend_dx = 60;
legend_row = 40;
legend_swatch = 28;
fn = 48;

// --- Colours, one per kind of part (openscad-modeling skill) ---
colour_carcass = "#b9b2a6";
colour_worktop = "#8d7357";
colour_front = "#6f5a44";
colour_flap = [0.45, 0.75, 0.95, 0.85];
colour_tray = [[0.91, 0.53, 0.37], [0.89, 0.69, 0.29], [0.56, 0.75, 0.35],
               [0.31, 0.64, 0.65], [0.42, 0.50, 0.82], [0.71, 0.44, 0.77]];
include <../lib/colours.scad>

module layer(z, c) { color(c) translate([0, 0, z * layer_step]) linear_extrude(layer_step) children(); }
module rect(p, size) { translate(p) square(size); }
module ring_stadium(c1, c2, r, w) {
  difference() {
    hull() { translate(c1) circle(r + w / 2, $fn = fn); translate(c2) circle(r + w / 2, $fn = fn); }
    hull() { translate(c1) circle(r - w / 2, $fn = fn); translate(c2) circle(r - w / 2, $fn = fn); }
  }
}

// --- Fixed parts ---
module carcass() {
  difference() {
    rect([front_thickness, plinth_height], [carcass_depth, carcass_height]);
    rect([front_thickness - 1, bottom_y], [carcass_depth - back_allowance + 1, usable_height]);
  }
  rect([front_thickness + plinth_setback, 0], [carcass_depth - plinth_setback, plinth_height]);
}
module worktop() { rect([-worktop_overhang, worktop_bottom_y], [carcass_depth + front_thickness + worktop_overhang, worktop_thickness]); }
module fixed_front() { rect([0, plinth_height], [front_thickness, flap_bottom_y - flap_joint - plinth_height]); }
module flap() { translate([0, flap_bottom_y]) rotate(flap_angle) square([front_thickness, flap_height]); }

// --- Trays: side wall full height at the back, sloping down to the low
// front wall; floor, back and front walls drawn solid. ---
module tray_side() {
  intersection() {
    union() {
      polygon([[0, 0], [tray_depth, 0], [tray_depth, tray_height], [side_full_x, tray_height],
               [tray_wall, front_wall_height], [0, front_wall_height]]);
      for (b = wall_bosses) translate(b[0]) square(b[1]);
    }
    square([tray_depth, tray_height]);
  }
}
module tray_walls() {
  square([tray_depth, tray_wall]);
  translate([tray_depth - tray_wall, 0]) square([tray_wall, tray_height]);
  square([tray_wall, front_wall_height]);
}
module trays(c, t) {
  s = state_at(c);
  for (i = occupied_slots) {
    p = slot_position(i, t);
    k = colour_tray[s[i]];
    layer(2, [for (v = k) 0.55 + 0.45 * v]) translate(p) tray_side();
    layer(2.5, k) translate(p) tray_walls();
    layer(2.6, colour_item) translate(p + [tray_wall + line_width, tray_wall + line_width])
      square([tray_depth - 2 * tray_wall - 2 * line_width, item_height]);
    // The side frame (P-05) as an outline, so that the tray colour and the
    // strands behind it stay visible.
    layer(4.2, colour_runner) translate(p) difference() {
      side_frame_shape();
      offset(delta = -2 * line_width) side_frame_shape();
    }
    layer(4.2, colour_runner) translate(p) for (w = frame_windows) difference() {
      translate(w[0] - [line_width, line_width]) square(w[1] + [2, 2] * line_width);
      translate(w[0]) square(w[1]);
    }
    for (lg = lugs) layer(4, colour_lug) translate(p + [lg[0] - lug_length / 2, lg[1]]) square([lug_length, lug_thickness]);
  }
}

module side_frame_shape() {
  difference() {
    intersection() { union() { polygon(tray_frame_outline); for (b = frame_bosses) translate(b[0]) square(b[1]); } square([tray_depth, tray_height]); }
    for (w = frame_windows) translate(w[0]) square(w[1]);
  }
}

module column_loops(t) {
  r = sprocket_radius;
  for (lg = lugs) {
    for (cx = [front_loop_cx(lg), back_loop_cx(lg)])
      layer(3, colour_chain) ring_stadium([cx, loop_bottom_y(lg)], [cx, loop_top_y(lg)], r, line_width * 2);
    for (p = concat(front_pins(t, lg, cycle), back_pins(t, lg, cycle))) layer(5, colour_pin) translate(p) circle(pin_radius, $fn = 24);
  }
}

transfer_loops_cs = [[bottom_transfer_c, 1], [top_transfer_c, -1]];
module transfer_loops(t) {
  for (lp = transfer_loops_cs) {
    c = lp[0]; sg = lp[1];
    layer(3, colour_transfer)
      ring_stadium(c + [-transfer_straight / 2, 0], c + [transfer_straight / 2, 0], transfer_radius, line_width * 2);
    for (k = [0 : transfer_forks_per_loop - 1]) for (j = [0, 1]) {
      d = transfer_dog(c, sg, k, j, t);
      layer(5, colour_dog) translate(d[0]) rotate(atan2(d[1][1], d[1][0]) - 90)
        translate([-dog_length / 2, 0]) square([dog_length, dog_height]);
    }
  }
}

// Guard envelopes around every sprocket (ADR-0023), drawn translucent.
column_sprockets = [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)]) for (y = [loop_bottom_y(lg), loop_top_y(lg)]) [cx, y]];
transfer_sprockets = [for (lp = transfer_loops_cs) for (e = [-1, 1]) lp[0] + [e * transfer_straight / 2, 0]];
column_guard_r = sprocket_radius + chain_half_width + part_clearance + guard_thickness;
transfer_guard_r = transfer_radius + dog_height + part_clearance + guard_thickness;
module transfer_rails() {
  for (r = rails) layer(4.5, colour_rail) translate(r[1][0]) square(r[1][1]);
  for (r = concat([runner_rail, hold_down], rail_posts)) layer(4.5, colour_rail) translate(r[0]) square(r[1]);
}

module guards() {
  for (c = column_sprockets) layer(6, colour_guard) translate(c) circle(column_guard_r, $fn = fn);
  for (c = transfer_sprockets) layer(6, colour_guard) translate(c) circle(transfer_guard_r, $fn = fn);
}

module legend() {
  items = [[colour_tray[0], "trays 1-6, side wall pale (palest: item space)"], [colour_chain, "column loops, two per column and side (F1-A2)"],
           [colour_pin, "support pins"], [colour_lug, "tray lugs"], [colour_transfer, "transfer loops (F2-A)"],
           [colour_dog, "forks of two dogs"], [colour_rail, "transfer supports: top lug rail and its standoffs, runner rail, lip"], [colour_runner, "side frame plate: runner, tab (strip layer, ADR-0031)"], [colour_guard, "sprocket guards (ADR-0023)"], [colour_flap, "transparent flap"]];
  x0 = carcass_depth + front_thickness + legend_dx;
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([x0, top_y - j * legend_row]) square([legend_swatch, legend_swatch]);
    layer(7, "black") translate([x0 + legend_row, top_y - j * legend_row + 4]) text(items[j][1], size = label_size);
  }
  layer(7, "black") translate([x0, top_y + legend_dx])
    text(str("cycle ", cycle + 1, ", ", phase < 0.5 ? "phase 1: columns step" : "phase 2: transfers"), size = label_size * 1.2);
}

// --- Checks ---
function rects_gap(a, b) =   // a, b = [[x, y], [w, h]]
  let (dx = max(b[0][0] - (a[0][0] + a[1][0]), a[0][0] - (b[0][0] + b[1][0]), 0),
       dy = max(b[0][1] - (a[0][1] + a[1][1]), a[0][1] - (b[0][1] + b[1][1]), 0))
  sqrt(dx * dx + dy * dy);
function overlap_1d(a0, a1, b0, b1) = min(a1, b1) - max(a0, b0);

sample_count = run_checks ? ceil(max(pitch, stroke)) * 2 : 2;   // at most 1 mm of travel between samples in each phase
samples = [for (j = [0 : sample_count]) j / sample_count];
transfer_samples = [for (j = [0 : sample_count]) 0.5 + j / sample_count / 2];
moving_slots = [1, len(initial_state) - 2];      // slots whose trays transfer: front 1 (bottom), back 2 (top)

// K-05 between trays and to the carcass and front.
tray_size = [tray_depth, tray_height];
min_tray_gap = min([for (t = samples) for (a = occupied_slots) for (b = occupied_slots) if (a < b)
  rects_gap([slot_position(a, t), tray_size], [slot_position(b, t), tray_size])]);
assert(min_tray_gap >= gap - 0.01, str("K-05: two trays come within ", min_tray_gap, " mm"));
echo("CHECK", "tray to tray gap (K-05)", min_tray_gap, ">=", gap, "ok");

min_wall_gap = min([for (t = samples) for (i = occupied_slots) let (p = slot_position(i, t))
  min(p[0] - front_inner_x, usable_back_x - (p[0] + tray_depth), p[1] - bottom_y, top_y - (p[1] + tray_height))]);
assert(min_wall_gap >= gap - 0.01, str("K-05: a tray comes within ", min_wall_gap, " mm of the carcass or front"));
echo("CHECK", "tray to carcass and front gap (K-05)", min_wall_gap, ">=", gap, "ok");

// SC-01: after six cycles the trays are back where they started, and each
// tray reached the front top place once.
front_top_visits = [for (c = [0 : tray_count - 1]) state_at(c)[places_per_column - 1]];
all_visit = len([for (n = [0 : tray_count - 1]) if (len(search(n, front_top_visits)) > 0) n]) == tray_count;
assert(state_at(tray_count) == initial_state && all_visit, "SC-01: a tray never reaches the front top place");
echo("CHECK", "every tray reaches the front top place in six cycles (SC-01)", front_top_visits, "ok");

// F1: column loops.
chain_outer = sprocket_radius + chain_half_width;
column_loop_low = min([for (lg = lugs) loop_bottom_y(lg)]) - chain_outer;
column_loop_high = max([for (lg = lugs) loop_top_y(lg)]) + chain_outer;
assert(column_loop_low >= bottom_y && column_loop_high <= top_y, "F1: a column loop leaves the usable height");
echo("CHECK", "column loops within the usable height (F1)", [column_loop_low - bottom_y, top_y - column_loop_high], ">=", 0, "ok");
column_loop_front = min([for (lg = lugs) front_loop_cx(lg)]) - chain_outer;
column_loop_back = max([for (lg = lugs) back_loop_cx(lg)]) + chain_outer;
assert(column_loop_front >= usable_front_x && column_loop_back <= usable_back_x, "F1: a column loop leaves the usable depth");
echo("CHECK", "column loops within the usable depth (F1)", [column_loop_front - usable_front_x, usable_back_x - column_loop_back], ">=", 0, "ok");

// F1 loop plane: each loop lies on the far side of its loaded strand, so a
// lug moving between the two loaded strands of its own loops never crosses
// them. It does cross the loops of the other lug in the side view: they
// lie in the column-loop width layer, outboard of the lugs (plan view).
for (lg = lugs) let (path = [for (t = transfer_samples) for (i = moving_slots) slot_position(i, t)[0] + lg[0]]) {
  assert(front_loop_cx(lg) + sprocket_radius <= front_strand_x(lg) + 0.01 && back_loop_cx(lg) - sprocket_radius >= back_strand_x(lg) - 0.01
         && min(path) >= front_strand_x(lg) - fork_play - 0.01 && max(path) <= back_strand_x(lg) + fork_play + 0.01,
         "F1: a lug path crosses its own column loop");
  echo("CHECK", str("lug at ", lg[0], " mm: path stays between its loaded strands (F1)"), [min(path), max(path)],
       "within", [front_strand_x(lg), back_strand_x(lg)], "+- fork play", "ok");
}

// F2: transfer loops.
transfer_reach = transfer_radius + dog_height + chain_half_width;
bottom_transfer_low = bottom_transfer_c[1] - transfer_reach;
top_transfer_high = top_transfer_c[1] + transfer_reach;
assert(bottom_transfer_low >= bottom_y, str("F2: the bottom transfer loop goes ", bottom_y - bottom_transfer_low, " mm below the usable bottom"));
assert(top_transfer_high <= top_y, str("F2: the top transfer loop goes ", top_transfer_high - top_y, " mm above the usable top"));
echo("CHECK", "transfer loops within the usable height (F2)", [bottom_transfer_low - bottom_y, top_y - top_transfer_high], ">=", 0, "ok");
echo("INFO", "lug 0 (bottom transfer) may sit as low as", lugs[0][1] + (bottom_y - bottom_transfer_low), "now", lugs[0][1],
     "; lug 1 (top transfer) as high as", lugs[1][1] + (top_y - top_transfer_high), "now", lugs[1][1]);
transfer_half = transfer_straight / 2 + transfer_reach;
transfer_front = min(bottom_transfer_c[0], top_transfer_c[0]) - transfer_half;
transfer_back = max(bottom_transfer_c[0], top_transfer_c[0]) + transfer_half;
assert(transfer_front >= usable_front_x && transfer_back <= usable_back_x, "F2: a transfer loop leaves the usable depth");
echo("CHECK", "transfer loops within the usable depth (F2)", [transfer_front - usable_front_x, usable_back_x - transfer_back], ">=", 0, "ok");

// Dogs as axis-aligned boxes (the box of a dog on a sprocket is larger
// than the dog, so the check errs on the safe side).
function dog_box(d) =
  let (n = d[1], tp = [-n[1], n[0]], p = d[0],
       cs = [p + tp * dog_length / 2, p - tp * dog_length / 2,
             p + tp * dog_length / 2 + n * dog_height, p - tp * dog_length / 2 + n * dog_height],
       x0 = min([for (q = cs) q[0]]), y0 = min([for (q = cs) q[1]]),
       x1 = max([for (q = cs) q[0]]), y1 = max([for (q = cs) q[1]]))
  [[x0, y0], [x1 - x0, y1 - y0]];
function all_dog_boxes(t) = [for (lp = transfer_loops_cs) for (k = [0 : transfer_forks_per_loop - 1]) for (j = [0, 1])
  dog_box(transfer_dog(lp[0], lp[1], k, j, t))];
function lug_rect(i, t, lg) = let (p = slot_position(i, t)) [p + [lg[0] - lug_length / 2, lg[1]], [lug_length, lug_thickness]];

// F2, D-12, SC-02: during a transfer the moving lug stays between the two
// dogs of its fork (play of two fork_play in all), and both dogs overlap
// the lug in height: the loop drives the tray both ways.
function engagement(i, lp, t, lg) =
  let (l = lug_rect(i, t, lg),
       a = dog_box(transfer_dog(lp[0], lp[1], 0, 0, t)), b = dog_box(transfer_dog(lp[0], lp[1], 0, 1, t)),
       lo = a[0][0] < b[0][0] ? a : b, hi = a[0][0] < b[0][0] ? b : a)
  [l[0][0] - (lo[0][0] + lo[1][0]), hi[0][0] - (l[0][0] + l[1][0]),
   min(overlap_1d(l[0][1], l[0][1] + l[1][1], a[0][1], a[0][1] + a[1][1]),
       overlap_1d(l[0][1], l[0][1] + l[1][1], b[0][1], b[0][1] + b[1][1]))];
engagements = [for (t = transfer_samples)
  for (m = [[moving_slots[0], transfer_loops_cs[0], lugs[0]], [moving_slots[1], transfer_loops_cs[1], lugs[1]]])
  engagement(m[0], m[1], t, m[2])];
min_side = min([for (e = engagements) min(e[0], e[1])]);
max_side = max([for (e = engagements) max(e[0], e[1])]);
min_overlap = min([for (e = engagements) e[2]]);
assert(min_side >= -0.01 && max_side <= 2 * fork_play + 0.01 && min_overlap >= dog_engagement_min,
       str("F2/SC-02: a fork does not hold its lug on both sides (", min_side, ", ", max_side, ", ", min_overlap, ")"));
echo("CHECK", "each fork holds its lug on both sides, both directions (F2, D-12, SC-02)",
     [min_side, max_side, min_overlap], "side gaps within", [0, 2 * fork_play], "overlap >=", dog_engagement_min, "ok");
echo("INFO", "lost motion at the start of each transfer", 2 * fork_play,
     "mm; trays sit", fork_play, "mm off their column reference, the same in both directions");

// F2: over the whole cycle, a dog never overlaps a lug, and keeps the
// running clearance from every lug that is not inside its own fork. A lug
// inside its fork may touch a dog face: it enters and leaves its fork
// sliding along the pushing dog, so the dogs need lead-in chamfers.
function fork_dogs(t) = [for (lp = transfer_loops_cs) for (k = [0 : transfer_forks_per_loop - 1])
  [fork_centre(lp[0], lp[1], k, t)[0], [for (j = [0, 1]) dog_box(transfer_dog(lp[0], lp[1], k, j, t))]]];
function in_fork(fc, l) = abs(l[0][0] + l[1][0] / 2 - fc[0]) <= fork_play + 0.01;
dog_lug_gaps = [for (t = samples) for (f = fork_dogs(t)) for (d = f[1]) for (i = occupied_slots) for (lg = lugs)
  let (l = lug_rect(i, t, lg)) [in_fork(f[0], l), rects_gap(d, l),
   overlap_1d(d[0][0], d[0][0] + d[1][0], l[0][0], l[0][0] + l[1][0]),
   overlap_1d(d[0][1], d[0][1] + d[1][1], l[0][1], l[0][1] + l[1][1])]];
max_dog_lug_overlap = max([for (g = dog_lug_gaps) min(g[2], g[3])]);
min_dog_other_lug = min([for (g = dog_lug_gaps) if (!g[0]) g[1]]);
assert(max_dog_lug_overlap <= 0.01, str("F2: a dog overlaps a lug by ", max_dog_lug_overlap, " mm"));
assert(min_dog_other_lug >= part_clearance - 0.01, str("F2: a dog passes ", min_dog_other_lug, " mm from another lug"));
echo("CHECK", "dogs never overlap a lug, and clear the other lugs (F2)", [max_dog_lug_overlap, min_dog_other_lug],
     "overlap <=", 0, "clearance >=", part_clearance, "ok");
echo("INFO", "a lug enters and leaves its fork sliding along a dog face: lead-in chamfers on the dogs");
// ADR-0028, top lug rail: over every top transfer the back lug of the
// moving tray is borne by a pin or its rail over at least rail_support_min;
// over the whole cycle the rail keeps the running clearance from every lug
// not at its level (a lug at its level slides on it or rests beside its end).
// Only the flat of the lug's underside bears: its lead-in chamfers, and the
// rail's deburred ends, do not (review N5). At the hand-over the lug's flat
// may lie on its pin and on the rail at once, bridging them: it is then
// borne over both lengths together.
function lug_on_rail(l, r) = abs(l[0][1] - (r[0][1] + r[1][1])) < 0.01
  ? max(0, overlap_1d(l[0][0] + lug_lead_in, l[0][0] + l[1][0] - lug_lead_in, r[0][0] + rail_end_chamfer, r[0][0] + r[1][0] - rail_end_chamfer)) : 0;
function lug_on_pin(l, t, lg, c) = max(concat([0], [for (p = all_pins(t, lg, c))
  if (abs(p[1] + pin_radius - l[0][1]) <= pin_support_error_max) lug_length / 2 - lug_lead_in - abs(p[0] - (l[0][0] + lug_length / 2))]));
function borne(a, b) = a > 0 && b > 0 ? a + b : max(a, b);
bearing = [for (c = [0 : run_checks ? pins_per_loop - 1 : 0]) for (t = transfer_samples)
  let (l = lug_rect(moving_slots[1], t, lugs[1])) borne(lug_on_pin(l, t, lugs[1], c), lug_on_rail(l, rails[0][1]))];
assert(min(bearing) >= rail_support_min - 0.01, str("ADR-0028: the back lug is borne over only ", min(bearing), " mm"));
echo("CHECK", "back lug of the top moving tray rests on a pin or its rail over the whole transfer, all pin cycles (ADR-0028)",
     min(bearing), ">=", rail_support_min, "ok");
rail_lug = [for (t = samples) for (i = occupied_slots) for (lg = lugs) for (r = rails)
  let (l = lug_rect(i, t, lg)) if (!(r[0] == lg && abs(l[0][1] - (r[1][0][1] + r[1][1][1])) < 0.01)) rects_gap(l, r[1])];
assert(min(rail_lug) >= part_clearance - 0.01, str("ADR-0028: a lug passes ", min(rail_lug), " mm from the top lug rail"));
// Its two standoffs (a post under the back end, a flat bar under the
// front part) cross the outboard layers: they clear every lug, pin and dog
// over the whole cycle, every column and transfer chain and sprocket (the
// standoffs lie outside every loop, so a loop's gap is the gap to its
// centre line less its outer radius), and stay under the rail.
function post_chain_gap(q) = min(concat(
  [for (lg = lugs) for (cx = [front_loop_cx(lg), back_loop_cx(lg)])
     rects_gap([[cx, loop_bottom_y(lg)], [0, loop_top_y(lg) - loop_bottom_y(lg)]], q) - (sprocket_radius + chain_half_width)],
  [for (lp = transfer_loops_cs) rects_gap([[lp[0][0] - transfer_straight / 2, lp[0][1] - transfer_radius - chain_half_width],
                                           [transfer_straight, 2 * (transfer_radius + chain_half_width)]], q)],
  [for (c = transfer_sprockets) disc_rect_gap(c, transfer_radius + chain_half_width, q)]));
post_gap = min(concat([for (q = rail_posts) post_chain_gap(q)], [for (t = samples) for (q = rail_posts) each concat(
  [for (i = occupied_slots) for (lg = lugs) rects_gap(lug_rect(i, t, lg), q)],
  [for (c = [0 : run_checks ? pins_per_loop - 1 : 0]) for (lg = lugs) for (p = all_pins(t, lg, c)) rects_gap(pin_rect(p), q)],
  [for (f = fork_dogs(t)) for (d = f[1]) rects_gap(d, q)])]));
rail_r = rails[0][1];
posts_under_rail = len([for (q = rail_posts) if (q[0][0] >= rail_r[0][0] - 0.01 && q[0][0] + q[1][0] <= rail_r[0][0] + rail_r[1][0] + 0.01
                                                 && abs(q[0][1] + q[1][1] - rail_r[0][1]) < 0.01) q]) == len(rail_posts);
assert(post_gap >= part_clearance - 0.01, str("ADR-0028: a standoff of the top lug rail passes ", post_gap, " mm from a moving part or chain"));
assert(rail_posts[0][1][0] >= post_width - 0.01 && rail_posts[1][1][1] >= post_flat_min - 0.01 && posts_under_rail,
       str("ADR-0028: the post under the top lug rail is ", rail_posts[0][1][0], " mm long, the flat bar ", rail_posts[1][1][1],
           " mm thick, or one misses the rail"));
echo("CHECK", "standoffs under the top lug rail clear lugs, pins, dogs and chains over the whole cycle, all pin cycles; post length, flat bar thickness (ADR-0028)",
     [post_gap, rail_posts[0][1][0], rail_posts[1][1][1]], ">=", [part_clearance, post_width, post_flat_min], "ok");
echo("INFO", "top lug rail standoffs: post x", [rail_posts[0][0][0], rail_posts[0][0][0] + rail_posts[0][1][0]],
     "; flat bar x", [rail_posts[1][0][0], rail_posts[1][0][0] + rail_posts[1][1][0]], "thick", rail_posts[1][1][1],
     "; unsupported rail span between them", rail_posts[0][0][0] - (rail_posts[1][0][0] + rail_posts[1][1][0]), "mm");
// The tilt bound below needs the back lug on its rail whenever the front
// lug has left its pin during a top transfer.
tilt_order = min(concat([99], [for (c = [0 : run_checks ? pins_per_loop - 1 : 0]) for (t = transfer_samples)
  let (l0 = lug_rect(moving_slots[1], t, lugs[0]), l1 = lug_rect(moving_slots[1], t, lugs[1]))
  if (lug_on_pin(l0, t, lugs[0], c) <= 0) borne(lug_on_pin(l1, t, lugs[1], c), lug_on_rail(l1, rails[0][1]))]));
assert(tilt_order >= rail_support_min - 0.01, str("ADR-0028: the front lug leaves its pin before the back lug bears (", tilt_order, " mm)"));
echo("CHECK", "top transfer: the back lug bears whenever the front lug is off its pin, all pin cycles (ADR-0028)", tilt_order, ">=", rail_support_min, "ok");
echo("CHECK", "the top lug rail clears every lug it does not bear, over the whole cycle (ADR-0028)", min(rail_lug), ">=", part_clearance, "ok");

// F1, ADR-0026, ADR-0027: lugs and pins over the whole cycle. A pin of a
// lug's own loops lying under the lug (touching its length) supports it: its
// height error is the pin top less the lug bottom (an overhanging pin
// leaves the pitch path on a sprocket). A pin of its own loops at that
// level just beside the lug (within the running clearance) is one it
// leaves or is about to land on, so it counts the same way: a high one
// would stop the lug sliding on. Every other pin, of either loop,
// keeps the running clearance from every lug (the height offset of the
// two lugs lets each pass the other loop's pins).
function pin_rect(p) = [p - [pin_radius, pin_radius], [2 * pin_radius, 2 * pin_radius]];
function all_pins(t, lg, c) = concat(front_pins(t, lg, c), back_pins(t, lg, c));
// Every pin passes every slot once in pins_per_loop cycles.
lug_pin = [for (c = [0 : run_checks ? pins_per_loop - 1 : 0]) for (t = samples) for (i = occupied_slots) for (lg = lugs) for (pl = lugs) for (p = all_pins(t, pl, c))
  let (l = lug_rect(i, t, lg), err = p[1] + pin_radius - l[0][1],
       level = pl == lg && abs(err) <= pin_support_error_max + pin_level_band
               && abs(p[0] - (l[0][0] + lug_length / 2)) <= lug_length / 2 + pin_radius + part_clearance)  // under the lug, or about to be
  level ? [0, err] : [1, rects_gap(l, pin_rect(p))]];
support_errors = [for (g = lug_pin) if (g[0] == 0) g[1]];
min_lug_pin = min([for (g = lug_pin) if (g[0] == 1) g[1]]);
assert(max([for (e = support_errors) abs(e)]) <= pin_support_error_max + 0.01,
       str("ADR-0027: a pin supports its lug ", max([for (e = support_errors) abs(e)]), " mm off"));
echo("CHECK", "support pins under the lugs, height error (ADR-0027 overhanging pins)", [min(support_errors), max(support_errors)],
     "within +-", pin_support_error_max, "ok");
assert(min_lug_pin >= part_clearance - 0.01, str("F1: a lug passes ", min_lug_pin, " mm from a pin"));
echo("CHECK", "every other pin clears every lug over the whole cycle (F1, ADR-0026)", min_lug_pin, ">=", part_clearance, "ok");

// ADR-0028, runner layer. The bottom moving tray runs on its runner over
// at least tray_support_min of the runner rail, the top one keeps its tab
// under the lip over at least as much (both span the swept depth, so these
// guard the support layout). Over the whole cycle no runner or tab enters
// the runner rail or the lip: a runner lands runner_rail_drop above the
// rail, a tab rises to hold_down_gap under the lip, and that play must
// exceed the worst pin height error found above, or a rising tray would
// jam against the lip. Lugs crossing the layer clear both.
function placed(r, p) = [p + r[0], r[1]];
tray_support = [for (t = transfer_samples) each [
  let (b = placed(tray_runner, slot_position(moving_slots[0], t))) overlap_1d(b[0][0], b[0][0] + b[1][0], runner_rail[0][0], runner_rail[0][0] + runner_rail[1][0]),
  let (b = placed(tray_tab, slot_position(moving_slots[1], t))) overlap_1d(b[0][0], b[0][0] + b[1][0], hold_down[0][0], hold_down[0][0] + hold_down[1][0])]];
assert(min(tray_support) >= tray_support_min, str("ADR-0028: a tray keeps only ", min(tray_support), " mm on its runner rail or under its lip"));
echo("CHECK", "a moving tray runs on its runner rail (bottom) or keeps its tab under the lip (top) (ADR-0028)",
     [min([for (k = [0 : 2 : len(tray_support) - 1]) tray_support[k]]), min([for (k = [1 : 2 : len(tray_support) - 1]) tray_support[k]])], ">=", tray_support_min, "ok");
layer_gaps = [for (t = samples) for (i = occupied_slots) let (p = slot_position(i, t), rn = placed(tray_runner, p), tb = placed(tray_tab, p))
  [overlap_1d(rn[0][0], rn[0][0] + rn[1][0], runner_rail[0][0], runner_rail[0][0] + runner_rail[1][0]) > 0 ? rn[0][1] - (runner_rail[0][1] + runner_rail[1][1]) : 999,
   overlap_1d(tb[0][0], tb[0][0] + tb[1][0], hold_down[0][0], hold_down[0][0] + hold_down[1][0]) > 0 ? hold_down[0][1] - (tb[0][1] + tb[1][1]) : 999]];
min_runner_gap = min([for (g = layer_gaps) g[0]]);
min_tab_gap = min([for (g = layer_gaps) g[1]]);
worst_pin_error = max([for (e = support_errors) abs(e)]);
assert(min_runner_gap >= runner_rail_drop - 0.01 && min_tab_gap >= hold_down_gap - 0.01
       && runner_rail[0][1] >= bottom_y && hold_down[0][1] + hold_down[1][1] <= top_y,
       str("ADR-0028: a runner or tab enters its rail or lip, or they leave the usable height (", min_runner_gap, ", ", min_tab_gap, ")"));
echo("CHECK", "no runner or tab enters the runner rail or the lip, both within the usable height (ADR-0028)", [min_runner_gap, min_tab_gap],
     ">=", [runner_rail_drop, hold_down_gap], "ok");
// The side frame sits on its lugs with frame_fit_play of vertical play
// (ADR-0031), which eats into both margins. At rest the runner also comes
// down by the lugs' sag on their pins, and the UHMW-PE strip grows with the
// kitchen's warmth (review N2c, ADR-0033). The tray's roll under the held
// rest load, creep included, lowers the frame and pitches it (ADR-0034):
// its runner end comes down, and the tab's end under the lip may rise.
roll_rest_cases = [roll_rest_turns(load_cog_front), roll_rest_turns(tray_depth - load_cog_front)];
roll_runner_drop = max([for (t = roll_rest_cases) for (x = [0, tray_depth]) roll_frame_drop(t, x)]);
roll_tab_rise = max(0, max([for (t = roll_rest_cases) for (x = [side_full_x, tray_depth]) -roll_frame_drop(t, x)]));
runner_margin = runner_rail_drop - worst_pin_error - frame_fit_play - lug_rest_sag - roll_runner_drop - runner_growth;
assert(runner_margin >= hold_down_margin_min,
       str("ADR-0028: the runner rail drop ", runner_rail_drop, " mm leaves ", runner_margin, " mm over the pin error, the frame's play, the lugs' sag, the tray's roll and the strip's growth: the runner would carry at rest"));
echo("CHECK", "runner rail drop over the worst pin height error, the side frame's fit play, the lugs' sag and the tray's roll at rest, and the strip's growth, so the pins carry at rest (ADR-0028, ADR-0031, ADR-0033, ADR-0034)",
     [worst_pin_error, frame_fit_play, lug_rest_sag, roll_runner_drop, runner_growth], runner_margin, ">=", hold_down_margin_min, "ok");
lip_margin = min_tab_gap - worst_pin_error - frame_fit_play - roll_tab_rise;
assert(lip_margin >= hold_down_margin_min,
       str("ADR-0028: the lip play ", min_tab_gap, " mm leaves only ", lip_margin, " mm over the pin error, the frame's play and the tab's rise from the tray's roll: a rising tray could jam"));
echo("CHECK", "lip play over the worst pin height error, the side frame's fit play and the tab's rise from the tray's roll at rest, so a rising tray cannot jam (ADR-0028, ADR-0031, ADR-0034, R-01, R-31)",
     [worst_pin_error, frame_fit_play, roll_tab_rise], lip_margin, ">=", hold_down_margin_min, "ok");
lug_layer = min([for (t = samples) for (i = occupied_slots) let (p = slot_position(i, t))
  for (r = concat([for (lg = lugs) lug_rect(i, t, lg)], [placed(tray_frame_body, p)])) min(rects_gap(r, runner_rail), rects_gap(r, hold_down))]);
assert(lug_layer >= part_clearance - 0.01, str("ADR-0028: a lug passes ", lug_layer, " mm from the runner rail or the lip"));
echo("CHECK", "lugs and the side frame between its runner and tab clear the runner rail and the lip (ADR-0028, ADR-0031)", lug_layer, ">=", part_clearance, "ok");

// ADR-0028, top transfer tilt. With its centre of mass ahead of the back
// lug, the moving tray tips forward about that lug until its tab bears on
// the lip at the tray back: the front drops. The play under the lip and
// the give of the tab and lip (tab_give) turn the tray about its back lug;
// the sag of the back lug's support (top_support_sag) turns it about its
// tab. The tray's roll (ADR-0034), the creep of the rest included, lowers
// the tray front further. The tray height keeps tilt_allowance for the
// front drop, and K-05 to the tray below holds with that tray up to the
// worst pin error high. The front lug lands on its pin as low as the drop
// at its depth plus the pin error, which the lug lead-in takes; the roll
// raises the front lug's end, and the check counts the least of that rise,
// before creep (roll_front_lug_rise_early): the plays are set for the
// stiffness the hang test measures (ADR-0034).
tilt_arm = tray_depth - lugs[1][0];
function tilt_drop(x) = (hold_down_gap + tab_give) * (lugs[1][0] - x) / tilt_arm + top_support_sag * (tray_depth - x) / tilt_arm;
tilt = atan((hold_down_gap + tab_give + top_support_sag) / tilt_arm);
front_drop = tilt_drop(0) + roll_front_drop;
front_lug_low = tilt_drop(lugs[0][0]) + worst_pin_error - roll_front_lug_rise_early;
bottom_lug_low = runner_rail_drop + worst_pin_error;   // bottom transfer: the tray settles on the runner rail
tilted_gap = min_tray_gap - front_drop - worst_pin_error;
assert(front_drop <= tilt_allowance + 0.01, str("ADR-0028: the tilted top tray drops ", front_drop, " mm at its front, over the ", tilt_allowance, " mm tilt allowance"));
assert(tilted_gap >= gap - 0.01, str("ADR-0028, K-05: the tilted top tray leaves ", tilted_gap, " mm to the tray below (that one high on its pins)"));
echo("CHECK", "tilted top tray, support give included: front drop within the tilt allowance, tray gap with the tray below high on its pins (ADR-0028, K-05)",
     [front_drop, tilted_gap], "within", [tilt_allowance, gap], "ok");
assert(max(front_lug_low, bottom_lug_low) <= lug_lead_in + 0.01,
       str("ADR-0028: a lug arrives ", max(front_lug_low, bottom_lug_low), " mm low at its pin, over the ", lug_lead_in, " mm lead-in"));
echo("CHECK", "a lug arriving low at its pin stays within the lug lead-in (ADR-0028)", [front_lug_low, bottom_lug_low], "<=", lug_lead_in, "ok");
echo("INFO", "top transfer tilt", tilt, "degrees about the back lug (lip play", hold_down_gap, "mm, tab give", tab_give, "mm, support sag", top_support_sag, "mm, over", tilt_arm,
     "mm), front drop with the tray's roll", front_drop, "mm, about", atan(front_drop / tray_depth), "degrees over the tray depth; stiffness requirements for part design and the mock-up");
// The tray's roll (ADR-0034) and what the hang test should read with the
// design stiffness (docs/02-design/top-transfer-stiffness.md, section 7).
// Its gauges are zeroed with the empty tray hanging, so they read the load
// alone, centred load_cog_front from the tray's front face. Step 6 emulates
// the top transfer from the empty tray at rest on its four bars: the extra
// front drop and the front lug's rise, before creep.
hang_turns = roll_load_turns(load_cog_front);
hang_empty = [for (k = [0, 1]) tray_mass * gravity / 2 * lug_share(0, k) * lug_u_pin / tray_roll_stiffness];  // lug_share with no load is the tray's own
hang_transfer = [for (k = [0, 1]) roll_transfer_moments[k] / tray_roll_stiffness - hang_empty[k]];
hang_back_groove = (lug_u_rail - lug_u_groove) * roll_transfer_moments[1] / tray_roll_stiffness;
hang_front_root = hang_back_groove * (lug_span + transfer_tab_lever) / transfer_tab_lever + lug_u_groove * roll_transfer_moments[0] / tray_roll_stiffness - lug_u_pin * hang_empty[0];
hang_back_root = lug_u_rail * roll_transfer_moments[1] / tray_roll_stiffness - lug_u_pin * hang_empty[1];
hang_front_drop = hang_front_root + (hang_front_root - hang_back_root) * lugs[0][0] / lug_span;
echo("INFO", "tray roll at", tray_roll_stiffness, "N mm/rad per lug root (creep", plywood_creep, "): at rest the runner end comes down", roll_runner_drop,
     "mm and the tab's end under the lip rises", roll_tab_rise, "mm; at the top transfer the tray front comes down", roll_front_drop,
     "mm more and the front lug's end rises", roll_front_lug_rise, "mm (", roll_front_lug_rise_early, "mm before creep; lug turns", roll_transfer_turns, "rad)");
echo("INFO", "hang test, the", tray_load, "kg load alone centred", load_cog_front, "mm from the tray's front face, read at once: front lug turns", hang_turns[0], "rad (root moment",
     hang_turns[0] * tray_roll_stiffness, "N mm), back lug", hang_turns[1], "rad; the side frame comes down", roll_lever * hang_turns[0], "mm at its front window and",
     roll_frame_drop(hang_turns, 0), "mm at its front end, and its back end rises", -roll_frame_drop(hang_turns, tray_depth), "mm; once crept, times", 1 + plywood_creep,
     "; step 6, from the empty tray at rest: the tray front comes down", hang_front_drop, "mm more from the roll, the lugs turn", hang_transfer, "rad");
echo("INFO", "bottom gap: a tray at a bottom place may rest", roll_runner_drop, "mm low from its roll and drops", runner_rail_drop + worst_pin_error,
     "mm onto the runner rail at the bottom transfer, under the nominal 25 mm to the carcass; the bottom places lie behind the fixed front (D-14), so that gap is not one a finger reaches (K-05)");

// Sliding forces (estimates, R-03): bottom, the tray on its runner; top,
// the back lug on its rail and the tab under the lip, with the load at the
// front of the tray, the worst case (parameters.scad). The handle force
// they need is checked in drive-train-2d.scad (K-03).
echo("INFO", "sliding force at the forks, N: bottom transfer", bottom_slide_force,
     "; top transfer", top_slide_force, "(rail", rail_force_max, "N, lip", lip_force_max, "N), with",
     tray_load + tray_mass, "kg per tray, the load's centre of gravity", load_cog_front, "mm from the tray front, friction", slide_friction,
     "(greased steel, top lug rail) and", uhmw_friction, "(plywood on UHMW-PE, runner rail and lip)");
echo("INFO", "each back lug carries up to", rail_force_max / 2, "N on its", lug_reach, "mm cantilever at the top transfer (per side), and its joint the side frame's tipping moment,",
     lip_force_max / 2 * tilt_arm / 1000, "N m per side (lip reaction on the tab arm): lug design, Step 2");
// Tipping (R-32, review N9): a lug share outside 0 to 1 means the tray
// tips off its pins; reported, not asserted, since the lip and the runner
// rail stop it at the places a hand reaches (tray-support.md section 2).
echo("INFO", "tipping (R-32): front lug's share with the load at the front wall", lug_share(0, 0), "; back lug's share with the load at the back wall", lug_share(tray_depth, 1), "; shares outside 0 to 1 tip the tray");
// At places 1 and 2 nothing stops a tray tipping (ADR-0035). It tips
// forwards about its front lug once the load's moment about that lug
// beats the tray's own: a load filling the tray's width and the item
// height against the front wall, centred halfway between the wall's inner
// face and the lug, does so only above tip_density (kg per litre). The
// tray's own centre of gravity is taken at mid-depth; the low front wall
// puts it a little behind, which makes tipping backwards somewhat easier.
tip_moment = tray_mass * (tray_depth / 2 - lugs[0][0]);
tip_inner_width = inner_width - 2 * (strip_framing + gap) - 2 * tray_wall;
tip_reach = (lugs[0][0] - tray_wall) / 2;
tip_density = tip_moment / (2 * tip_reach * tip_inner_width * item_height * tip_reach) * 1e6;
echo("INFO", "tipping at places 1 and 2 (ADR-0035, R-32):", tray_load, "kg tips the tray forwards if centred within", lugs[0][0] - tip_moment / tray_load,
     "mm of the tray's front face, which needs a load denser than", tip_density, "kg/l packed against the front wall over the tray's width and the item height");
echo("INFO", "mountings: runner rail in its base on the carcass bottom (P-04, P-06) and lip hung from the top rail, in the runner layer;",
     "top lug rail on two standoffs from the shaft plate, a post under its back end and a flat bar under its front part (checked);",
     "the guard islands inside the lug loops",
     "further standoffs at mid height must keep clear of C3 and its link chain between the columns (drive-layout-2d, ADR-0040)");
echo("INFO", "closing gaps of the transfer supports and their guard (ADR-0023, ADR-0028): runner landing on the runner rail,",
     "tab rising under the lip and passing the lip ends, back lug reaching the top lug rail ends, front lug passing under the",
     "rail's flat-bar standoff and rising to", part_clearance, "mm under it at the back top place (", part_clearance - worst_pin_error,
     "mm with a high pin; the lip stops the tray first): all in the strip layers outboard of the guard sheet, which covers them",
     "(only the lugs pass its slots). The rail-end and flat-bar nips lie at the edge of a lug slot, about",
     guard_thickness + width_clearance + runner_width + width_clearance, "mm behind the guard's outer face:",
     "the slot width along the lug paths is a guard design input (ADR-0023, Step 2)");

// F2, ADR-0026: lugs reach through the transfer-loop width layer, so no lug
// meets a transfer chain or sprocket, nor the brackets under the bottom
// transfer shafts (plan view: those shafts sit inside the column loops).
transfer_band = [for (lp = transfer_loops_cs)
  [[lp[0][0] - transfer_straight / 2, lp[0][1] - transfer_radius - chain_half_width], [transfer_straight, 2 * (transfer_radius + chain_half_width)]]];
function disc_rect_gap(c, r, l) = let (dx = max(l[0][0] - c[0], c[0] - (l[0][0] + l[1][0]), 0),
                                      dy = max(l[0][1] - c[1], c[1] - (l[0][1] + l[1][1]), 0)) sqrt(dx * dx + dy * dy) - r;
bracket_rects = bottom_shaft_brackets;
lug_transfer = [for (t = samples) for (i = occupied_slots) for (lg = lugs) let (l = lug_rect(i, t, lg))
  min(concat([for (b = transfer_band) rects_gap(b, l)], [for (c = transfer_sprockets) disc_rect_gap(c, transfer_radius + chain_half_width, l)],
             [for (b = bracket_rects) rects_gap(b, l)]))];
// The dog height is derived from the running clearance, so with the
// derived values this gap is the running clearance itself; the check
// guards a change of the transfer loop positions or of the dog height.
assert(min(lug_transfer) >= part_clearance - 0.01, str("F2: a lug passes ", min(lug_transfer), " mm from a transfer chain, sprocket or bracket"));
echo("CHECK", "lugs clear the transfer chains, sprockets and shaft brackets (F2, ADR-0026)", min(lug_transfer), ">=", part_clearance, "ok");

// ADR-0026: each lug stands on the tray side wall, below its sloping edge.
// The plywood above each lug slot, slot play included, across the slot's
// length: the wall's sloping edge, or its boss over the slot, which must
// stay within the tray height (ADR-0031, review P5). The boss is built to
// give wall_above_slot_min, so this guards the construction: it fails when
// the boss would rise past the tray height (review N10).
lug_wall_margin = min([for (lg = lugs) for (x = [lg[0] - lug_length / 2 - lug_slot_play, lg[0], lg[0] + lug_length / 2 + lug_slot_play])
  wall_top(x) - (lg[1] + lug_thickness + lug_slot_play)]);
assert(lug_wall_margin >= wall_above_slot_min - 0.01, str("ADR-0031: only ", lug_wall_margin, " mm of tray wall above a lug slot"));
echo("CHECK", "plywood above every lug slot, with its boss on the sloping edge, at least the least wall edge (ADR-0026, ADR-0031)", lug_wall_margin, ">=", wall_above_slot_min, "ok");


// K-16, K-19, R-25, SC-07: the tray at the front top place.
front_top_floor = place_bottom(places_per_column - 1) + tray_wall;
assert(front_top_floor >= k16_low && front_top_floor <= k16_high, "K-16: the front top tray is out of the operable range");
echo("CHECK", "front top tray floor height (K-16)", front_top_floor, "within", [k16_low, k16_high], "ok");
assert(reach <= reach_limit + 0.01, str("K-19: reach ", reach, " mm exceeds ", reach_limit, " mm"));
echo("CHECK", "reach to the back of the front top tray (K-19, R-25)", reach, "<=", reach_limit, "ok");
opening = top_y - front_top_floor;
needed = item_height + (front_wall_height - tray_wall) + hand_allowance;
assert(needed <= opening, str("SC-07: an item cannot be lifted over the front wall (", needed, " > ", opening, ")"));
echo("CHECK", "an item can be lifted over the front wall at the front top place (SC-07)", needed, "<=", opening, "ok");

// ADR-0023: at the front top place the forks of the top loop stay behind
// the full-height part of the side wall.
assert(side_full_x <= top_loop_front_x - (front_column_x + fork_play) - part_clearance + 0.01,
       "ADR-0023: the top transfer forks pass above the sloping side wall");
echo("CHECK", "top transfer forks behind the full-height side wall at the front top place (ADR-0023)",
     side_full_x, "from the tray front", "ok");
echo("INFO", "top transfer loop rises above the tray side wall by", top_transfer_high - (top_y - gap),
     "mm in the 25 mm gap under the top rail: a fixed guard there (plan view)");

// F5: flap swing under the worktop (ADR-0024).
flap_radius = sqrt(front_thickness * front_thickness + flap_height * flap_height);
flap_swing_clearance = worktop_bottom_y - (flap_bottom_y + flap_radius);
assert(flap_swing_clearance >= 0, str("F5: the flap hits the worktop by ", -flap_swing_clearance, " mm"));
echo("CHECK", "flap swing under the worktop (F5)", flap_swing_clearance, ">=", 0, "ok");

// Information for the design document.
echo("INFO", "tray depth", tray_depth, "gap between columns", column_gap, "back gap", back_gap, "stroke", stroke, "=", transfer_links_per_stroke, "links", "pitch", pitch);
echo("INFO", "transfer sprockets", transfer_sprocket_teeth, "teeth, pitch diameter", transfer_sprocket_diameter, "; transfer loop", transfer_forks_per_loop * transfer_links_per_stroke, "links");
echo("INFO", "item height", item_height, "(ADR-0029: the drive sits in the side strips, no carrier room per place)");
echo("INFO", "column loops of", pins_per_loop * links_per_pitch, "links: odd, closed with a catalogue offset link (ADR-0027)");
echo("INFO", "pin positions follow their one-attachment brackets (ADR-0027); the bracket and attachment outlines (K2, 8.9 mm, S-78) are drawn in Step 2 part design");
echo("INFO", "pitch", pitch, "=", links_per_pitch, "links of 08B; sprocket", sprocket_teeth, "teeth, pitch diameter", sprocket_diameter, "(ADR-0026)");
echo("INFO", "open flap stands out from the front face by", front_thickness);
// Crossings in the side view: pairs that only separate width layers keep apart.
function box_circle(c, r) = [[c[0] - r, c[1] - r], [2 * r, 2 * r]];
transfer_boxes = [for (lp = transfer_loops_cs)
  [[lp[0][0] - transfer_half, lp[0][1] - transfer_reach], [2 * transfer_half, 2 * transfer_reach]]];
sprocket_names = ["front bottom", "front top", "back bottom", "back top"];   // order of column_sprockets per lug
for (a = [0, 1]) for (k = [0 : len(column_sprockets) - 1]) let (tb = transfer_boxes[a], sb = box_circle(column_sprockets[k], chain_outer),
     dx = overlap_1d(tb[0][0], tb[0][0] + tb[1][0], sb[0][0], sb[0][0] + sb[1][0]),
     dy = overlap_1d(tb[0][1], tb[0][1] + tb[1][1], sb[0][1], sb[0][1] + sb[1][1]))
  if (dx > 0 && dy > 0)
    echo("INFO", str(a == 0 ? "bottom" : "top", " transfer loop crosses the ", sprocket_names[k % 4], " column sprocket of the ",
                     floor(k / 4) == 0 ? "front" : "back", " lug"),
         "overlap depth", dx, "height", dy, ": separate width layers needed");
echo("INFO", "forks cross the support pin under the lug at each end of a transfer: separate width layers needed");
echo("INFO", "nips and their guards (ADR-0023): 4 column sprockets and 4 transfer sprockets (envelopes drawn);",
     "chain strands, pins against lugs and dogs against lugs in the side strips (fixed strip guards, plan view);",
     "top loop above the tray side wall (fixed guard under the top rail, plan view);",
     "the transfer supports' gaps listed above (guard sheet of the strip);",
     "flap against the fixed front and carcass (hinge design, Step 2); in the side view the guard discs",
     "overlap the lug paths: they cover the sprockets from the outer side, in their own width layer");
echo("INFO", "a tray pushed by hand at the front top place could drive the top transfer loop back:",
     "the handle lock of ADR-0023 must also hold the transfers while the flap is open");


// --- Drawing ---
layer(0, colour_carcass) carcass();
layer(0, colour_worktop) worktop();
layer(1, colour_front) fixed_front();
layer(8, colour_flap) flap();
trays(cycle, phase);
column_loops(phase);
transfer_loops(phase);
transfer_rails();
guards();
if (show_legend) legend();

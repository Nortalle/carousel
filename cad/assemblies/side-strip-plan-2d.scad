// Plan view of the left side strip: the layers across the width (from the
// carcass side towards the tray) for the two column options of F1, with
// the transfer loops of F2-A. Option A: one loop per side, a support pin
// under one lug at mid-depth, vertical guides against tilting. Option A2:
// two loops per side, offset in depth, the tray held at two lugs at two
// heights (diagonal hold), no guides. The view is a schematic top view at
// the bottom place: depth to the right, width upwards; each band is a
// width layer, with the parts in it drawn at their depth.
//
// Traces to: SC-08 (closing gaps), SC-11 (usable volume, K-02, checked); F1, F2 of
// docs/02-design/mechanism.md; ADR-0020, ADR-0023, ADR-0025, ADR-0026,
// ADR-0027, ADR-0028 (transfer supports: top lug rail, runner layer),
// ADR-0029 (framing strip of 84 mm, K-02 at 24 %), ADR-0031 (A2 stack from
// parameters.scad, runner layer of side frame and brackets); K-05; Q-04,
// Q-09; R-01, R-22. Sources: S-74, S-76 (drive widths), S-78 to S-80 (chain parts).
//
// Estimates used (see cad/lib/parameters.scad): shaft plate, width
// clearance, pin bearing, guide, bracket and shaft sizes, pulley flanges,
// lug positions of A2, top lug rail width (rail_width), runner layer width
// (runner_width), lug reach (lug_reach, checked against the stack),
// reference inner depth (reference_inner_depth, the base of K-02).
//
// Render:
//   openscad --hardwarnings -o build/side-strip-plan-2d.png --projection=o \
//     --camera=0,0,0,0,0,0,2000 --viewall --autocenter --imgsize=2400,1600 \
//     --colorscheme=Tomorrow cad/assemblies/side-strip-plan-2d.scad
// Checks only: openscad --hardwarnings -o build/side-strip-plan-2d.echo cad/assemblies/side-strip-plan-2d.scad
// OpenSCAD exits 0 on a failed assert: look for "ERROR:" in the output.
// Breaking runs: -D 'a2_lug_rise=15' (A2 lugs hit the other loop's pins),
// -D 'a2_lug_front_x=90' (A2 loops overlap in the side view),
// -D 'a2_lug_rise=30' (the upper lug leaves the range of the top transfer loop),
// -D 'k02_target=0.25' (K-02), -D 'strip_framing=80' (ADR-0029 strip),
// -D 'top_frame_bar=[30, 4]' (S5, the top frame within K-02's margin),
// -D 'top_frame_plate=[40, 90]' (ADR-0036, the corner plates within K-02's margin).

include <../lib/kinematics.scad>   // includes parameters.scad

// --- Presentation constants ---
label_size = 6;
legend_dx = 150;
panel_dy = 160;
layer_step = 0.2;

// --- Colours (same kinds as side-view-2d.scad) ---
// The kinds of part shared with the other models come from colours.scad;
// these are the plan view's own.
colour_tray_plan = [0.91, 0.53, 0.37];        // the tray wall, seen from above
colour_guard_plan = [0.6, 0.6, 0.6, 0.6];     // the guard sheet, seen edge on
colour_guide = "#7a6fb0";
colour_gap = [0.85, 0.92, 1, 1];
colour_standoff = "#2f4f7f";
include <../lib/colours.scad>

module layer(z, c) { color(c) translate([0, 0, z * layer_step]) linear_extrude(layer_step) children(); }

// --- Stacks: [name, width, kind] from the carcass side ---
column_w = drive_widths[column_drive][1];
transfer_w = drive_widths[transfer_drive][1];

// Side-view geometry per option, from kinematics.scad: column loops follow
// the lugs; each transfer loop sits at the lug it drives (option A: the one
// lug; A2: bottom loop at the lower front lug, top loop at the upper back lug).
function option_lugs(option) = option == "A" ? [[lug_x, lug_height]] : lugs;
function lug_depths(option) = [for (lg = option_lugs(option)) lg[0]];
function column_loops_of(option) = [for (lg = option_lugs(option))   // [centre x, bottom y, top y]
  each [[front_loop_cx(lg), loop_bottom_y(lg), loop_top_y(lg)], [back_loop_cx(lg), loop_bottom_y(lg), loop_top_y(lg)]]];
function column_loop_xs(option) = [for (c = column_loops_of(option)) c[0]];
function driven(option) = option == "A" ? [[lug_x, lug_height], [lug_x, lug_height]] : lugs;
function transfer_sprockets(option) = let (d = driven(option))
  [for (k = [0, 1]) let (c = k == 0 ? bottom_transfer_c_for(d[0]) : top_transfer_c_for(d[1]))
   for (e = [-1, 1]) c + [e * transfer_straight / 2, 0]];

// Transfer shafts: a transfer sprocket whose shaft would cross a column
// sprocket or the column chain band cannot take its shaft from the carcass
// side; it needs a bracket from the bottom or top rail, inboard of the
// transfer layer.
function stadium_distance(p, cx, y0, y1) = norm(p - [cx, min(max(p[1], y0), y1)]);  // to the loop's centre line
function shaft_hits_column(p, option) =
  max([for (cl = column_loops_of(option))
       let (cx = cl[0], yc = min(max(p[1], cl[1]), cl[2]), d = stadium_distance(p, cx, cl[1], cl[2]))
       ((p[1] != yc && d < sprocket_radius + chain_half_width + shaft_radius)
        || abs(d - sprocket_radius) < chain_half_width + pin_radius + shaft_radius) ? 1 : 0]) == 1;
function shafts_blocked(option) = [for (p = transfer_sprockets(option)) shaft_hits_column(p, option)];
function needs_bracket(option) = max([for (b = shafts_blocked(option)) b ? 1 : 0]) == 1;

// A2 is the stack of parameters.scad (ADR-0031), turned to start from the
// carcass side, without the gap; option A keeps its own.
function stack(option) = option == "A2" ? [for (i = [len(a2_layers_from_tray) - 1 : -1 : 1]) a2_layers_from_tray[i]]
  : concat(
  [["shaft plate", shaft_plate, "fixed"], ["column loop", column_w, "chain"], ["", width_clearance, "clear"],
   ["pins under lugs", pin_bearing, "pins"], ["", width_clearance, "clear"],
   ["transfer loop and forks", transfer_w, "transfer"]],
  needs_bracket(option) ? [["", width_clearance, "clear"], ["transfer shaft brackets", bracket_width, "fixed"]] : [],
  [["", width_clearance, "clear"], ["vertical guides", guide_width, "guide"]],
  // ADR-0023: sheet guards over the inner layers, in their own width layer,
  // slotted along the lug paths.
  [["", width_clearance, "clear"], ["guards (slotted for lugs)", guard_thickness, "guard"]]);
function stack_width(s) = len(s) == 0 ? 0 : s[len(s) - 1][1] + stack_width([for (i = [0 : len(s) - 2]) s[i]]);
function strip_needed(option) = stack_width(stack(option));
function tray_width(option) = inner_width - 2 * (strip_needed(option) + gap);

// --- Checks ---
for (o = ["A", "A2"]) {
  echo("INFO", str("option ", o, ": transfer shafts blocked by a column loop (bottom front, bottom back, top front, top back)"), shafts_blocked(o));
  if (needs_bracket(o) && o == "A") echo("INFO", str("option ", o, ": blocked shafts take brackets from the bottom or top rail, clear of the lug paths;"),
    "without them the strip is", strip_needed(o) - bracket_width - width_clearance, "mm");
  if (o == "A2") echo("INFO", "option A2: the bracket layer also carries the top lug rail (ADR-0028), so it stays",
    "even without shaft brackets;", max(bracket_width, rail_width), "mm wide; the runner layer adds", runner_width + width_clearance, "mm");
}

// A2: the two loops of one column must not overlap in the side view, so
// both share one width layer; each lug passes the other loop's resting
// pins with the running clearance thanks to the height offset.
a2_loop_spacing = a2_lug_back_x - a2_lug_front_x;
a2_loop_needed = 2 * (sprocket_radius + chain_half_width) + part_clearance;
assert(a2_loop_spacing >= a2_loop_needed, str("A2: the two loops of a column overlap in the side view (", a2_loop_spacing, " < ", a2_loop_needed, ")"));
echo("CHECK", "A2: loops of one column apart in the side view, one width layer", a2_loop_spacing, ">=", a2_loop_needed, "ok");
a2_rise_needed = lug_thickness + 2 * pin_radius + part_clearance;
assert(a2_lug_rise >= a2_rise_needed, str("A2: a lug passes the other loop's pins too closely (rise ", a2_lug_rise, " < ", a2_rise_needed, ")"));
echo("CHECK", "A2: height offset between the two lugs clears the other loop's pins", a2_lug_rise, ">=", a2_rise_needed, "ok");
// A2: each lug lies in the height range where the transfer loop that
// drives it fits (the range of side-view-2d.scad: the bottom loop needs the
// driven lug at least lug_low_limit up, the top loop at most lug_high_limit).
lug_low_limit = lugs[0][1] - (bottom_transfer_c[1] - transfer_radius - dog_height - chain_half_width - bottom_y);
lug_high_limit = lugs[1][1] + (top_y - (top_transfer_c[1] + transfer_radius + dog_height + chain_half_width));
a2_lug_high = a2_lug_low + a2_lug_rise;
assert(a2_lug_low >= lug_low_limit && a2_lug_high <= lug_high_limit,
       str("A2: a lug leaves the range of its transfer loop (", a2_lug_low, ", ", a2_lug_high, " within ", lug_low_limit, " to ", lug_high_limit, ")"));
echo("CHECK", "A2: lower lug fits the bottom transfer loop, upper lug the top one", [a2_lug_low, a2_lug_high], "within", [lug_low_limit, lug_high_limit], "ok");
echo("INFO", "A2 margins (estimates): lower lug", a2_lug_low - lug_low_limit, "upper lug", lug_high_limit - a2_lug_high,
     "rise over the pin clearance", a2_lug_rise - (lug_thickness + 2 * pin_radius + part_clearance));
// The lug that a loop does not drive stays clear of it: the upper lug sits
// above the bottom dogs' tips, the lower lug below the top dogs' tips.
assert(a2_lug_high >= a2_lug_low + lug_thickness + part_clearance, "A2: the upper lug meets the bottom dogs");
echo("CHECK", "A2: the lug a transfer loop does not drive clears its dogs", a2_lug_rise - lug_thickness, ">=", part_clearance, "ok");
a2_fork_reach = fork_half + dog_length / 2 + lug_length / 2 + part_clearance;
assert(a2_loop_spacing >= a2_fork_reach && stroke - a2_loop_spacing >= a2_fork_reach, "A2: a fork comes near the second lug");
echo("CHECK", "A2: forks clear the second lug in depth", [a2_loop_spacing, stroke - a2_loop_spacing], ">=", a2_fork_reach, "ok");
a2_front_loop_front = front_column_x + a2_lug_front_x - 2 * sprocket_radius - chain_half_width;
a2_back_loop_back = back_column_x + a2_lug_back_x + 2 * sprocket_radius + chain_half_width;
assert(a2_front_loop_front >= usable_front_x && a2_back_loop_back <= usable_back_x, "A2: a loop leaves the usable depth");
echo("CHECK", "A2: loops within the usable depth", [a2_front_loop_front - usable_front_x, usable_back_x - a2_back_loop_back], ">=", 0, "ok");

// Volume (K-02, SC-11): the inner volumes of all trays up to the item
// height, against the reference cabinet's inner volume (framing: inner
// width x usable inner depth x usable height, about 0.201 m3).
// The base is fixed (ADR-0029): it does not follow the usable depth.
// Items count at full height because side-view-2d.scad checks that they
// lift over the front wall at the front top place (SC-07).
reference_volume = inner_width * reference_inner_depth * usable_height;
function usable_ratio(w) = tray_count * (w - 2 * tray_wall) * (tray_depth - 2 * tray_wall) * item_height / reference_volume;
for (o = ["A", "A2"]) for (cd = [0 : len(drive_widths) - 1]) for (td = [0 : len(drive_widths) - 1])
  let (n = strip_needed(o) - column_w - transfer_w + drive_widths[cd][1] + drive_widths[td][1],
       w = inner_width - 2 * (n + gap))
  echo("INFO", str("option ", o, ", columns ", drive_widths[cd][0], ", transfers ", drive_widths[td][0]),
       "strip", n, "tray width", w, "usable volume", usable_ratio(w), "of the reference cabinet, with items of", item_height, "mm");
// K-02 on the tray of the wider of the needed strip and the framing strip.
a2_volume = usable_ratio(inner_width - 2 * (max(strip_needed("A2"), strip_framing) + gap));
assert(a2_volume >= k02_target, str("K-02: option A2 stores ", a2_volume, " of the reference cabinet, under ", k02_target));
echo("CHECK", "usable volume of option A2 in the reference cabinet (K-02, SC-11)", a2_volume, ">=", k02_target, "ok");
// The trays' steel top frame (S5, ADR-0034): what share of a tray's
// inner volume it may take before K-02 fails, against the flat bar laid on
// the side and back walls' top edges (the walls cut lower by its thickness,
// so the tray keeps its height), which overhangs the inner volume by its
// width less the wall, over its thickness; an angle of the same width set
// in the top inner corners shown for comparison.
a2_tray_inner = [inner_width - 2 * (max(strip_needed("A2"), strip_framing) + gap) - 2 * tray_wall, tray_depth - 2 * tray_wall];
frame_runs = 2 * a2_tray_inner[1] + a2_tray_inner[0];
frame_bar_share = frame_runs * (top_frame_bar[0] - tray_wall) * top_frame_bar[1] / (a2_tray_inner[0] * a2_tray_inner[1] * item_height);
frame_angle_share = (frame_runs - 2 * top_frame_bar[0]) * top_frame_bar[0] * top_frame_bar[0] / (a2_tray_inner[0] * a2_tray_inner[1] * item_height);
// ADR-0036: the two corner plates lie under the bars, inside the tray where
// they leave the walls' tops.
frame_plate_inside = top_frame_plate[0] * top_frame_plate[1] - top_frame_plate[0] * tray_wall - tray_wall * (top_frame_plate[1] - tray_wall);
frame_plate_share = 2 * frame_plate_inside * top_frame_plate_bar[1] / (a2_tray_inner[0] * a2_tray_inner[1] * item_height);
assert(frame_bar_share + frame_plate_share <= 1 - k02_target / a2_volume, str("S5: the trays' top frame takes ", frame_bar_share + frame_plate_share, " of a tray, over what K-02 leaves"));
echo("CHECK", "trays' top frame, its bars and corner plates, within what K-02 leaves of a tray's inner volume (S5, ADR-0034, ADR-0036, K-02)",
     [frame_bar_share, frame_plate_share], frame_bar_share + frame_plate_share, "<=", 1 - k02_target / a2_volume,
     "ok; an angle in the top inner corners would take", frame_angle_share);
echo("INFO", "against the usable depth of the design (", usable_depth, "mm) instead of the fixed base, A2 stores",
     a2_volume * reference_inner_depth / usable_depth, "; K-02 is defined on the fixed base");
assert(strip_needed("A2") <= strip_framing, str("ADR-0029: option A2 needs a strip of ", strip_needed("A2"), " mm, over the framing's ", strip_framing));
echo("CHECK", "option A2 fits the framing's side strip (ADR-0029)", strip_needed("A2"), "<=", strip_framing, "ok");
for (o = ["A", "A2"]) {
  over = strip_needed(o) - strip_framing;
  echo("INFO", str("option ", o, " needs a strip of"), strip_needed(o), "mm against", strip_framing, ": tray width", tray_width(o),
       over > 0 ? "(over the framing strip)" : "");
}
echo("INFO", "pins reach", width_clearance + pin_bearing, "mm beyond the chain, on fablab brackets bolted each to one K2 attachment",
     "(one on every outer link, S-78; ADR-0027)");
a2_lug_reach = gap + strip_needed("A2") - shaft_plate - column_w - width_clearance;
assert(abs(lug_reach - a2_lug_reach) <= 1, str("the lug reach estimate ", lug_reach, " mm differs from the A2 stack's ", a2_lug_reach, " mm"));
echo("CHECK", "lug reach used by the side view's load lines matches the A2 stack (within 1 mm)", [lug_reach, a2_lug_reach], "ok");
echo("INFO", "lugs reach across the gap and the inner layers to the pins:",
     gap + strip_needed("A") - shaft_plate - column_w - width_clearance, "mm (A),",
     gap + strip_needed("A2") - shaft_plate - column_w - width_clearance, "mm (A2): bending to check with the tray design");
echo("INFO", "the lug paths cross the inner layers: guards there need slots along the lug paths (ADR-0023)");
echo("INFO", "A2: the motion of both lugs against the pins, transfer loops and shaft brackets is checked in side-view-2d.scad");

// --- Drawing: two panels, A above A2 ---
function band_y(s, i) = i == 0 ? 0 : band_y(s, i - 1) + s[i - 1][1];
// Label heights: centred on their band, pushed up so that thin bands'
// labels do not overlap (unnamed bands keep the previous height).
label_gap = 1.6 * label_size;
function label_ys(s, i = 0, last = -1e9) = i >= len(s) ? []
  : let (want = band_y(s, i) + s[i][1] / 2 - label_size / 2,
         y = s[i][0] == "" ? last : max(want, last + label_gap))
    concat([y], label_ys(s, i + 1, s[i][0] == "" ? last : y));
module band_parts(kind, y, w, option) {
  if (kind == "fixed") layer(0, colour_carcass_side) translate([usable_front_x, y]) square([usable_depth, w]);
  if (kind == "chain") {
    for (x = column_loop_xs(option)) layer(1, colour_chain) translate([x - sprocket_radius - chain_half_width, y]) square([2 * (sprocket_radius + chain_half_width), w]);
  }
  if (kind == "pins") {
    for (x = [for (lg = option_lugs(option)) each [front_strand_x(lg), back_strand_x(lg)]]) layer(4.5, colour_pin) translate([x - pin_radius, y - width_clearance]) square([2 * pin_radius, w + width_clearance]);
  }
  if (kind == "transfer")
    for (p = [0, 2]) let (ts = transfer_sprockets(option))
      layer(1 + p / 10, colour_transfer) translate([ts[p][0] - transfer_radius, y + p / 2 * w / 2])
        square([ts[p + 1][0] - ts[p][0] + 2 * transfer_radius, w / 2]);
  // Runner layer (ADR-0028): the fixed runner rail over the depth that a
  // transferring tray sweeps (lower half), and the runners of the two trays
  // drawn, which move with their trays (upper half); the lip at the top
  // place lies in the same layer, over the same depth from the tab start.
  if (kind == "runner") {
    layer(1, colour_rail) translate([support_span[0], y]) square([support_span[1] - support_span[0], w / 2]);
    for (x0 = [front_column_x + fork_play, back_column_x - fork_play])
      layer(1, colour_runner) translate([x0, y + w / 2]) square([tray_depth, w / 2]);
  }
  // Bracket and rail layer (A2): the shaft brackets of the bottom transfer
  // at their depths, and the top lug rail over its depth (at the top place).
  if (kind == "rail") {
    for (x = [for (p = transfer_sprockets(option)) if (p[1] < bottom_y + pitch) p[0]])
      layer(1, colour_carcass_side) translate([x - bracket_depth / 2, y]) square([bracket_depth, w]);
    layer(1.2, colour_rail) translate([rails[0][1][0][0], y]) square([rails[0][1][1][0], w]);
  }
  if (kind == "guard") layer(6, colour_guard_plan) translate([usable_front_x, y]) square([usable_depth, w]);
  if (kind == "guide")
    for (x = [front_column_x, back_column_x]) for (e = [0, tray_depth])
      layer(1, colour_guide) translate([x + e - guide_width / 2, y]) square([guide_width, w]);
}
module panel(option) {
  s = stack(option);
  total = stack_width(s);
  layer(0, colour_carcass_side) translate([usable_front_x, -board_thickness]) square([usable_depth, board_thickness]);
  ly = label_ys(s);
  for (i = [0 : len(s) - 1]) {
    y = band_y(s, i);
    band_parts(s[i][2], y, s[i][1], option);
    if (s[i][0] != "") layer(5, "black") translate([usable_back_x + label_size, ly[i]])
      text(str(s[i][0], " ", s[i][1]), size = label_size);
  }
  // A2: the standoffs of the top lug rail cross the outer layers to the
  // shaft plate, at their depths (side-view-2d.scad checks them).
  if (option == "A2") {
    rail_band = [for (i = [0 : len(s) - 1]) if (s[i][2] == "rail") i][0];
    for (q = rail_posts) layer(3, colour_standoff) translate([q[0][0], shaft_plate]) square([q[1][0], band_y(s, rail_band) - shaft_plate]);
  }
  layer(0, colour_gap) translate([usable_front_x, total]) square([usable_depth, gap]);
  layer(5, "black") translate([usable_back_x + label_size, total + gap / 2 - label_size / 2]) text(str("gap K-05 ", gap), size = label_size);
  // Trays at the bottom place (front) and its neighbour (back), and their lugs.
  lugs = lug_depths(option);
  for (x0 = [front_column_x + fork_play, back_column_x - fork_play]) {
    layer(2, colour_tray_plan) translate([x0, total + gap]) square([tray_depth, tray_wall]);
    for (l = lugs) layer(4, colour_lug)
      translate([x0 + l - lug_length / 2, shaft_plate + column_w + width_clearance])
        square([lug_length, total + gap - shaft_plate - column_w - width_clearance]);
  }
  layer(5, "black") translate([usable_front_x, total + gap + tray_wall + label_size])
    text(str("option ", option, ": strip ", total, " mm (framing ", strip_framing, "), tray width ", tray_width(option)), size = label_size * 1.3);
  // Framing strip edge, on top.
  layer(9, "red") translate([usable_front_x, strip_framing]) square([usable_depth, 1]);
}
module legend() {
  items = [[colour_carcass_side, "fixed: carcass side, shaft plate, brackets"], [colour_chain, "column loops (top view)"],
           [colour_pin, "support pins"], [colour_lug, "tray lugs"], [colour_transfer, "transfer loops: bottom (lower half), top (upper half)"],
           [colour_guide, "vertical guides (A)"], [colour_rail, "runner rail (A2, ADR-0028; the lip above, same layer)"],
           [colour_runner, "tray runners, moving with the trays (A2)"],
           [colour_standoff, "top lug rail and its standoffs to the shaft plate, at the top place (A2; placed clear of moving parts in the side view)"], [colour_guard_plan, "guards"], [colour_gap, "25 mm gap of K-05"], [colour_tray_plan, "tray side wall"]];
  for (j = [0 : len(items) - 1]) {
    layer(7, items[j][0]) translate([usable_back_x + legend_dx, panel_dy + 60 - j * 2 * label_size]) square([label_size, label_size]);
    layer(7, "black") translate([usable_back_x + legend_dx + 2 * label_size, panel_dy + 60 - j * 2 * label_size]) text(items[j][1], size = label_size);
  }
}
legend();
translate([0, panel_dy]) panel("A");
panel("A2");
layer(5, "black") translate([usable_front_x, -board_thickness - 3 * label_size])
  text(str("columns: ", drive_widths[column_drive][0], ", transfers: ", drive_widths[transfer_drive][0], "; red line: framing strip ", strip_framing, " mm"), size = label_size * 1.2);

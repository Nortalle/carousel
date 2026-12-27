// Drive train of the stepwise paternoster: handle, selector lever, worm and
// column line (a link chain to the middle coupler C3, the couplers C1 and
// C2) to the column loops, and the transfer line's ratio to the transfer loops, with the
// handle force of each motion (K-03, with the design margin of ADR-0030)
// and the time to bring any tray to the front (K-01). A 2D diagram of the
// chain of parts and a bar of the time budget; checks run on every render
// and print CHECK / INFO lines; a failed check stops with ERROR.
// Assumptions: one worm per side, the two linked by a chain behind the
// back trays (ADR-0039); the handle reaches the worm shafts through a
// chain, and the far side's worm may carry nearly all the load; each wheel
// turns its side's loops through a link chain to the middle coupler C3 and
// the couplers C1 and C2, a backing guide behind each strand at a mesh, so
// the two columns' weights meet in the couplers (ADR-0040; a 1:16 worm, ADR-0041, and
// a 160 mm crank, ADR-0045; the wheel's
// torque is column_wheel_torque in parameters.scad, its turns a step
// wheel_turns_per_step); the transfer loops run through the transfer line
// of ADR-0043 (transfer_efficiency, its longest path), not through the worm.
//
// Traces to: SC-03, SC-04, SC-05, SC-06; F3, F4 of
// docs/02-design/mechanism.md; ADR-0020, ADR-0021, ADR-0022, ADR-0025,
// ADR-0027, ADR-0028, ADR-0030, ADR-0039, ADR-0040, ADR-0041, ADR-0043, ADR-0044,
// ADR-0045; D-13, D-17; K-01, K-03,
// K-18; R-03, R-24, R-27, R-28, R-30, R-37, R-38; S-72 (worm efficiency), S-82 (worm set).
//
// Estimates used (see cad/lib/parameters.scad): handle speed, handle-side,
// column-drive (coupler mesh, backing friction, mesh separation) and
// transfer efficiencies, the worm's starting friction,
// chain friction, lever action time, tray load, mass and sliding
// friction, the load's centre of gravity, lug positions.
//
// Breaking runs (each must stop with ERROR):
//   -D 'worm_ratio=12'            (no such wheel in S-82: its rating is unknown)
//   -D 'worm_friction_start=0.21' (column force over the K-03 margin)
//   -D 'backing_friction=0.17'    (wheel torque over its rating: rollers dragging on the backing guides; sliding, 0.15, passes the rating but not the K-03 margin)
//   -D 'backing_friction=0.09'    (column force over the K-03 margin)
//   -D 'transfer_ratio=1.2'       (transfer force over the K-03 margin)
//   -D 'slide_friction=0.3'       (transfer force over the K-03 margin: a dry top lug rail)
//   -D 'uhmw_friction=0.3'        (transfer force over the K-03 margin)
//   -D 'handle_speed=0.9'         (K-01: 74.0 s)
//   -D 'worm_diameter=20'         (lead angle over the running friction angle, R-28)
//   -D 'worm_wheel_rating=8'      (wheel torque over the rating)
//   -D 'worm_ratio=14.5'          (not a whole number of wheel teeth)
//   -D 'transfer_sprocket_teeth=9' (a stroke ends part way through a shaft turn)
// The cycles check follows next_state in kinematics.scad: no parameter
// breaks it, only a change to the cycle.
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/drive-train-2d.png --projection=o \
//     --camera=790,40,0,0,0,0,1900 --imgsize=1600,700 \
//     --colorscheme=Tomorrow cad/assemblies/drive-train-2d.scad

include <../lib/kinematics.scad>   // includes parameters.scad

// --- Cycles to bring a tray to the front top place (slot 3) ---
// Forward, a tray in slot s reaches slot 3 after n(s) cycles of
// next_state; backward after 6 - n(s), as the trays form one ring.
front_slot = places_per_column - 1;
function slot_of(state, tray) = search(tray, state)[0];
function cycles_forward(tray, n = 0) =
  n > tray_count ? undef : slot_of(state_at(n), tray) == front_slot ? n : cycles_forward(tray, n + 1);
forward = [for (t = [0 : tray_count - 1]) cycles_forward(t)];
shorter = [for (n = forward) min(n, tray_count - n)];
longer = [for (n = forward) n == 0 ? 0 : max(n, tray_count - n)];
cycles_short = max(shorter);
cycles_long = max(longer);

// --- Turns of the handle ---
column_turns = worm_ratio * wheel_turns_per_step;                       // per step: the wheel turns with C3 through the link chain (ADR-0040)
transfer_turns = transfer_ratio * transfer_links_per_stroke / transfer_sprocket_teeth;  // per stroke
transfer_sprocket_radius = transfer_sprocket_diameter / 2;

// --- Worm (S-72, S-82): efficiency from the lead angle and a friction
// angle, eta = tan(lead) / tan(lead + rho). The running friction angle
// follows from S-72's guide value; the starting one from an estimate. ---
worm_lead = atan(worm_module / worm_diameter);
rho_run = atan(tan(worm_guide_lead) / worm_guide_efficiency) - worm_guide_lead;
rho_start = atan(worm_friction_start);
function worm_eta(rho) = tan(worm_lead) / tan(worm_lead + rho);
worm_efficiency_start = worm_eta(rho_start);
worm_efficiency_run = worm_eta(rho_run);

// --- Handle forces, N (torques in N mm) ---
force_limit = handle_force_max * force_margin;
column_torque = column_wheel_torque;   // parameters.scad: the two columns' weights through the couplers (ADR-0040)
column_force = column_torque / (worm_ratio * worm_efficiency_start * handle_efficiency) / crank_radius;
column_force_run = column_torque / (worm_ratio * worm_efficiency_run * handle_efficiency) / crank_radius;
transfer_torque = (bottom_slide_force + top_slide_force) * transfer_sprocket_radius;
transfer_force = transfer_torque / (transfer_ratio * transfer_efficiency) / crank_radius;

// --- Time budget, s: each cycle is a column step and a transfer; the
// lever moves before each of them in the worst case (it rests on the
// motion last used) ---
function budget(cycles) = [
  ["column steps", cycles * column_turns / handle_speed],
  ["transfers", cycles * transfer_turns / handle_speed],
  ["lever", 2 * cycles * lever_action_time]];
function total(b) = b[0][1] + b[1][1] + b[2][1];
short_budget = budget(cycles_short);
long_budget = budget(cycles_long);
k01_time = total(short_budget);

run_checks = true;
if (run_checks) {
  assert(cycles_short == 3, str("the farthest tray is ", cycles_short, " cycles away turning the shorter way, not 3"));
  echo("CHECK", "the farthest tray is 3 cycles from the front turning the shorter way (", cycles_long, "the longer way)",
       forward, "ok");

  column_shaft_turns = links_per_pitch / sprocket_teeth;
  transfer_shaft_turns = transfer_links_per_stroke / transfer_sprocket_teeth;
  assert(abs(column_shaft_turns - round(column_shaft_turns)) < 1e-6 && abs(transfer_shaft_turns - round(transfer_shaft_turns)) < 1e-6,
         str("a motion ends part way through a turn of its output shaft (", column_shaft_turns, ", ", transfer_shaft_turns, "): the interlock has no fixed end position (ADR-0021)"));
  assert(worm_ratio == round(worm_ratio), str("a single-start worm ratio is a whole number of wheel teeth, not ", worm_ratio));
  echo("CHECK", "each motion ends on whole turns of its output shaft (the column sprockets, C1 and C2; the transfer loops' sprockets, whose top-shaft spurs turn whole turns a stroke, where their pins read its end, ADR-0044); single-start worm of whole teeth",
       [column_shaft_turns, transfer_shaft_turns], worm_ratio, "ok");

  assert(worm_lead < rho_run, str("R-28: lead angle ", worm_lead, " degrees at or over the running friction angle ", rho_run,
                                  ": a load could drive the worm"));
  echo("CHECK", "worm lead angle under the running friction angle, so the load cannot drive the worm (R-28, SC-06)", worm_lead, "<", rho_run, "degrees ok");

  assert(column_torque / 1000 <= worm_wheel_rating, str("the worst column step puts ", column_torque / 1000, " N m on a wheel rated ", worm_wheel_rating));
  echo("CHECK", "worst torque on the worm wheel within its catalogue rating (S-82)", column_torque / 1000, "<=", worm_wheel_rating, "N m ok");

  assert(column_force <= force_limit, str("K-03: the worst column step needs ", column_force, " N at the handle, over ", force_limit, " N"));
  echo("CHECK", "worst column step at the handle, worm starting under load (K-03 with the ADR-0030 margin, SC-05)", column_force, "<=", force_limit, "N ok");

  assert(transfer_force <= force_limit, str("K-03: the transfers need ", transfer_force, " N at the handle, over ", force_limit, " N"));
  echo("CHECK", "both transfers at the handle, load at the tray front, worse direction (K-03 with the ADR-0030 margin, SC-04, SC-05)",
       transfer_force, "<=", force_limit, "N ok");

  assert(k01_time <= k01_target, str("K-01: ", k01_time, " s to bring the farthest tray forward"));
  echo("CHECK", "farthest tray at the front, shorter way (K-01)", k01_time, "<=", k01_target, "s ok", short_budget);

  echo("INFO", "worm: lead", worm_lead, "degrees, efficiency at start", worm_efficiency_start, "(friction", worm_friction_start,
       "), running", worm_efficiency_run, "; column step", column_turns, "turns; handle force running", column_force_run, "N");
  echo("INFO", "transfer:", transfer_turns, "turns; torque on the transfer shafts", transfer_torque / 1000,
       "N m; top tray moving backwards: rail", top_rail_force(load_cog_front, 1), "N, lip", top_lip_force(load_cog_front, 1),
       "N; forwards: rail", top_rail_force(load_cog_front, -1), "N, lip", top_lip_force(load_cog_front, -1), "N");
  echo("INFO", "margin of K-01:", k01_target - k01_time, "s,", 100 * (k01_target - k01_time) / k01_target,
       "%; the longer way takes", total(long_budget), "s (R-27: tray-position indicator)");
  echo("INFO", "power at the handle at the worst column force:", column_force * 2 * PI * crank_radius / 1000 * handle_speed, "W");
}

// --- Drawing ---
text_size = 14;
box_h = 60;
box_gap = 70;                 // between two boxes along the chain of parts
row_column = 200;             // y of the column path
row_transfer = 40;            // y of the transfer path
row_input = 120;              // y of the handle and the selector
bar_y = -140;
bar_h = 50;
bar_length = 1580;
head = 10;                    // arrow head
colour_column_path = "#e3d3ae";
colour_transfer_path = "#bcd9c4";   // the transfer loops are green in side-view-2d.scad
colour_input = "#e0ddd5";
bar_colours = ["#8a6d3b", "#1f6f3f", "#6b5b9a"];

module box(x, y, w, label, sub, c) {
  color(c) translate([x, y]) square([w, box_h]);
  color("black") translate([x + 8, y + box_h - text_size - 8]) text(label, size = text_size);
  color("#333333") translate([x + 8, y + 10]) text(sub, size = text_size * 0.75);
}
module arrow(x0, y0, x1, y1) {
  a = atan2(y1 - y0, x1 - x0);
  color("black") {
    hull() { translate([x0, y0]) circle(1.5); translate([x1 - head * cos(a), y1 - head * sin(a)]) circle(1.5); }
    translate([x1, y1]) rotate(a) polygon([[0, 0], [-head, head / 2], [-head, -head / 2]]);
  }
}
function fmt(v, d = 1) = str(round(v * pow(10, d)) / pow(10, d));

module diagram() {
  w = [230, 260, 420, 460];
  x = [0, w[0] + box_gap, w[0] + w[1] + 2 * box_gap, w[0] + w[1] + w[2] + 3 * box_gap];
  box(x[0], row_input, w[0], "Handle", str("crank ", crank_radius, " mm, ", handle_speed, " turn/s"), colour_input);
  box(x[1], row_input, w[1], "Selector lever", "ADR-0021, dog clutch", colour_input);
  box(x[2], row_column, w[2], str("Worm 1:", worm_ratio, ", module ", worm_module),
      str("lead ", fmt(worm_lead, 2), " deg, eta ", fmt(worm_efficiency_start, 2), " to ", fmt(worm_efficiency_run, 2),
          "; ", fmt(column_torque / 1000, 2), " N m on the wheel"), colour_column_path);
  box(x[2], row_transfer, w[2], str("Transfer stage 1:", transfer_ratio),
      str("eta ", fmt(transfer_efficiency, 2), "; ", fmt(transfer_torque / 1000, 2), " N m on the shafts"), colour_transfer_path);
  box(x[3], row_column, w[3], str("Link chain ", link_sprocket_teeth, ":", coupler_link_teeth, " to C3; couplers ", coupler_teeth[0], "/", coupler_teeth[1], "/", coupler_teeth[2]),
      str(fmt(column_turns, 2), " turns a step, peak ", fmt(column_force), " N at the handle"), colour_column_path);
  box(x[3], row_transfer, w[3], str("Transfer shafts, ", transfer_sprocket_teeth, "-tooth"),
      str(transfer_turns, " turns a stroke, peak ", fmt(transfer_force), " N at the handle"), colour_transfer_path);
  mid = box_h / 2;
  arrow(x[1] - box_gap, row_input + mid, x[1], row_input + mid);
  arrow(x[2] - box_gap, row_input + mid, x[2], row_column + mid);
  arrow(x[2] - box_gap, row_input + mid, x[2], row_transfer + mid);
  arrow(x[3] - box_gap, row_column + mid, x[3], row_column + mid);
  arrow(x[3] - box_gap, row_transfer + mid, x[3], row_transfer + mid);
}

module time_bar() {
  scale_x = bar_length / max(k01_target, k01_time);
  starts = [0, short_budget[0][1], short_budget[0][1] + short_budget[1][1]];
  for (i = [0 : 2]) {
    color(bar_colours[i]) translate([starts[i] * scale_x, bar_y]) square([short_budget[i][1] * scale_x, bar_h]);
    color("white") translate([starts[i] * scale_x + 6, bar_y + 20]) text(str(short_budget[i][0], " ", fmt(short_budget[i][1]), " s"), size = text_size * 0.8);
  }
  color("#c0392b") translate([k01_target * scale_x - 2, bar_y - 20]) square([4, bar_h + 40]);
  color("black") translate([0, bar_y + bar_h + 20]) text(str("Farthest tray to the front, shorter way (", cycles_short, " cycles): ",
                                                fmt(k01_time), " s; K-01 ", k01_target, " s (red line); peak forces at most ",
                                                fmt(force_limit), " N (85 % of K-03)"), size = text_size);
}

diagram();
time_bar();

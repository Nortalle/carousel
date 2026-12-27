// Positions of the trays, column loops and transfer loops of the stepwise
// paternoster (ADR-0020) in the side view, as functions of the cycle and
// the phase. Side view: x from the outer face of the closed front,
// backwards; y from the floor, upwards.
// One cycle: phase 1 (t in [0, 0.5)) steps the columns by one pitch, front
// down and back up; phase 2 (t in [0.5, 1)) runs both transfers (ADR-0021).
// Column loops follow a lug lg = [x from the tray front, lug bottom above
// the tray bottom] (ADR-0026: two lugs per side, `lugs` in parameters.scad).
// Traces to: F1, F2 of docs/02-design/mechanism.md, ADR-0020, ADR-0021,
// ADR-0025, ADR-0026, ADR-0027.
include <parameters.scad>

// --- Phase ---
function column_progress(t) = t < 0.5 ? t / 0.5 : 1;
function transfer_progress(t) = t < 0.5 ? 0 : (t - 0.5) / 0.5;

// --- Tray states: 8 slots, front 0..3 then back 0..3, tray number or -1 ---
initial_state = [-1, 0, 1, 2, 3, 4, 5, -1];

function next_state(s) =
  let (f = [s[1], s[2], s[3], -1],        // front column down
       b = [-1, s[4], s[5], s[6]])        // back column up
  [-1, f[1], f[2], b[3], f[0], b[1], b[2], -1];  // bottom and top transfers

function state_at(cycle) = cycle <= 0 ? initial_state : next_state(state_at(cycle - 1));

// Front-left corner of the tray in slot i at phase t, as [x, y].
// Trays sit fork_play off their column reference (see parameters.scad).
// During a transfer the fork first takes up its play (lost motion of two
// fork_play), then pushes the lug; the same holds turned backwards.
function slot_position(i, t) =
  let (u = column_progress(t), v = transfer_progress(t))
  i < places_per_column
    ? let (k = i)
      [front_column_x + (k == 1 ? max(fork_play, v * stroke - fork_play) : fork_play), place_bottom(k - u)]
    : let (k = i - places_per_column)
      [back_column_x + (k == places_per_column - 2 ? min(-fork_play, fork_play - v * stroke) : -fork_play), place_bottom(k + u)];

// Occupied slots at the start of every cycle.
occupied_slots = [1, 2, 3, 4, 5, 6];

// --- Column loops (F1-A2): one loop per lug and column ---
function support_y(i, lg) = place_bottom(i) + lg[1];            // pin top under the lug at place i
function loop_bottom_y(lg) = support_y(0, lg) - pin_radius;     // pin centre line at the bottom tangent
function loop_top_y(lg) = support_y(places_per_column - 1, lg) - pin_radius;
function front_strand_x(lg) = front_column_x + lg[0];           // loaded strand of the front loop
function back_strand_x(lg) = back_column_x + lg[0];             // loaded strand of the back loop
function front_loop_cx(lg) = front_strand_x(lg) - sprocket_radius;  // the front loop lies in front of its loaded strand
function back_loop_cx(lg) = back_strand_x(lg) + sprocket_radius;    // the back loop lies behind its loaded strand

// Point at chain distance s on the front loop; s = 0 at the rear top
// tangent, moving down the loaded (rear) strand.
// The chain wraps half of each sprocket: its length there is the links on
// the half polygon, laid on the pitch circle by angle (no jump per turn).
function front_loop_point(s0, lg) =
  let (L = loop_straight, a = (loop_length - 2 * loop_straight) / 2, s = s0 - floor(s0 / loop_length) * loop_length,
       r = sprocket_radius, c = front_loop_cx(lg), y0 = loop_bottom_y(lg), y1 = loop_top_y(lg))
  s < L ? [c + r, y1 - s]
  : s < L + a ? let (q = -(s - L) / a * 180) [c + r * cos(q), y0 + r * sin(q)]
  : s < 2 * L + a ? [c - r, y0 + (s - L - a)]
  : let (q = 180 - (s - 2 * L - a) / a * 180) [c + r * cos(q), y1 + r * sin(q)];

// Point at chain distance s on the back loop; s = 0 at the front bottom
// tangent, moving up the loaded (front) strand.
function back_loop_point(s0, lg) =
  let (L = loop_straight, a = (loop_length - 2 * loop_straight) / 2, s = s0 - floor(s0 / loop_length) * loop_length,
       r = sprocket_radius, c = back_loop_cx(lg), y0 = loop_bottom_y(lg), y1 = loop_top_y(lg))
  s < L ? [c - r, y0 + s]
  : s < L + a ? let (q = 180 - (s - L) / a * 180) [c + r * cos(q), y1 + r * sin(q)]
  : s < 2 * L + a ? [c + r, y1 - (s - L - a)]
  : let (q = -(s - 2 * L - a) / a * 180) [c + r * cos(q), y0 + r * sin(q)];

// Pin k sits at chain distance k pitches, at the centre of a link. Pins on
// an outer link sit over its attachment; the others overhang the next outer
// link by one pitch (ADR-0027). Either way the pin is rigid with the
// attachment's link: the link's joints give its centre M and direction u,
// and the pin lies along u from M, pin_offset off the link's line.
function pin_on(f, s, overhang) =
  let (d = overhang ? pin_overhang_dir * chain_pitch : 0,
       m0 = s + d,                                              // centre of the attachment's link
       a = f(m0 - chain_pitch / 2), b = f(m0 + chain_pitch / 2),
       m = (a + b) / 2, u = (b - a) / norm(b - a))
    m - d * u + pin_offset * [-u[1], u[0]];
// The loop advances one pin per cycle: in cycle c the pin at slot k of the
// loop is pin number k - c, which sets whether it overhangs (the pattern
// repeats every pins_per_loop cycles).
function pin_overhangs(id) = (id * links_per_pitch) % 2 == 1;
function pin_id(k, c) = ((k - c) % pins_per_loop + pins_per_loop) % pins_per_loop;
function front_pins(t, lg, c = 0) = [for (k = [0 : pins_per_loop - 1])
  pin_on(function (s) front_loop_point(s, lg), (k + column_progress(t)) * pitch, pin_overhangs(pin_id(k, c)))];
function back_pins(t, lg, c = 0) = [for (k = [0 : pins_per_loop - 1])
  pin_on(function (s) back_loop_point(s, lg), (k + column_progress(t)) * pitch, pin_overhangs(pin_id(k, c)))];

// --- Transfer supports (ADR-0028). The top lug rail's top is the back
// lug's resting height at the top place; it stops the running clearance
// short of that lug's vertical path in each column, so trays step past its
// ends, and the lug leaving its pin is already on the rail. Only the
// highest lug gets a rail at the top: no column lug ever crosses it (a rail
// under the front lug would be). In the runner layer, the runner rail lies
// under the whole bottom place and the lip over the whole top place, where
// no tray ever passes; a tray lands on the runner rail and rises under the
// lip (closing gaps inside the guarded strip, like a lug on its pin).
// [[x0, y0], [length, height]] like the other rectangles. ---
function rail_rect(lg, place) =
  let (x0 = front_strand_x(lg) + fork_play + lug_length / 2 + part_clearance,
       x1 = back_strand_x(lg) - fork_play - lug_length / 2 - part_clearance,
       y1 = support_y(place, lg))
  [[x0, y1 - rail_thickness], [x1 - x0, rail_thickness]];
rails = [[lugs[1], rail_rect(lugs[1], places_per_column - 1)]];
// The top lug rail takes two standoffs from the shaft plate. Seen from the
// side, a standoff must lie where no lug, pin, chain or dog ever passes, as
// it crosses the outboard layers (transfer, pins, column loop) to the
// shaft plate. Under the rail's back end, the free place is between the
// top sprocket of the front lug's back loop (whose pins sweep up to the
// rail) and the back lug's path in the back column, where the rail ends:
// a post fills that span. Under the rest of the rail, the front lug
// crosses the top place 9 mm below it, and the transfer dogs come down to
// the rail top: a flat bar fills the band between, from the rail's front
// end to the loaded strand of the front lug's back loop. Running clearance
// is kept on every side (the rail ends already keep it from the back lug).
rail_posts = let (r = rails[0][1], rail_bottom = r[0][1],
                  bx0 = back_loop_cx(lugs[0]) + sprocket_radius + max(chain_half_width, pin_radius) + part_clearance,
                  bx1 = r[0][0] + r[1][0],
                  fx1 = back_strand_x(lugs[0]) - max(chain_half_width, pin_radius) - part_clearance,
                  fy0 = support_y(places_per_column - 1, lugs[0]) + lug_thickness + part_clearance)
  [[[bx0, rail_bottom - post_height], [bx1 - bx0, post_height]],
   [[r[0][0], fy0], [fx1 - r[0][0], rail_bottom - fy0]]];
support_span = [front_column_x + fork_play, back_column_x - fork_play + tray_depth];   // depth swept by a transferring tray
runner_rail = [[support_span[0], bottom_y],                 // the runner rail stands on the carcass bottom (P-04)
               [support_span[1] - support_span[0], place_bottom(0) - runner_rail_drop - bottom_y]];
runner_strip_height = runner_rail[1][1] - runner_base_thickness + runner_rail_groove;   // the UHMW-PE strip in its base (P-04, P-06)
runner_growth = uhmw_expansion * runner_strip_height * temperature_swing;
// Runner and tab of a tray, relative to its front-left corner: the bottom
// and top edges of the side frame (below).
tray_runner = [[0, 0], [tray_depth, runner_thickness]];

// --- Transfer loops (F2-A, ADR-0025): horizontal loops carrying forks of
// two dogs that straddle the lug, so the loop drives the tray in both
// directions (D-12). One fork per cycle, forks spaced one stroke apart; a
// loop moves only in phase 2. The bottom loop runs its upper strand
// backwards under lug 0; the top loop is the same loop turned by 180
// degrees above lug 1. In phase 1 a lug comes down (bottom) or up (top)
// into the waiting fork, and leaves the other fork the other way. ---
transfer_forks_per_loop = 3;
transfer_loop_length = transfer_forks_per_loop * stroke;
transfer_radius = transfer_sprocket_diameter / 2;
transfer_wrap = transfer_sprocket_teeth * chain_pitch / 2;     // chain on a half sprocket (polygon)
transfer_straight = (transfer_loop_length - 2 * transfer_wrap) / 2;
function bottom_transfer_c_for(lg) = [front_strand_x(lg) + stroke / 2,
                                      support_y(0, lg) + lug_thickness - dog_height - transfer_radius];
function top_transfer_c_for(lg) = [back_strand_x(lg) - stroke / 2,
                                   support_y(places_per_column - 1, lg) + dog_height + transfer_radius];
bottom_transfer_c = bottom_transfer_c_for(lugs[0]);
// The bottom transfer's shaft brackets stand on the carcass bottom in the
// rail layer, under each shaft.
bottom_shaft_brackets = [for (e = [-1, 1]) let (c = bottom_transfer_c + [e * transfer_straight / 2, 0])
  [[c[0] - bracket_depth / 2, bottom_y], [bracket_depth, c[1] - bottom_y]]];
top_transfer_c = top_transfer_c_for(lugs[1]);

// Local frame: centre at the origin, upper strand at +radius moving +x.
// Returns [point, outward normal].
function transfer_local(s0) =
  let (S = transfer_straight, r = transfer_radius, a = transfer_wrap,
       s = s0 - floor(s0 / transfer_loop_length) * transfer_loop_length)
  s < S ? [[-S / 2 + s, r], [0, 1]]
  : s < S + a ? let (q = 90 - (s - S) / a * 180) [[S / 2 + r * cos(q), r * sin(q)], [cos(q), sin(q)]]
  : s < 2 * S + a ? [[S / 2 - (s - S - a), -r], [0, -1]]
  : let (q = -90 - (s - 2 * S - a) / a * 180) [[-S / 2 + r * cos(q), r * sin(q)], [cos(q), sin(q)]];

// sign = 1 for the bottom loop, -1 for the top loop (turned by 180 degrees).
function transfer_global(c, sign, pn) = [c + sign * pn[0], sign * pn[1]];

// Chain position of the centre of fork k at phase t; fork 0 starts under
// (or over) the lug that the loop transfers in this cycle.
function fork_s(k, t) = transfer_straight / 2 - stroke / 2 + (k + transfer_progress(t)) * stroke;

// Dog j (0 front, 1 back, in the local frame) of fork k: [base point, outward normal].
function transfer_dog(c, sign, k, j, t) =
  transfer_global(c, sign, transfer_local(fork_s(k, t) + (j == 0 ? -1 : 1) * fork_half));

// Centre of fork k on its strand: [point, outward normal].
function fork_centre(c, sign, k, t) = transfer_global(c, sign, transfer_local(fork_s(k, t)));

// The side walls of a tray reach full height where the top transfer loop
// begins, so that the moving forks stay behind the side wall at the front
// top place (ADR-0023); in front of it they slope down to the front wall.
top_loop_front_x = top_transfer_c[0] - transfer_straight / 2 - transfer_radius - dog_height - dog_length / 2;
side_full_x = max(tray_wall + 1, top_loop_front_x - (front_column_x + fork_play) - part_clearance);

assert(transfer_straight >= stroke + 2 * fork_half, "F2: the straight strand is shorter than the fork travel");

// The tab runs along the full-height top of the side wall; the lip
// covers it over the whole top place.
tray_tab = [[side_full_x, tray_height - runner_thickness], [tray_depth - side_full_x, runner_thickness]];
// ADR-0026: the tray's side wall slopes from the low front wall up to its
// full height at side_full_x.
function side_wall_height(x) = x >= side_full_x ? tray_height
  : front_wall_height + (tray_height - front_wall_height) * max(0, x - tray_wall) / (side_full_x - tray_wall);
// ADR-0031: where a lug slot comes near the sloping edge, the side wall
// rises in a boss over the slot, so that wall_above_slot_min of plywood
// stays above it, past the dog-bones in the slot's corners (ADR-0036).
wall_bosses = [for (lg = lugs) [[lg[0] - lug_length / 2 - lug_slot_play - wall_above_slot_min, lg[1] - lug_slot_play],
                                [lug_length + 2 * lug_slot_play + 2 * wall_above_slot_min, lug_thickness + 2 * lug_slot_play + wall_above_slot_min + router_dog_overcut]]];
function boss_top(x) = max(concat([0], [for (b = wall_bosses) if (x >= b[0][0] && x <= b[0][0] + b[1][0]) b[0][1] + b[1][1]]));
function wall_top(x) = min(tray_height, max(side_wall_height(x), boss_top(x)));
// ADR-0031: the side frame is one plywood plate (P-05) with the tray side's
// outline, its bottom edge the runner, its top edge behind the slope the
// tab. Each lug passes through a window whose top edge sits in the lug's
// groove; around a window the plate keeps frame_edge_min of plywood, which
// may lift it a little above the sloping side wall, never above the tray.
tray_frame_outline = [[0, 0], [tray_depth, 0], [tray_depth, tray_height], [side_full_x, tray_height],
                      [tray_wall, side_wall_height(tray_wall)], [0, front_wall_height]];
frame_windows = [for (lg = lugs) [[lg[0] - lug_length / 2 - frame_window_side, lg[1] - lug_groove_depth - frame_window_play],
                                  [lug_length + 2 * frame_window_side, lug_thickness + frame_window_play]]];
frame_bosses = [for (w = frame_windows) [w[0] - [frame_edge_min, frame_edge_min], w[1] + 2 * [frame_edge_min, frame_edge_min]]];
// Between its runner and its tab, the plate stays inside this band.
tray_frame_body = [[0, runner_thickness], [tray_depth, tray_height - 2 * runner_thickness]];
hold_down = [[support_span[0] + side_full_x, place_bottom(places_per_column - 1) + tray_height + hold_down_gap],
             [support_span[1] - support_span[0] - side_full_x, hold_down_height]];

// ADR-0034, ADR-0036: the trays' top frame and the box under it. The side
// and back walls are cut lower by the bar's thickness, and again under the
// corner plates; the side wall's slope keeps its line up to the lowered
// top. The side bars run from side_full_x to the back; the back bar runs
// between them; a plate lies under each back corner. Screw places, in tray
// coordinates (x along the depth, y across from the left wall's outer face).
tray_wall_flat = tray_height - top_frame_bar[1];
tray_wall_notch = tray_wall_flat - top_frame_plate_bar[1];
tray_wall_knee = tray_wall + (side_full_x - tray_wall) * (tray_wall_flat - front_wall_height) / (tray_height - front_wall_height);
top_frame_plate_x = tray_depth - top_frame_plate[0];   // the plate's front edge
top_frame_notch_x = top_frame_plate_x - top_frame_plate_play;   // the side wall's notch, the plate's play in front of it
top_frame_side_screw_x = [for (k = [0 : top_frame_wall_screws - 1]) side_full_x + (k + 0.5) * (top_frame_plate_x - side_full_x) / top_frame_wall_screws];
top_frame_back_screw_y = [for (k = [0 : top_frame_back_screws - 1]) tray_outer_width / 2 + (k - (top_frame_back_screws - 1) / 2) * top_frame_back_screw_pitch];
// On the left plate: the side bar's two screws along its middle, the back bar's two along its middle.
top_frame_plate_screws = let (s = top_frame_plate_screw_spacing / 2)
  [[tray_depth - top_frame_plate[0] / 2 - s, top_frame_bar[0] / 2], [tray_depth - top_frame_plate[0] / 2 + s, top_frame_bar[0] / 2],
   [tray_depth - top_frame_bar[0] / 2, (top_frame_bar[0] + top_frame_plate[1]) / 2 - s], [tray_depth - top_frame_bar[0] / 2, (top_frame_bar[0] + top_frame_plate[1]) / 2 + s]];

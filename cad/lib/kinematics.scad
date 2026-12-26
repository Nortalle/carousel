// Positions of the trays, column loops and transfer loops of the stepwise
// paternoster (ADR-0020) in the side view, as functions of the cycle and
// the phase. Side view: x from the outer face of the closed front,
// backwards; y from the floor, upwards.
// One cycle: phase 1 (t in [0, 0.5)) steps the columns by one pitch, front
// down and back up; phase 2 (t in [0.5, 1)) runs both transfers (ADR-0021).
// Traces to: F1, F2 of docs/02-design/mechanism.md, ADR-0020, ADR-0021.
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

// --- Column loops (F1-A) ---
function support_y(i) = place_bottom(i) + lug_height;
loop_bottom_y = support_y(0) - pin_radius;           // chain line at the bottom tangent
loop_top_y = support_y(places_per_column - 1) - pin_radius;
front_strand_x = front_column_x + lug_x;              // loaded strand of the front loop
back_strand_x = back_column_x + lug_x;                // loaded strand of the back loop
front_loop_cx = front_strand_x - sprocket_radius;     // the front loop lies in front of its loaded strand
back_loop_cx = back_strand_x + sprocket_radius;       // the back loop lies behind its loaded strand

// Point at chain distance s on the front loop; s = 0 at the rear top
// tangent, moving down the loaded (rear) strand.
// The chain wraps half of each sprocket: its length there is the links on
// the half polygon, laid on the pitch circle by angle (no jump per turn).
function front_loop_point(s0) =
  let (L = loop_straight, a = (loop_length - 2 * loop_straight) / 2, s = s0 - floor(s0 / loop_length) * loop_length,
       r = sprocket_radius, c = front_loop_cx)
  s < L ? [c + r, loop_top_y - s]
  : s < L + a ? let (q = -(s - L) / a * 180) [c + r * cos(q), loop_bottom_y + r * sin(q)]
  : s < 2 * L + a ? [c - r, loop_bottom_y + (s - L - a)]
  : let (q = 180 - (s - 2 * L - a) / a * 180) [c + r * cos(q), loop_top_y + r * sin(q)];

// Point at chain distance s on the back loop; s = 0 at the front bottom
// tangent, moving up the loaded (front) strand.
function back_loop_point(s0) =
  let (L = loop_straight, a = (loop_length - 2 * loop_straight) / 2, s = s0 - floor(s0 / loop_length) * loop_length,
       r = sprocket_radius, c = back_loop_cx)
  s < L ? [c - r, loop_bottom_y + s]
  : s < L + a ? let (q = 180 - (s - L) / a * 180) [c + r * cos(q), loop_top_y + r * sin(q)]
  : s < 2 * L + a ? [c + r, loop_top_y - (s - L - a)]
  : let (q = -(s - 2 * L - a) / a * 180) [c + r * cos(q), loop_bottom_y + r * sin(q)];

function front_pins(t) = [for (k = [0 : pins_per_loop - 1]) front_loop_point((k + column_progress(t)) * pitch)];
function back_pins(t) = [for (k = [0 : pins_per_loop - 1]) back_loop_point((k + column_progress(t)) * pitch)];

// --- Transfer loops (F2-A, ADR-0025): horizontal loops carrying forks of
// two dogs that straddle the lug, so the loop drives the tray in both
// directions (D-12). One fork per cycle, forks spaced one stroke apart; a
// loop moves only in phase 2. The bottom loop runs its upper strand
// backwards under the lug; the top loop is the same loop turned by 180
// degrees above the lug. In phase 1 a lug comes down (bottom) or up (top)
// into the waiting fork, and leaves the other fork the other way. ---
transfer_forks_per_loop = 3;
transfer_loop_length = transfer_forks_per_loop * stroke;
transfer_radius = transfer_sprocket_diameter / 2;
transfer_wrap = transfer_sprocket_teeth * chain_pitch / 2;     // chain on a half sprocket (polygon)
transfer_straight = (transfer_loop_length - 2 * transfer_wrap) / 2;
bottom_transfer_c = [front_strand_x + stroke / 2,
                     support_y(0) + lug_thickness - dog_height - transfer_radius];
top_transfer_c = [back_strand_x - stroke / 2,
                  support_y(places_per_column - 1) + dog_height + transfer_radius];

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

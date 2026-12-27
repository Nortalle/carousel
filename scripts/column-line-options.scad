// Column line options of docs/02-design/column-line.md, G2: the worm
// wheel's torque and the handle force of each way to feed a side's four
// column loops (ADR-0040), from the shared parameters, so that the rejected
// options can be reproduced. Not a model: it draws nothing. Each line:
// ECHO: "OPTION", "<name>", <wheel torque, N m>, <column step at the
// handle with the current worm and crank, N>, <with a 1:15 worm and a
// 135 mm crank, N>.
// Run: openscad --hardwarnings -o build/column-line-options.echo scripts/column-line-options.scad
// Licensed CERN-OHL-S-2.0 like cad/ (REUSE.toml): it restates the design's
// load formulas of cad/lib/parameters.scad (R-19).

include <../cad/lib/kinematics.scad>   // includes parameters.scad

rho_start = atan(worm_friction_start);
lead = atan(worm_module / worm_diameter);
eta = tan(lead) / tan(lead + rho_start);   // the worm raising, starting
low = tan(rho_start - lead) / tan(lead);   // the worm driven to lower a load it holds
function force(t, crank = crank_radius, ratio = worm_ratio) = t / (ratio * eta * handle_efficiency) / crank;

// The wheel's torque when the two columns' weights meet in the couplers
// (parameters.scad, column_wheel_torque): meshes per [column][lug loop].
function torque(lever, meshes) = lever / link_chain_efficiency * max(
  [for (c = [0, 1]) let (o = 1 - c)
    sum_widths([for (k = [0, 1]) (column_rising * loaded_share[c][k] + loop_friction) / pow(coupler_mesh, meshes[c][k])])
  - sum_widths([for (k = [0, 1]) (column_falling * empty_share[k] - loop_friction) * pow(coupler_mesh, meshes[o][k])])]);
sprocket_lever = chain_pitch / (2 * sin(180 / sprocket_teeth));   // a 9 to 9 link chain to a 13-tooth coupler or sprocket

s3 = torque(wheel_lever, [[3, 1], [1, 3]]);       // link chain to C3 (chosen)
s1 = torque(sprocket_lever, [[1, 1], [3, 5]]);    // link chain to C1, C3 and C2 in series
d = torque(sprocket_lever, [[2, 0], [2, 4]]);     // link chain to loop f1's own sprocket
for (o = [["S3", s3], ["S1", s1], ["D", d]]) echo("OPTION", o[0], o[1] / 1000, force(o[1]), force(o[1], 135, 15));

// P: a worm per column, each feeding its column through C1 or C2 (one mesh
// to each loop); the falling column's weight stops at its own worm, which
// must be driven to lower it.
p_rise = sprocket_lever / link_chain_efficiency * sum_widths([for (k = [0, 1]) (column_rising * loaded_share[0][k] + loop_friction) / coupler_mesh]);
p_fall = sprocket_lever * link_chain_efficiency * sum_widths([for (k = [0, 1]) (column_falling * empty_share[k] - loop_friction) * coupler_mesh]);
function p_force(crank, ratio) = (p_rise / (ratio * eta) + p_fall * low / ratio) / handle_efficiency / crank;
echo("OPTION", "P", p_rise / 1000, p_force(crank_radius, worm_ratio), p_force(135, 15));

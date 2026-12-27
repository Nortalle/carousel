// Inputs of scripts/tray-roll-grillage.py, echoed from the shared
// parameters so that the script cannot drift from the models. Each line:
// ECHO: "GRILLAGE", "<name>", <value>. Not a model: it draws nothing.

include <../cad/lib/kinematics.scad>   // includes parameters.scad

function rest(load_x) = [for (k = [0, 1]) tray_weight / 2 * lug_share(load_x, k) * lug_u_pin];

for (v = [["plywood_modulus", plywood_modulus], ["plywood_shear_modulus", plywood_shear_modulus], ["tray_wall", tray_wall],
          ["steel_modulus", steel_modulus], ["tray_depth", tray_depth], ["tray_outer_width", tray_outer_width], ["tray_height", tray_height],
          ["front_wall_height", front_wall_height], ["side_full_x", side_full_x], ["lugs", lugs], ["lug_length", lug_length],
          ["lug_leg_below", lug_angle_short - lug_angle_thickness], ["lug_thickness", lug_thickness], ["wall_bosses", wall_bosses],
          ["rest_front", rest(load_cog_front)], ["rest_middle", rest(tray_depth / 2)], ["top_transfer", roll_transfer_moments],
          ["contents", tray_load * gravity], ["load_cog_front", load_cog_front],
          ["frame_side_screw_x", top_frame_side_screw_x], ["frame_back_screw_y", top_frame_back_screw_y], ["top_frame_bar", top_frame_bar],
          ["box_screw_pitch", box_screw_pitch_max], ["wood_screw_slip", wood_screw_slip]])
  echo("GRILLAGE", v[0], v[1]);

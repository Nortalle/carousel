// T-06 test model: a tray 249 x 227 x 120 mm, 9 mm walls, 20 mm corner
// radii, 20 drilled holes in the bottom. Set outline=true for the 2D outline.
outline = false;
w = 249; d = 227; h = 120; wall = 9; r = 20; hole_d = 8;

module rounded(w, d, r) {
  offset(r = r) offset(delta = -r) square([w, d]);
}

module tray() {
  difference() {
    linear_extrude(h) rounded(w, d, r);
    translate([0, 0, wall]) linear_extrude(h) offset(delta = -wall) rounded(w, d, r);
    for (i = [0:4], j = [0:3])
      translate([40 + i * 42, 40 + j * 49, -1]) cylinder(d = hole_d, h = wall + 2, $fn = 32);
  }
}

if (outline) rounded(w, d, r); else tray();

// Universal VESA plate for an aluminium-extrusion monitor/TV stand
// Units: mm.  Export 2D DXF:  openscad -D 'plate="tv"' -o vesa_plate_tv.dxf vesa_plate.scad
//
// plate = "monitor" -> 240 x 240: 75x75, 100x100, 200x100, 200x200
// plate = "tv"      -> 440 x 340: adds 300x200, 300x300, 400x200, 400x300
//
// Mounting to the crossbar: columns of three 6.6 mm holes at x = +/-75 (and +/-125
// on the TV plate), y = -10, 0, +10. 4040 crossbar: middle hole; 2040: middle hole
// (20 tall) or outer two (40 tall). M5 or M6 bolts + washers into T-nuts.
// The master design is the SolidCraft file; this is the OpenSCAD fallback.

plate = "monitor";      // "monitor" or "tv"
thickness = 5;          // 5 mm aluminium (5052/5083/6061) or 3 mm mild steel
corner_r = 8;

M4 = 4.5;               // clearance holes
M6 = 6.6;
M8 = 8.5;               // 300/400 patterns: M8, or M6 with washers

// [width, height, hole dia]
small_patterns = [[75,75,M4],[100,100,M4],[200,100,M6],[200,200,M6]];
tv_patterns    = [[300,200,M8],[300,300,M8],[400,200,M8],[400,300,M8]];

bar_hole_y = [-10, 0, 10];

module rounded_rect(s, r) {
    offset(r) square([s[0]-2*r, s[1]-2*r], center=true);
}

module plate2d(kind="monitor") {
    patterns = kind=="tv" ? concat(small_patterns, tv_patterns) : small_patterns;
    size     = kind=="tv" ? [440,340] : [240,240];
    slot_x   = kind=="tv" ? [75,125] : [75];
    difference() {
        rounded_rect(size, corner_r);
        for (p = patterns) for (sx=[-1,1], sy=[-1,1])
            translate([sx*p[0]/2, sy*p[1]/2]) circle(d=p[2], $fn=32);
        for (x = slot_x, s=[-1,1], y = bar_hole_y) translate([s*x, y]) circle(d=M6, $fn=32);
    }
}

plate3d = false;
if (plate3d) linear_extrude(thickness) plate2d(plate); else plate2d(plate);

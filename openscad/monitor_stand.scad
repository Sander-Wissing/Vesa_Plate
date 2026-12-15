// Freestanding monitor / TV stand that straddles a 600 mm wide cockpit
// X = sideways, Y = fore-aft (+Y toward the driver), Z = up.  Units: mm.
use <vesa_plate.scad>

clear_w     = 700;   // clear width between the uprights and feet (cockpit is 600)
upright_len = 1000;  // 4080, 80 deep fore-aft
foot_len    = 600;   // 4080, laid flat
bar_z       = 760;   // crossbar centre height above the top of the feet (adjustable)
show_tv     = true;
show_cockpit= true;
which_plate = "tv";

module profile2d(w, h) {           // 40-series extrusion, 8 mm slots
    difference() {
        square([w, h], center=true);
        for (i=[0:w/20-1]) if (i%2==0) {
            x = -w/2 + 20 + i*20;
            for (s=[-1,1]) translate([x, s*(h/2-1.5)]) square([8,3.01], center=true);
        }
        for (j=[0:h/20-1]) if (j%2==0) {
            y = -h/2 + 20 + j*20;
            for (s=[-1,1]) translate([s*(w/2-1.5), y]) square([3.01,8], center=true);
        }
    }
}
module ext(w, h, len) { linear_extrude(len) profile2d(w, h); }

module bracket() {                 // 40 mm cast corner bracket
    color("dimgray") difference() {
        cube([40,40,40]);
        translate([4,-1,4]) rotate([0,0,0]) hull() {
            cube([36,42,0.1]); cube([0.1,42,36]); }
    }
}

side = [-1, 1];
z0 = 15;   // levelling feet height

// Feet: 4080 lying flat, outer side of each upright
for (s = side) color("silver")
    translate([s*(clear_w/2 + 40), 0, z0 + 20]) rotate([90,0,0])
        translate([0,0,-foot_len/2]) ext(80, 40, foot_len);

// Levelling feet
for (s = side, y=[-1,1]) color("black")
    translate([s*(clear_w/2 + 60), y*(foot_len/2 - 50), 0]) cylinder(d=40, h=z0, $fn=32);

// Uprights: 4080, 80 deep, sitting on the inner half of each foot
for (s = side) color("silver")
    translate([s*(clear_w/2 + 20), 0, z0 + 40]) rotate([0,0,90]) ext(80, 40, upright_len);

// Crossbar: 4040, front face flush with the uprights' front face
cz = z0 + 40 + bar_z;
color("silver") translate([-clear_w/2, 20, cz]) rotate([0,90,0]) ext(40, 40, clear_w);

// Corner brackets (indicative): 3 per crossbar end, 4 per foot
for (s = side) {
    for (dz=[20,-60]) color("dimgray")   // top and bottom of crossbar
        translate([s>0 ? clear_w/2-30 : -clear_w/2, 0, cz+dz]) cube([30,40,40-0]);
    color("dimgray") translate([s>0 ? clear_w/2-30 : -clear_w/2, -30, cz-15]) cube([30,30,30]); // rear
    for (y=[45,-75]) color("dimgray")    // front / back of upright
        translate([s*(clear_w/2+20)-20, y, z0+40]) cube([40,30,30]);
    for (y=[-40,10]) color("dimgray")    // outer face of upright
        translate([s>0 ? clear_w/2+40 : -clear_w/2-70, y, z0+40]) cube([30,30,30]);
}

// VESA plate on the front of the crossbar
color("lightsteelblue") translate([0, 45, cz]) rotate([90,0,0])
    linear_extrude(5) plate2d(which_plate);

// 43" TV ghost (approx 965 x 565 x 70)
if (show_tv) color([0.1,0.1,0.1,0.35])
    translate([-965/2, 50, cz - 565/2 + 40]) cube([965, 70, 565]);

// 600 mm cockpit ghost (4080 bottom box, under the stand)
if (show_cockpit) color([0.9,0.5,0.1,0.5]) {
    for (s=side) translate([s*(300-20), 0, 40]) rotate([90,0,0]) translate([0,0,-700]) ext(40,80,1400);
    translate([-260, 600, 40]) rotate([0,90,0]) ext(80,40,520);
    // wheel deck
    translate([-300, 250, 600]) cube([600, 200, 40]);
}

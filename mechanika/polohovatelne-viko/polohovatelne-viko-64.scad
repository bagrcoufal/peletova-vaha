// Jednotky mm. Víko a dvojice klínů pro studený stolní prototyp.
use <../primy-pohon/peletova-vaha-primy-pohon.scad>
use <../otocna-redukce/otocna-redukce-64.scad>

part = "assembly"; // [assembly,section,lid,integrated_lower_wedge]
azimuth = 0; // Natočení sestavy na víku.
twist = 180; // Natočení horního klínu. 0 odpovídá 0°, 180 odpovídá 20°.

$fn = 120;
eps = 0.02;
lid_thickness = 6;
lid_plane = 14;       // Vodorovná dělicí rovina dvojice V-přírub.
wedge_height = 25;    // Osová vzdálenost mezi středy obou spojů.
hinge_angle = 10;     // Odpovídá úhlu v nezměněném horním klínu.
flange_depth = 5;     // Rozměry musí odpovídat profilu objímek a prstenců.
flange_back = 90;
flow_diameter = 58;
joint_diameter = 60;
pilot_seat_diameter = 73.55;
pilot_half_height = 2.2;
pilot_seat_depth = 2.48;

module tilted_joint() {
    translate([0,0,wedge_height]) rotate([0,-hinge_angle,0]) children();
}

module pilot_seat() {
    translate([0,0,-eps]) cylinder(d=pilot_seat_diameter,h=pilot_seat_depth+eps);
}

module adjustable_lid() {
    difference() {
        union() {
            let($fn=96) lid_profile(lid_thickness);
            translate([0,0,lid_thickness-eps])
                cylinder(d=flange_back,h=lid_plane-flange_depth-lid_thickness+2*eps);
            translate([0,0,lid_plane]) mirror([0,0,1]) flange_upper();
        }

        translate([0,0,-eps])
            cylinder(d=flow_diameter,h=lid_thickness+2*eps,$fn=96);
        translate([0,0,lid_thickness])
            cylinder(d1=flow_diameter,d2=joint_diameter,h=2+eps);
        translate([0,0,lid_thickness+2]) cylinder(d=joint_diameter,h=lid_plane);
        translate([0,0,lid_plane]) mirror([0,0,1]) pilot_seat();

        // Montážní souřadnice z původního víka.
        let($fn=96) {
            drill([[4,-86],[4,86],[154,-55],[154,55]],5.6,-eps,lid_thickness+2*eps);
            drill([[100,35]],12,-eps,lid_thickness+2*eps);
        }
    }
}

module integrated_lower_wedge() {
    difference() {
        union() {
            flange_upper();
            tilted_joint() mirror([0,0,1]) flange_upper();
            hull() {
                translate([0,0,flange_depth-eps]) cylinder(d=flange_back,h=eps);
                tilted_joint() translate([0,0,-flange_depth])
                    cylinder(d=flange_back,h=eps);
            }
        }

        hull() {
            translate([0,0,-eps]) cylinder(d=joint_diameter,h=eps);
            tilted_joint() cylinder(d=joint_diameter,h=eps);
        }
        pilot_seat();
        tilted_joint() mirror([0,0,1]) pilot_seat();
    }
}

module centering_ring() {
    translate([0,0,-pilot_half_height]) pilot_ring();
}

module clamp_pair() {
    clamp_half();
    rotate([0,0,180]) clamp_half();
}

module adjustable_assembly() {
    color("slategray") adjustable_lid();
    translate([0,0,lid_plane]) rotate([0,0,azimuth]) {
        color("gray") centering_ring();
        color("orange") clamp_pair();
        color("steelblue") integrated_lower_wedge();
        tilted_joint() {
            color("gray") centering_ring();
            color("orange") rotate([0,0,90]) clamp_pair();
            color("lightslategrey") rotate([0,0,twist]) upper_wedge();
        }
    }
}

if (part=="lid") adjustable_lid();
if (part=="integrated_lower_wedge") integrated_lower_wedge();
if (part=="assembly") adjustable_assembly();
if (part=="section") difference() {
    adjustable_assembly();
    translate([-160,-150,-1]) cube([360,150,160]);
}

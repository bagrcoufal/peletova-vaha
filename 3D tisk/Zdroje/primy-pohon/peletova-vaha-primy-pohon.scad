// Jednotky mm. ASA sestava pro studenou zkoušku mimo hořák.
part = "assembly"; // [assembly,cutaway,drive_detail,inlet,bowl_deck,rotor,center_carrier,servo_bridge,saddle,dog,horn_gauge,hall_holder,base,chute,chute_clip,tail,upper_shell,lower_shell,fit_gauge,bearing_coupon]
auger_od = 64;
hose_od = 64;
socket_allowance = 0.8;
bearing_seat = 16.15;
bearing_depth = 5.05;
shaft_bore = 8.25;
servo_body_length = 22.25;
servo_body_width = 12.2;
servo_axis_from_end = 5.5;
servo_mount_spacing = 27;
magnet_od = 10;
magnet_thickness = 2;
cell_pair_pitch = 15; // Rozteč uvnitř jedné dvojice otvorů.
cell_mount_spacing = 55; // Rozteč mezi středy obou dvojic.
cell_body_length = 75; // Změřená délka těla pro náhled sestavy.
cell_free_clearance = 4.5;
cell_fixed_clearance = 5.5;
rotor_angle = 0; // 0 zavřeno, 120 otevřeno
$fn = 96;

// Pevná geometrie a souřadnice v sestavě.
wall = 3.2;
axis_x = 45;
port = 58;
rotor_radius = 80;
open_angle = 120;
rotor_top = -0.65;
rotor_thick = 4;
hub_length = 8;
column_height = 26;
column_top = rotor_top-rotor_thick-hub_length-0.60;
column_base = column_top-column_height;
dog_z = -53;
servo_z = dog_z+1.7-12.5-5; // Spodek příčky pro změřenou páku MG90S.
dog_base_h = 7.75;
dog_setscrew_z = 5.7;
dog_stem_h = 4.5;
horn_slot_width = 6.0;
horn_slot_depth = 2.4;
shaft_socket_floor = 3.1;
base_z = -108;
cell_fixed_z = -99;
saddle_z = -83;
top_z = 68;
seam_z = -22;
tie = [[4,-86],[4,86],[154,-55],[154,55]];
posts = [[45,-85],[45,85],[129,-33],[129,33]];
column_bolts = [[axis_x,-15],[axis_x,15]];
bowl_screws = [[-36,0],[18,-31],[18,31]];
tail_screws = [[-40,0],[20,34.6],[20,-34.6]];
cell_free = [[axis_x, -(cell_mount_spacing+cell_pair_pitch)/2],
             [axis_x, -(cell_mount_spacing-cell_pair_pitch)/2]];
cell_fixed = [[axis_x, (cell_mount_spacing-cell_pair_pitch)/2],
              [axis_x, (cell_mount_spacing+cell_pair_pitch)/2]];
eps = 0.02;
function dog_mount_z() = dog_z;
function dog_setscrew_offset() = dog_setscrew_z;
function sensor_point(angle) = [axis_x+72*cos(angle), 72*sin(angle)];

module cyl(x=0,y=0,z=0,d=10,h=1) {
    translate([x,y,z]) cylinder(d=d,h=h);
}
module drill(points,d,z,h) {
    for(p=points) cyl(p[0],p[1],z,d,h);
}
module span(a,b,da,db,h) {
    hull() {
        drill([a],da,0,h);
        drill([b],db,0,h);
    }
}
module exterior(h,inset=0) {
    hull() {
        cyl(axis_x,0,0,188-2*inset,h);
        cyl(136,-45,0,48-2*inset,h);
        cyl(136,45,0,48-2*inset,h);
    }
}
module lid_profile(h) {
    exterior(h);
    drill(tie,12,0,h);
}
module shell(h) {
    difference() {
        union() {
            difference() {
                exterior(h);
                translate([0,0,-eps]) exterior(h+2*eps,wall);
            }
            drill(tie,12,0,h);
        }
        drill(tie,5.6,-eps,h+2*eps);
    }
}

module inlet() {
    socket = auger_od+socket_allowance;
    difference() {
        union() {
            lid_profile(6);
            cyl(d=socket+2*wall,h=33);
        }
        cyl(z=-eps,d=port,h=6+eps);
        translate([0,0,6-eps]) cylinder(d1=port,d2=socket,h=5+2*eps);
        cyl(z=11-eps,d=socket,h=22+2*eps);
        translate([0,0,31]) cylinder(d1=socket,d2=socket+1.6,h=2+eps);
        drill(tie,5.6,-eps,6+2*eps);
        drill([[100,35]],12,-eps,6+2*eps);
    }
}
module bowl() {
    h=56;
    difference() {
        union() {
            cylinder(d1=port+2*wall,d2=89,h=h);
            cyl(d=82,h=5);
        }
        translate([0,0,-eps]) cylinder(d1=port,d2=89-2*wall,h=h+2*eps);
        drill(bowl_screws,3.4,-eps,5+2*eps);
    }
}
module deck() {
    difference() {
        union() {
            cyl(d=84,h=5);
            for(p=posts) span([28,0],p,28,9,5);
        }
        cyl(z=-eps,d=port,h=5+2*eps);
        drill(posts,4.4,-eps,5+2*eps);
        drill(bowl_screws,3.4,-eps,5+2*eps);
    }
}
module bowl_deck() {
    deck();
    translate([0,0,5-eps]) bowl();
    // Původní montážní otvory už po spojení misky s deskou nejsou potřeba.
    drill(bowl_screws,3.55,0,10);
}

module side_setscrew(x,z) {
    // M3 rovnou do začistěného otvoru nebo převrtat pro vložku dle typu.
    translate([x,0,z]) rotate([0,90,0]) cylinder(d=2.7,h=14);
}
module rotor() {
    // Otvor je v nulové souřadnici při otevření. Magnet je ve spodní ploše.
    magnet_position = sensor_point(0);
    difference() {
        union() {
            cyl(axis_x,0,0,2*rotor_radius,rotor_thick);
            cyl(axis_x,0,-hub_length,22,hub_length+eps);
        }
        cyl(z=-eps,d=port,h=rotor_thick+2*eps);
        cyl(axis_x,0,-hub_length-eps,shaft_bore,hub_length+rotor_thick+2*eps);
        side_setscrew(axis_x,-4);
        cyl(magnet_position[0],magnet_position[1],-eps,
            magnet_od+0.4,magnet_thickness+0.25+eps);
    }
}
module column() {
    difference() {
        union() {
            cyl(d=22,h=column_height);
            // Úzká příruba po směru Y. Přední hrana je mimo svod.
            span([0,-15],[0,15],10,10,5);
        }
        cyl(z=-eps,d=9.4,h=column_height+2*eps);
        cyl(z=-eps,d=bearing_seat,h=bearing_depth+eps);
        cyl(z=column_height-bearing_depth,d=bearing_seat,h=bearing_depth+eps);
        drill([[0,-15],[0,15]],3.4,-eps,5+2*eps);
    }
}

module bearing_bridge() {
    h=5;
    p0=sensor_point(0);
    p1=sensor_point(-open_angle);
    difference() {
        union() {
            span(column_bolts[0],column_bolts[1],14,14,h);
            cyl(axis_x,0,0,23,h);
            for(p=posts) {
                anchor=[axis_x, p[1]<0 ? -15 : 15];
                span(anchor,p,14,9,h);
            }
            span(p0,[129,33],13,9,h);
            span(p1,posts[0],13,9,h);
        }
        cyl(axis_x,0,-eps,14,h+2*eps);
        drill(column_bolts,3.4,-eps,h+2*eps);
        drill(posts,4.4,-eps,h+2*eps);
        drill([p0,p1],3.4,-eps,h+2*eps);
    }
}
module center_carrier() {
    // Dolní ložisko jde vložit zespodu průchozím otvorem nosníku.
    // Dvě zapuštěné M3 hlavy zachytí okraj jeho vnějšího kroužku.
    difference() {
        union() {
            bearing_bridge();
            translate([axis_x,0,5-eps]) column();
        }
        cyl(axis_x,0,-eps,bearing_seat+0.20,5+2*eps);
        for(y=[-10.5,10.5]) {
            cyl(axis_x,y,-eps,2.65,4.2);
            translate([axis_x,y,-eps])
                cylinder(d1=6.2,d2=2.65,h=1.8+eps);
        }
    }
}
module servo_bridge() {
    body_clearance = 0.6;
    body_center_y = servo_body_length/2-servo_axis_from_end;
    slot_width = servo_body_width+body_clearance;
    slot_length = servo_body_length+body_clearance;
    difference() {
        union() {
            translate([axis_x-10,-24,0]) cube([21,55,5]);
            span([axis_x,-20],posts[0],12,9,5);
            span([axis_x,25],posts[1],12,9,5);
            span([axis_x,-20],posts[2],12,9,5);
            span([axis_x,25],posts[3],12,9,5);
        }
        translate([axis_x-slot_width/2,body_center_y-slot_length/2,-eps])
            cube([slot_width,slot_length,5+2*eps]);
        // Ouška jsou v modelu souměrná vůči středu těla serva.
        for(side=[-1,1])
            cyl(axis_x,body_center_y+side*servo_mount_spacing/2,-eps,2.4,5+2*eps);
        drill(posts,4.4,-eps,5+2*eps);
    }
}
module saddle(mounts=cell_free) {
    difference() {
        union() {
            span(mounts[0],mounts[1],19,19,6);
            for(p=posts) span([axis_x,-27],p,19,9,6);
        }
        drill(mounts,cell_free_clearance,-eps,6+2*eps);
        drill(posts,4.4,-eps,6+2*eps);
        translate([axis_x-7,-9,-eps]) cube([14,29,6+2*eps]);
    }
}
module dog() {
    // Sirsi cast je pod loziskovou prickou. Uzkou casti prochazi pouze hřídel.
    difference() {
        union() {
            cyl(d=22,h=dog_base_h);
            cyl(z=dog_base_h-eps,d=13,h=dog_stem_h+eps);
        }
        cyl(z=shaft_socket_floor,d=shaft_bore,h=dog_base_h+dog_stem_h+eps);
        translate([-horn_slot_width/2,-12,-eps])
            cube([horn_slot_width,24,horn_slot_depth+eps]);
        side_setscrew(0,dog_setscrew_z);
    }
}
module horn_gauge() {
    difference() {
        translate([-15,-8,0]) cube([30,16,5.75]);
        for(i=[-1,1]) {
            width=i>0 ? 6.0 : 5.6;
            translate([i*7-width/2,-9,-eps])
                cube([width,18,2.75+eps]);
        }
    }
}

module hall_holder() {
    // Spodní otvor pro závit M3, horní průvlak pro pásek široký do 2,5 mm.
    difference() {
        union() {
            cyl(d=12,h=3);
            cyl(d=8.5,h=30);
        }
        cyl(z=-eps,d=2.7,h=8+eps);
        translate([-5,-1.6,25.2]) cube([10,3.2,1.65]);
        translate([-2.3,-4.5,28]) cube([4.6,9,2+eps]);
    }
}
module base(mounts=cell_fixed) {
    difference() {
        union() {
            translate([0,0,base_z-6]) lid_profile(6);
            translate([axis_x-9,13,base_z]) cube([18,30,cell_fixed_z-base_z]);
        }
        cyl(z=base_z-6-eps,d=hose_od-2*wall,h=6+2*eps);
        drill(tail_screws,3.5,base_z-6-eps,6+2*eps);
        drill(tie,5.6,base_z-6-eps,6+2*eps);
        drill(mounts,cell_fixed_clearance,base_z-6-eps,cell_fixed_z-base_z+6+2*eps);
    }
}
module tail() {
    difference() {
        union() {
            cyl(d=90,h=5);
            cyl(z=5-eps,d=hose_od,h=22+eps);
        }
        cyl(z=-eps,d=hose_od-2*wall,h=27+2*eps);
        drill(tail_screws,3.5,-eps,5+2*eps);
    }
}
module chute() {
    h=-11-base_z;
    difference() {
        union() {
            cyl(d=hose_od+8,h=3);
            cyl(z=3-eps,d=hose_od+0.8,h=h-3+eps);
        }
        cyl(z=-eps,d=hose_od-2*wall,h=h+2*eps);
        translate([0,0,h-2]) cylinder(d1=hose_od-2*wall,d2=hose_od-2*wall+2,h=2+eps);
    }
}
module chute_clip() {
    // M3 je v počátku, výstupek v záporném X míří k ose svodu.
    difference() {
        hull() {
            cyl(d=9,h=6);
            cyl(4.3,0,d=3,h=6);
            cyl(-4.4,0,d=3.6,h=6);
        }
        translate([-7,-5,-eps]) cube([4,10,3+eps]);
        cyl(z=-eps,d=3.4,h=6+2*eps);
    }
}

module chute_clips() {
    for(p=tail_screws)
        translate([p[0],p[1],0])
            rotate([0,0,atan2(p[1],p[0])]) chute_clip();
}

module fit_gauge() {
    difference() {
        union() {
            cylinder(d=auger_od+socket_allowance+2*wall,h=12);
            cyl(z=12-eps,d=hose_od,h=10+eps);
        }
        cyl(z=-eps,d=auger_od+socket_allowance,h=10+2*eps);
        cyl(z=10,d=hose_od-2*wall,h=12+eps);
    }
}
module bearing_coupon() {
    difference() {
        hull() {
            cyl(-13,0,0,23,7);
            cyl(13,0,0,23,7);
        }
        cyl(-13,0,-eps,9.4,7+2*eps);
        cyl(13,0,-eps,9.4,7+2*eps);
        cyl(-13,0,7-bearing_depth,bearing_seat,bearing_depth+eps);
        cyl(13,0,7-bearing_depth,bearing_seat+0.20,bearing_depth+eps);
    }
}

module drive_frame() {
    translate([0,0,column_base-5]) center_carrier();
    translate([0,0,servo_z]) servo_bridge();
    translate([0,0,saddle_z]) saddle();
    drill(posts,4,saddle_z-3,-saddle_z+11);
}
module spin(angle) {
    translate([axis_x,0,rotor_top-rotor_thick])
        rotate([0,0,angle-open_angle])
            translate([-axis_x,0,0]) rotor();
}
module enclosure() {
    translate([0,0,base_z]) shell(seam_z-base_z);
    translate([0,0,seam_z]) shell(top_z-seam_z);
}
module servo_body_preview() {
    translate([axis_x-servo_body_width/2,-servo_axis_from_end,servo_z+5-16.5])
        cube([servo_body_width,servo_body_length,18.75]);
}
module drive_detail() {
    color("gold") drive_frame();
    color("royalblue") spin(rotor_angle);
    color("silver") {
        cyl(axis_x,0,dog_z+3.45,8,44.5);
        cyl(axis_x,0,column_base,16,5);
        cyl(axis_x,0,column_top-5,16,5);
        translate([axis_x-6.35,-cell_body_length/2,cell_fixed_z+1.5])
            cube([12.7,cell_body_length,12.7]);
    }
    color("royalblue") translate([axis_x,0,dog_z]) rotate([0,0,rotor_angle]) dog();
    color("darkblue") servo_body_preview();
    color("orange")
        for (a=[0,-open_angle]) {
            p=sensor_point(a);
            translate([p[0],p[1],column_base]) hall_holder();
        }
}
module assembly(cut=false) {
    color("slategray") translate([0,0,top_z]) inlet();
    color("slategray") base();
    color("slategray") translate([0,0,base_z-6]) rotate([180,0,0]) tail();
    color("lightsteelblue") translate([0,0,base_z]) chute();
    color("darkorange") translate([0,0,base_z]) chute_clips();
    color("lightsteelblue") render()
        if(cut) intersection() {
            enclosure();
            translate([-58,0,base_z-1]) cube([230,108,190]);
        } else enclosure();
    color("orange") bowl_deck();
    drive_detail();
}

if(part=="assembly") assembly();
if(part=="cutaway") assembly(true);
if(part=="drive_detail") drive_detail();
if(part=="inlet") inlet();
if(part=="bowl_deck") bowl_deck();
if(part=="rotor") translate([0,0,rotor_thick]) rotate([180,0,0]) rotor();
if(part=="center_carrier") center_carrier();
if(part=="servo_bridge") servo_bridge();
if(part=="saddle") saddle();
if(part=="dog") dog();
if(part=="horn_gauge") horn_gauge();
if(part=="hall_holder") hall_holder();
if(part=="base") translate([0,0,-base_z+6]) base();
if(part=="chute") chute();
if(part=="chute_clip") translate([0,0,6]) rotate([180,0,0]) chute_clip();
if(part=="tail") tail();
if(part=="upper_shell") shell(top_z-seam_z);
if(part=="lower_shell") shell(seam_z-base_z);
if(part=="fit_gauge") fit_gauge();
if(part=="bearing_coupon") bearing_coupon();

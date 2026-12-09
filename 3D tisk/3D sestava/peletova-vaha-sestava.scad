use <../Zdroje/primy-pohon/peletova-vaha-primy-pohon.scad>
use <../Zdroje/polohovatelne-viko/polohovatelne-viko-64.scad>
use <../Zdroje/otocna-redukce/otocna-redukce-64.scad>

/* [Pohled] */
plast = false;
box = true;
viko = true;
svazky = true;
spojovaci_material = true;
otevreni = 30; // [0:1:120]
natrubek_otoceni = 180; // [0:1:180]
natrubek_smer = 0; // [0:1:359]

/* [Merene a nastavitelne rozmery] */
roztec_dvojice = 10;
roztec_stredu_dvojic = 54;
delka_tenzometru = 75;
sirka_tenzometru = 12.7;
vyska_tenzometru = 12.7;
delka_hridele = 44.5;
vyska_paky_od_ousek = 12.5;
vyska_tela_pod_ousky = 16.5;
podlozka_hall = 0;

/* [Rozpracovany bocni box] */
sirka_boxu = 110;
vyska_boxu = 62;
hloubka_boxu = 45;
servisni_vyrez = false;

/* [Hidden] */
$fn = 96;
export_group = "";
axis = 45;
base_plane = -108;
top_plane = 68;
seam_plane = -22;
saddle_plane = -83;
cell_plane = -99;
rotor_plane = -4.65;
drive_plane = -51;
bearing_top = -13.25;
bearing_bottom = bearing_top-26;
bridge_plane = bearing_bottom-5;
servo_ear_plane = drive_plane+1.7-vyska_paky_od_ousek;
posts = [[45,-85],[45,85],[129,-33],[129,33]];
ties = [[4,-86],[4,86],[154,-55],[154,55]];
tail_fixings = [[-40,0],[20,34.6],[20,-34.6]];
hall_positions = [[117,0],[9,-72*sin(60)]];
m2_rows = [-7.875,19.125];
fixed_cell = [for(s=[-1,1]) [axis,(roztec_stredu_dvojic+s*roztec_dvojice)/2]];
free_cell = [for(s=[-1,1]) [axis,-(roztec_stredu_dvojic+s*roztec_dvojice)/2]];
panel_x = 160;
panel_z = -65;

module component(key, shade, visible=true) {
    if (export_group==key || (export_group=="" && visible))
        color(shade) children();
}

module ring(od,id,h) {
    difference() {
        cylinder(d=od,h=h);
        translate([0,0,-0.05]) cylinder(d=id,h=h+0.1);
    }
}

module nut(d) {
    let(across=d==5 ? 8 : d==4 ? 7 : d==3 ? 5.5 : 4)
        difference() {
            cylinder(d=across/cos(30),h=d*0.78,$fn=6);
            translate([0,0,-0.05]) cylinder(d=d,h=d*0.78+0.1);
        }
}

// Závitové tyče zobrazené jmenovitým průměrem, bez šroubovice.
module rod_with_fittings(d,length,levels) {
    cylinder(d=d,h=length);
    for(z=levels) translate([0,0,z]) {
        ring(d==5 ? 10 : 8,d,0.75);
        translate([0,0,0.75]) nut(d);
    }
}

module screw(d,h,head_d,head_h) {
    cylinder(d=head_d,h=head_h);
    translate([0,0,head_h-0.01]) cylinder(d=d,h=h+0.01);
}

module inner_fasteners() {
    for(p=posts) translate([p[0],p[1],-88])
        rod_with_fittings(4,110,[
            0.6,saddle_plane+6+88,servo_ear_plane-5+88-4,
            servo_ear_plane+88,bridge_plane+88-4,bridge_plane+5+88,93
        ]);
    for(y=m2_rows) translate([axis,y,servo_ear_plane+4])
        rotate([180,0,0]) screw(2,7,3.8,1.4);
    for(p=hall_positions) translate([p[0],p[1],bridge_plane-1.6])
        screw(3,12,5.6,1.6);
    for(y=[-10.5,10.5]) translate([axis,y,bridge_plane])
        screw(3,4,6,1.7);
    for(p=fixed_cell) translate([p[0],p[1],base_plane-8])
        screw(5,19,8.5,2);
    for(p=free_cell) translate([p[0],p[1],saddle_plane+8])
        rotate([180,0,0]) screw(4,12,7,2);
}

module outer_fasteners() {
    for(p=ties) translate([p[0],p[1],-123])
        rod_with_fittings(5,205,[3,top_plane+6+123]);
    for(p=tail_fixings) translate([p[0],p[1],base_plane-13])
        screw(3,12,5.8,2);
}

module shroud_lower() {
    difference() {
        translate([0,0,base_plane]) shell(seam_plane-base_plane);
        if(servisni_vyrez)
            translate([154,-31,panel_z-22]) cube([9,62,44]);
    }
}

module rotor_aligned() {
    translate([axis,0,0]) rotate([0,0,otevreni-120])
        translate([-axis,0,0]) children();
}

module inlet_hardware() {
    for(x=[-60,60]) translate([x,-19,0]) rotate([-90,0,0]) {
        screw(4,38,7.3,2.4);
        translate([0,0,33]) nut(4);
    }
}

module inlet_parts() {
    component("lid","#64748b",viko)
        translate([0,0,top_plane]) adjustable_lid();
    translate([0,0,top_plane+14]) rotate([0,0,natrubek_smer]) {
        component("wedge_low","#3c7db1",viko) integrated_lower_wedge();
        component("clamps","#d79a45",viko) {
            centering_ring();
            clamp_pair();
            tilted_joint() rotate([0,0,90]) {
                centering_ring();
                clamp_pair();
            }
        }
        component("clamp_screws","#a2b3c2",viko && spojovaci_material) {
            inlet_hardware();
            tilted_joint() rotate([0,0,90]) inlet_hardware();
        }
        tilted_joint() rotate([0,0,natrubek_otoceni]) {
            component("wedge_high","#71849a",viko) upper_wedge();
            component("hose_clamp","#a2b3c2",viko && spojovaci_material)
                rotate([0,10,0]) translate([0,0,41]) ring(76,74.1,8);
        }
    }
}

module load_cell() {
    difference() {
        translate([axis-sirka_tenzometru/2,-delka_tenzometru/2,cell_plane+1.5])
            cube([sirka_tenzometru,delka_tenzometru,vyska_tenzometru]);
        for(y=[-3.4,3.4])
            translate([axis-sirka_tenzometru/2-0.1,y,cell_plane+1.5+vyska_tenzometru/2])
                rotate([0,90,0]) cylinder(d=10,h=sirka_tenzometru+0.2);
        for(p=concat(fixed_cell,free_cell))
            translate([p[0],p[1],cell_plane+1.4]) cylinder(d=4,h=vyska_tenzometru+0.2);
    }
}

module shaft_bearings() {
    translate([axis,0,drive_plane+3.45]) cylinder(d=8,h=delka_hridele);
    for(z=[bearing_bottom,bearing_top-5]) translate([axis,0,z]) {
        ring(16,14,5);
        ring(10.3,8,5);
    }
    translate([axis,0,bearing_top]) ring(10.2,8,0.6);
    for(p=fixed_cell) translate([p[0],p[1],cell_plane]) ring(9,5,1.5);
    for(p=free_cell) translate([p[0],p[1],saddle_plane-1.8]) ring(8,4,1.8);
}

module bearing_seals() {
    for(z=[bearing_bottom,bearing_top-5]) translate([axis,0,z+0.25])
        ring(13.9,10.4,4.5);
}

module set_screws() {
    for(z=[drive_plane+3.8,rotor_plane-4])
        translate([axis,0,z]) rotate([0,0,otevreni]) translate([7,0,0])
            rotate([0,90,0]) cylinder(d=3,h=4);
}

module servo_case() {
    translate([axis-6.1,-5.5,servo_ear_plane-vyska_tela_pod_ousky])
        cube([12.2,22.25,vyska_tela_pod_ousky+2.25]);
    for(y=m2_rows) difference() {
        translate([axis-6.1,y-2.4,servo_ear_plane]) cube([12.2,4.8,2.25]);
        translate([axis,y,servo_ear_plane-0.05]) cylinder(d=2,h=2.35);
    }
    translate([axis,0,servo_ear_plane+2.25]) cylinder(d=10,h=6.9);
}

module servo_horn() {
    translate([axis,0,servo_ear_plane+8.8]) rotate([0,0,otevreni]) {
        cylinder(d=5.1,h=2.3);
        translate([0,0,1.65]) hull()
            for(y=[-14,0,14]) translate([0,y,0]) cylinder(d=y==0 ? 5.5 : 4,h=2);
    }
}

module hall_socket(i) {
    p=hall_positions[i];
    translate([p[0],p[1],bearing_bottom+podlozka_hall])
        rotate([0,0,i==0 ? 0 : 163]) children();
}

module hall_chips(with_leads=false) {
    for(i=[0:1]) hall_socket(i) {
        if(with_leads)
            for(y=[-1.25,0,1.25])
                translate([1.5,y,25.9]) rotate([0,90,0]) cylinder(d=0.46,h=8);
        else translate([-2.4,-2.05,25.2]) cube([4.1,4.1,1.55]);
    }
}

module cable(points,d) {
    for(i=[0:len(points)-2]) hull() {
        translate(points[i]) sphere(d=d,$fn=12);
        translate(points[i+1]) sphere(d=d,$fn=12);
    }
}

module cable_routes() {
    for(i=[0:1]) {
        p=hall_positions[i];
        cable([[p[0]+(i==0 ? 8 : -8),p[1],bearing_bottom+26],
            [p[0]+(i==0 ? 12 : -12),p[1],bearing_bottom+6],
            [p[0]+(i==0 ? 12 : 26),p[1]+(i==0 ? 15 : -18),-66],
            [143,i==0 ? 19 : -21,-70],[161,i==0 ? 19 : -21,-65]],2);
    }
    cable([[axis,17,servo_ear_plane-10],[axis+6,21,-81],[111,20,-82],
        [146,2,-77],[161,2,-65]],2.8);
    cable([[axis,36,cell_plane+4],[axis,46,-101],[110,32,-99],[145,12,-81],[161,8,-66]],2.3);
}

module panel_box() {
    difference() {
        union() {
            translate([panel_x,-sirka_boxu/2,panel_z-vyska_boxu/2])
                cube([hloubka_boxu,sirka_boxu,vyska_boxu]);
            translate([panel_x,-41,panel_z-40]) cube([3.2,82,80]);
        }
        translate([panel_x-0.1,-sirka_boxu/2+2.5,panel_z-vyska_boxu/2+2.5])
            cube([hloubka_boxu-2.4,sirka_boxu-5,vyska_boxu-5]);
        translate([panel_x+hloubka_boxu-3.5,-32,panel_z-2]) cube([4,64,16]);
        for(y=[-26,0,26]) translate([panel_x+hloubka_boxu-3.5,y,panel_z-20])
            rotate([0,90,0]) cylinder(d=12.3,h=4);
        for(y=[-34,34],z=[-35.5,35.5]) translate([panel_x-0.1,y,panel_z+z])
            rotate([0,90,0]) cylinder(d=3.4,h=3.4);
        translate([panel_x+12,-5,panel_z-vyska_boxu/2-0.1]) cube([4,10,3.1]);
    }
}

module panel_boards() {
    translate([panel_x+hloubka_boxu-6.2,-42,panel_z-12]) cube([1.6,84,38]);
    translate([panel_x+20,-35,panel_z-24]) cube([1.6,70,50]);
    for(y=[-29,29],z=[-19,19])
        translate([panel_x+21.6,y,panel_z+z]) rotate([0,90,0]) ring(7,3.2,16);
}

module panel_parts() {
    component("panel_box","#4b5565",box) panel_box();
    component("panel_boards","#27755f",box) panel_boards();
    component("panel_display","#8ba67b",box)
        translate([panel_x+hloubka_boxu-4.8,-33,panel_z-3]) cube([4.5,66,18]);
    component("panel_controls","#374151",box) {
        for(y=[-26,0,26]) translate([panel_x+hloubka_boxu-10,y,panel_z-20])
            rotate([0,90,0]) cylinder(d=11.8,h=12);
        translate([panel_x+17,-28,panel_z-9]) cube([3,18,44]);
        translate([panel_x+17,4,panel_z+6]) cube([3,24,17]);
        for(y=[-25,-8,13])
            translate([panel_x+12,y,panel_z-22]) cube([8,10,7]);
    }
    component("panel_usb","#a2b3c2",box)
        translate([panel_x+12.4,-4.6,panel_z-vyska_boxu/2]) cube([3.2,9.2,7]);
}

component("base","#64748b") base(fixed_cell);
component("tail","#64748b") translate([0,0,base_plane-6]) rotate([180,0,0]) tail();
component("chute","#91adc5") translate([0,0,base_plane]) chute();
component("bowl","#d99b48") bowl_deck();
component("rotor","#4876c6") rotor_aligned() translate([0,0,rotor_plane]) rotor();
component("magnet","#b76d57")
    rotor_aligned() translate([117,0,rotor_plane+0.1]) cylinder(d=10,h=2);
component("dog","#4876c6") translate([axis,0,drive_plane]) rotate([0,0,otevreni]) dog();
component("carrier","#d99b48") translate([0,0,bridge_plane]) center_carrier();
component("servo_bridge","#d99b48") translate([0,0,servo_ear_plane-5]) servo_bridge();
component("saddle","#d99b48") translate([0,0,saddle_plane]) saddle(free_cell);
component("hall_holders","#e5a84e") for(i=[0:1]) hall_socket(i) hall_holder();
component("hall_chips","#364059") hall_chips();
component("hall_leads","#a2b3c2") hall_chips(true);
component("wires","#a46754",svazky) cable_routes();
component("load_cell","#b7c3ca") load_cell();
component("shaft_bearings","#a2b3c2") shaft_bearings();
component("bearing_seals","#354153") bearing_seals();
component("servo","#324463") servo_case();
component("horn","#505d75") servo_horn();
component("shell_low","#a9bace",plast) shroud_lower();
component("shell_high","#a9bace",plast) translate([0,0,seam_plane]) shell(top_plane-seam_plane);
component("hardware_inner","#a2b3c2",spojovaci_material) {
    inner_fasteners();
    set_screws();
}
component("hardware_outer","#a2b3c2",spojovaci_material) outer_fasteners();
inlet_parts();
panel_parts();

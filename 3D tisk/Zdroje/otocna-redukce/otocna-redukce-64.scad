// Otocna redukce se dvema kliny. Jednotky mm, studeny stolni prototyp.
part = "assembly"; // [assembly,section,lower_wedge,upper_wedge,pilot_ring,clamp_half,azimuth_clamp_half]
wedge_angle = 10; // Jeden klin; nastavitelny odklon obou klinu je 0 az dvojnasobek.
twist = 90; // 0 = souose; 180 = nejvetsi odklon. Jen pro nahled.
spigot_od = 64;
socket_allowance = 0.8;
flow_d = 58;
spigot_length = 18;
socket_length = 22;
$fn = 120;

eps = 0.02;
flange_r = 50;
flange_h = 5;
flange_back_r = 45;
pilot_od = 73;
pilot_half_h = 2.2;
pilot_clearance = 0.55;
joint_bore = 60;
neck_od = 74;
sleeve_od = spigot_od+socket_allowance;
lower_shoulder = -23;
azimuth_land = 8; // Prekryti objimky na kazete a valcove ploche redukce.
box_inlet_od = 71.2;
upper_shoulder = 22;
upper_bore_start = 29;
upper_end = upper_bore_start+socket_length;

// Osa napojovaciho hrdla prochazi stredem otocneho spoje.
module neck_axis() {
    rotate([0,wedge_angle,0]) children();
}
module disk(d,z,h=2*eps) {
    translate([0,0,z]) cylinder(d=d,h=h);
}
module transition(joint_d,joint_z,neck_d,neck_z) {
    hull() {
        disk(joint_d,joint_z);
        neck_axis() disk(neck_d,neck_z);
    }
}
module flange_upper() {
    cylinder(r1=flange_r,r2=flange_back_r,h=flange_h);
}
module lower_wedge() {
    difference() {
        union() {
            mirror([0,0,1]) flange_upper();
            transition(2*flange_back_r,-flange_h,neck_od,lower_shoulder+azimuth_land);
            neck_axis() {
                disk(neck_od,lower_shoulder,azimuth_land+eps);
                disk(spigot_od,lower_shoulder-spigot_length+0.9,spigot_length-0.8);
                translate([0,0,lower_shoulder-spigot_length])
                    cylinder(d1=spigot_od-1.6,d2=spigot_od,h=1);
            }
        }
        transition(joint_bore,-eps,flow_d,lower_shoulder+azimuth_land);
        disk(pilot_od+pilot_clearance,-pilot_half_h-0.28,pilot_half_h+0.28+eps);
        neck_axis()
            disk(flow_d,lower_shoulder-spigot_length-eps,spigot_length+azimuth_land+4*eps);
    }
}
module upper_wedge() {
    difference() {
        union() {
            flange_upper();
            transition(2*flange_back_r,flange_h-eps,neck_od,upper_shoulder);
            neck_axis() disk(neck_od,upper_shoulder-eps,upper_end-upper_shoulder+eps);
        }
        transition(joint_bore,-eps,flow_d,upper_shoulder);
        disk(pilot_od+pilot_clearance,-eps,pilot_half_h+0.28+eps);
        neck_axis() {
            disk(flow_d,upper_shoulder-eps,upper_bore_start-upper_shoulder-3+2*eps);
            translate([0,0,upper_bore_start-3-eps])
                cylinder(d1=flow_d,d2=sleeve_od,h=3+2*eps);
            disk(sleeve_od,upper_bore_start-eps,socket_length+3*eps);
            translate([0,0,upper_end-1.3])
                cylinder(d1=sleeve_od,d2=sleeve_od+1.6,h=1.3+eps);
            // Dve protilehle pruzne drazky pod nerezovou hadicovou sponu.
            translate([-neck_od/2-eps,-0.7,upper_end-13])
                cube([neck_od+2*eps,1.4,13+eps]);
        }
    }
}
module pilot_ring() {
    difference() {
        disk(pilot_od,0,2*pilot_half_h);
        disk(joint_bore+0.15,-eps,2*pilot_half_h+2*eps);
    }
}

module split_collar(profile,lug_center,bolt_x,bottom,top) {
    mid = (top+bottom)/2;
    difference() {
        intersection() {
            union() {
                rotate_extrude(convexity=4) polygon(profile);
                for (side=[-1,1])
                    translate([side*lug_center,0,mid])
                        cube([18,27,top-bottom],center=true);
            }
            translate([-72,1.5,bottom-eps])
                cube([144,60,top-bottom+2*eps]);
        }
        for (x=[-bolt_x,bolt_x])
            translate([x,14,mid])
                rotate([90,0,0]) cylinder(d=4.5,h=15);
    }
}
module clamp_half() {
    small_r = flange_back_r+0.55;
    split_collar([
        [small_r,-5.85],[55,-5.85],[55,5.85],[small_r,5.85],
        [small_r,flange_h],[flange_r+0.55,0],[small_r,-flange_h]
    ],59,60,-5.85,5.85);
}
module azimuth_clamp_half() {
    lower_r = box_inlet_od/2+0.35;
    upper_r = neck_od/2+0.35;
    split_collar([
        [lower_r,-7.5],[42,-7.5],[42,7.5],[upper_r,7.5],
        [upper_r,0],[lower_r,0]
    ],46,48,-7.5,7.5);
}
module joint(cut=false) {
    rotate([0,-wedge_angle,0]) {
        color("steelblue") enough_half(cut) lower_wedge();
        color("lightslategrey") enough_half(cut) rotate([0,0,twist]) upper_wedge();
        color("gray") enough_half(cut) translate([0,0,-pilot_half_h]) pilot_ring();
        color("orange") {
            clamp_half();
            if (!cut) rotate([0,0,180]) clamp_half();
        }
        color("gold") neck_axis() translate([0,0,lower_shoulder]) {
            azimuth_clamp_half();
            if (!cut) rotate([0,0,180]) azimuth_clamp_half();
        }
    }
}
module enough_half(cut) {
    if(cut)
        intersection() {
            children();
            translate([-95,0,-95]) cube([190,96,190]);
        }
    else children();
}
module print_lower() {
    rotate([180,0,0]) lower_wedge();
}

assert(wedge_angle>=0 && wedge_angle<=18, "18 stupnu je horni navrhova mez klinu.");
assert(flow_d<=spigot_od-4, "Natrubek musi mit rezervu pro stenu.");
if(part=="assembly") joint();
if(part=="section") joint(true);
if(part=="lower_wedge") print_lower();
if(part=="upper_wedge") upper_wedge();
if(part=="pilot_ring") pilot_ring();
if(part=="clamp_half") translate([0,0,5.85]) clamp_half();
if(part=="azimuth_clamp_half") translate([0,0,7.5]) azimuth_clamp_half();

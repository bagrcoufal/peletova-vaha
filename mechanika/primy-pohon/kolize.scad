include <peletova-vaha-primy-pohon.scad>
module servo_dummy() { translate([axis_x-6.1,-6,-81]) cube([12.2,22.8,28.5]); }
module fixed_path() {
    enclosure();
    translate([0,0,base_z]) chute();
    translate([0,0,top_z]) inlet();
    base();
}
module weighed_stationary() {
    drive_frame();
    bowl_deck();
    for(a=[0,-open_angle]) {
        p=sensor_point(a);
        translate([p[0],p[1],column_base]) hall_holder();
    }
    drill([[axis_x,-10.5],[axis_x,10.5]],6.2,column_base-5-0.35,0.35);
    servo_dummy();
}
module coupler(a) { translate([axis_x,0,dog_z]) rotate([0,0,a]) dog(); }
union() {
    intersection() { fixed_path(); weighed_stationary(); }
    for(a=[0:2.5:120]) {
        intersection() {
            union() {spin(a); coupler(a);}
            union() {fixed_path(); weighed_stationary();}
        }
    }
}

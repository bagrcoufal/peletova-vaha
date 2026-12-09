// Čelo tiskni v této orientaci, vnější stranou na podložce. Jednotky mm.
dil = "zkusebni_celo"; // [zkusebni_celo,navrh_boxu]
lcd_sirka = 106;
lcd_vyska = 35.5;
lcd_roztec_x = 115;
lcd_roztec_y = 37;
lcd_hloubka_k_dosednuti = 5;
lcd_presah = 1;
lcd_vule = 0.5;
lcd_pilot = 2.0;
tlacitko_prumer = 12;
tlacitko_vule = 0.3;

$fn = 96;
eps = 0.02;
celo_sirka = 132;
celo_vyska = 64;
celo_tloustka = 3;
lcd_y = 9;
tlacitko_y = -20;

module lcd_mounts() {
    for(x=[-lcd_roztec_x/2,lcd_roztec_x/2],y=[-lcd_roztec_y/2,lcd_roztec_y/2])
        translate([x,lcd_y+y,0]) children();
}

module tlacitka() {
    for(x=[-32,0,32]) translate([x,tlacitko_y,0]) children();
}

module lcd_window(w,h,z,depth) {
    translate([-w/2,lcd_y-h/2,z]) cube([w,h,depth]);
}

module panel_face() {
    lcd_seat = lcd_hloubka_k_dosednuti-lcd_presah;
    assert(lcd_seat>=celo_tloustka && lcd_seat>1.0, "Dosedací rovina LCD musí zůstat za čelem.");
    difference() {
        union() {
            translate([-celo_sirka/2,-celo_vyska/2,0])
                cube([celo_sirka,celo_vyska,celo_tloustka]);
            lcd_mounts() translate([0,0,celo_tloustka-eps])
                cylinder(d=7.4,h=lcd_seat-celo_tloustka+eps);
        }
        lcd_window(lcd_sirka+lcd_vule,lcd_vyska+lcd_vule,-eps,lcd_seat+2*eps);
        lcd_mounts() translate([0,0,1.0])
            cylinder(d=lcd_pilot,h=lcd_seat-1.0+eps);
        tlacitka() translate([0,0,-eps])
            cylinder(d=tlacitko_prumer+tlacitko_vule,h=celo_tloustka+2*eps);
    }
}

module rear_flange(depth) {
    difference() {
        translate([-41,-40,depth-3.2]) cube([82,80,3.2]);
        translate([-31,-22,depth-3.2-eps]) cube([62,44,3.2+2*eps]);
        for(x=[-34,34],y=[-36,36])
            translate([x,y,depth-3.2-eps]) cylinder(d=3.4,h=3.2+2*eps);
    }
}

module panel_box_draft(depth=45) {
    // Výřez USB-C a úchyty elektroniky se doplní podle součástek.
    side_wall = 2.5;
    union() {
        panel_face();
        difference() {
            translate([-celo_sirka/2,-celo_vyska/2,celo_tloustka-eps])
                cube([celo_sirka,celo_vyska,depth-3.2-celo_tloustka+2*eps]);
            translate([-celo_sirka/2+side_wall,-celo_vyska/2+side_wall,celo_tloustka-eps])
                cube([celo_sirka-2*side_wall,celo_vyska-2*side_wall,depth-celo_tloustka]);
        }
        // Zadní rámeček propojuje široké bočnice s užší dosedací přírubou.
        difference() {
            translate([-celo_sirka/2,-celo_vyska/2,depth-6])
                cube([celo_sirka,celo_vyska,2.9]);
            translate([-31,-22,depth-6-eps]) cube([62,44,2.9+2*eps]);
        }
        rear_flange(depth);
    }
}

module panel_lcd_preview() {
    lcd_window(lcd_sirka,lcd_vyska,-lcd_presah,lcd_hloubka_k_dosednuti);
}

module panel_buttons_preview() {
    tlacitka() {
        translate([0,0,-2.5]) cylinder(d=15,h=2.5);
        cylinder(d=tlacitko_prumer,h=9);
    }
}

if(dil=="zkusebni_celo") panel_face();
if(dil=="navrh_boxu") panel_box_draft();

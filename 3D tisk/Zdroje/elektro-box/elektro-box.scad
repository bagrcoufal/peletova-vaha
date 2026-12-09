// Jednotky mm. Výchozí detail je výřez z boxu pro prohlížení.
/* [Pohled] */
dil = "detail_usb"; // [detail_usb:Detail držáku USB-C,navrh_boxu:Celý box,zkusebni_celo:Zkušební čelo pro tisk]

/* [Čelo] */
lcd_sirka = 106;
lcd_vyska = 35.5;
lcd_roztec_x = 115;
lcd_roztec_y = 37;
lcd_hloubka_k_dosednuti = 5;
lcd_presah = 1;
lcd_vule = 0.5;
lcd_pilot = 2.0;
tlacitko_prumer = 11.5;
tlacitko_vule = 0.3;

/* [USB-C] */
usb_roztec = 16.5;
usb_presah_pres_hranu_desky = 1.5;
usb_vzdalenost_osy_sroubu_od_cela = 3.5;
usb_vodici_prumer = 2.0;
usb_okno_sirka = 9.6; // Zkušební hodnota; přeměř kovové tělo.
usb_okno_vyska = 4.0; // Zkušební hodnota; přeměř kovové tělo.
usb_stred_okna_od_dosednuti_desky = 3.3; // Zkušební hodnota.
usb_sirka_ulevy_pod_deskou = 25; // Zkušební hodnota.

/* [Hidden] */

$fn = 96;
eps = 0.02;
celo_sirka = 132;
celo_vyska = 64;
celo_tloustka = 3;
lcd_y = 9;
tlacitko_y = -20;
tloustka_bocnice = 2.5;
usb_dosednuti_z = 16;
usb_podlaha_y = -celo_vyska/2;
usb_osa_y = usb_podlaha_y+usb_vzdalenost_osy_sroubu_od_cela;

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

module usb_mounts() {
    for(x=[-usb_roztec/2,usb_roztec/2])
        translate([x,usb_osa_y,usb_dosednuti_z]) children();
}

module usb_mount_bosses() {
    usb_mounts() hull() {
        translate([0,0,-4]) cylinder(d=5.8,h=4);
        translate([-2.9,usb_podlaha_y-usb_osa_y,-4]) cube([5.8,1.8,4]);
    }
}

module usb_openings() {
    z_center = usb_dosednuti_z+usb_stred_okna_od_dosednuti_desky;
    translate([-usb_okno_sirka/2,usb_podlaha_y-eps,z_center-usb_okno_vyska/2])
        cube([usb_okno_sirka,tloustka_bocnice+2*eps,usb_okno_vyska]);

    // Deska začíná 1,5 mm za vnějším lícem; standardní dno má 2,5 mm.
    retained_wall = usb_presah_pres_hranu_desky-0.25;
    assert(retained_wall>0.8 && retained_wall<tloustka_bocnice,
        "Odlehčení pod hranou USB desky musí ponechat stěnu.");
    translate([-usb_sirka_ulevy_pod_deskou/2,usb_podlaha_y+retained_wall,usb_dosednuti_z-0.25])
        cube([usb_sirka_ulevy_pod_deskou,tloustka_bocnice-retained_wall+eps,6]);

    usb_mounts() translate([0,0,-3.3]) cylinder(d=usb_vodici_prumer,h=3.3+eps);
}

module panel_box_draft(depth=45) {
    difference() {
        union() {
            panel_face();
            difference() {
                translate([-celo_sirka/2,-celo_vyska/2,celo_tloustka-eps])
                    cube([celo_sirka,celo_vyska,depth-3.2-celo_tloustka+2*eps]);
                translate([-celo_sirka/2+tloustka_bocnice,-celo_vyska/2+tloustka_bocnice,celo_tloustka-eps])
                    cube([celo_sirka-2*tloustka_bocnice,celo_vyska-2*tloustka_bocnice,depth-celo_tloustka]);
            }
            // Zadní rámeček propojuje široké bočnice s dosedací přírubou.
            difference() {
                translate([-celo_sirka/2,-celo_vyska/2,depth-6])
                    cube([celo_sirka,celo_vyska,2.9]);
                translate([-31,-22,depth-6-eps]) cube([62,44,2.9+2*eps]);
            }
            rear_flange(depth);
            usb_mount_bosses();
        }
        usb_openings();
    }
}

module panel_usb_preview() {
    z_center = usb_dosednuti_z+usb_stred_okna_od_dosednuti_desky;
    translate([-(usb_okno_sirka-0.4)/2,usb_podlaha_y,z_center-(usb_okno_vyska-0.4)/2])
        cube([usb_okno_sirka-0.4,6,usb_okno_vyska-0.4]);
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

module panel_usb_detail() {
    // Otoč výřez dnem dolů, aby byly sloupky vidět zevnitř.
    rotate([90,0,0])
        translate([0,-usb_podlaha_y,-usb_dosednuti_z])
            intersection() {
                panel_box_draft();
                translate([-24,usb_podlaha_y-eps,usb_dosednuti_z-8])
                    cube([48,15,20]);
            }
}

if(dil=="detail_usb") panel_usb_detail();
if(dil=="zkusebni_celo") panel_face();
if(dil=="navrh_boxu") panel_box_draft();

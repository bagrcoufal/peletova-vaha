// Jednotky mm. Výchozí detail je výřez z boxu pro prohlížení.
/* [Pohled] */
dil = "detail_usb"; // [detail_usb:Detail držáku USB-C,navrh_boxu:Celý box,rozlozeni_elektroniky:Rozložení elektroniky,mustek_pajiveho_pole:Můstek pájivého pole,kolebka_nano:Kolébka Nano,zkusebni_celo:Zkušební čelo pro tisk]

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

/* [Rozmery desek] */
pajive_pole_sirka = 70;
pajive_pole_vyska = 30;
pajive_pole_roztec_x = 66;
pajive_pole_roztec_y = 26;
pajive_pole_posun_y = 0; // 0 je střed boxu.
hx711_sirka = 21;
hx711_vyska = 34;
hx711_roztec = 15;
hx711_od_okraje = 5; // Střed otvorů od bližší krátké hrany.
montazni_prumer_desek = 3; // LCD, USB-C, HX711 a pájivé pole.
hx711_vodici_prumer = 2; // Předvrtání ve sloupku pro šroub M2,5.
/* [Kolébka Nano V3.0] */
nano_sirka = 18;
nano_vyska = 43.2;
nano_tloustka = 1.6;
nano_vule = 0.45; // Celková montážní vůle přes šířku i délku desky.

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
pole_stred = [0,pajive_pole_posun_y,26];
mustek_tloustka = 4;
mustek_vyska_distancni = 2;
mustek_dosednuti = pole_stred[2]-mustek_tloustka-mustek_vyska_distancni;
mustek_konec_y = celo_vyska/2-tloustka_bocnice-0.5;
mustek_sroub_y = mustek_konec_y-2.5;
hx_stred = [-50,-11,25];
nano_stred = [50,5,26];
nano_dosednuti = 7;
nano_ram_tloustka = 2.6;
nano_pul_sirka = (nano_sirka+nano_vule)/2;
nano_pul_delka = (nano_vyska+nano_vule)/2;
nano_sroub_x = 10.6;
nano_sroub_roztec = 24;
nano_vnejsi_okraj = nano_pul_sirka+3.1;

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
            hx711_supports();
            perfboard_bridge_anchors();
            nano_box_anchors();
        }
        usb_openings();
        nano_box_position() nano_screw_positions() translate([0,0,-6])
            cylinder(d=2,h=6+eps);
        perfboard_bridge_ends() translate([0,0,-6])
            cylinder(d=2,h=6+eps);
        hx711_mounts() translate([0,0,-6])
            cylinder(d=hx711_vodici_prumer,h=6+eps);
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

module pcb_outline(center,width,height,thickness=1.6) {
    translate(center+[-width/2,-height/2,0]) cube([width,height,thickness]);
}

module panel_lcd_board_preview() {
    // Zadní obrys a konektor LCD jsou odhad pro rozvržení.
    lcd_seat = lcd_hloubka_k_dosednuti-lcd_presah;
    difference() {
        pcb_outline([0,lcd_y,lcd_seat],123,43);
        lcd_mounts() translate([0,0,lcd_seat-eps])
            cylinder(d=montazni_prumer_desek,h=1.6+2*eps);
    }
}

module perfboard_x_positions() {
    for(x=[-pajive_pole_roztec_x/2,pajive_pole_roztec_x/2])
        translate([pole_stred[0]+x,0,0]) children();
}

module perfboard_y_positions() {
    for(y=[-pajive_pole_roztec_y/2,pajive_pole_roztec_y/2])
        translate([0,pole_stred[1]+y,0]) children();
}

module perfboard_end_positions() {
    for(y=[-mustek_sroub_y,mustek_sroub_y]) translate([0,y,0]) children();
}

module perfboard_bridge_ends() {
    perfboard_x_positions() perfboard_end_positions()
        translate([0,0,mustek_dosednuti]) children();
}

module perfboard_bridge_anchors() {
    perfboard_x_positions() for(side=[-1,1]) {
        scale([1,side,1]) translate([0,mustek_sroub_y,mustek_dosednuti-7]) hull() {
            cylinder(d=8,h=7);
            translate([-3.5,mustek_konec_y-mustek_sroub_y+0.35,0]) cube([7,0.65,7]);
        }
    }
}

module perfboard_bridge() {
    // Můstek tiskni širokou stranou na podložce. Distanční výstupky dávají prostor pájeným vývodům.
    difference() {
        union() {
            translate([-4,-mustek_konec_y,0])
                cube([8,2*mustek_konec_y,mustek_tloustka]);
            perfboard_y_positions() translate([0,0,mustek_tloustka-eps])
                cylinder(d=6,h=mustek_vyska_distancni+eps);
        }
        perfboard_end_positions() translate([0,0,-eps])
            cylinder(d=2.8,h=mustek_tloustka+2*eps);
        perfboard_y_positions() translate([0,0,1.4])
            cylinder(d=2,h=mustek_tloustka+mustek_vyska_distancni-1.4+eps);
    }
}

module panel_perfboard_bridges() {
    perfboard_x_positions() translate([0,0,mustek_dosednuti]) perfboard_bridge();
}

module panel_perfboard_preview() {
    difference() {
        pcb_outline(pole_stred,pajive_pole_sirka,pajive_pole_vyska);
        perfboard_x_positions() perfboard_y_positions()
            translate([0,0,pole_stred[2]-eps])
                cylinder(d=montazni_prumer_desek,h=1.6+2*eps);
    }
}

module hx711_mounts() {
    for(x=[-hx711_roztec/2,hx711_roztec/2])
        translate(hx_stred+[x,-hx711_vyska/2+hx711_od_okraje,0]) children();
}

module hx711_supports() {
    hole_y = hx_stred[1]-hx711_vyska/2+hx711_od_okraje;
    height = hx_stred[2]-celo_tloustka+eps;
    hx711_mounts() translate([0,0,-height]) hull() {
        cylinder(d=7,h=height);
        translate([-2.8,usb_podlaha_y+tloustka_bocnice-hole_y-eps,0])
            cube([5.6,1.4,height]);
    }
}

module panel_hx_board_preview() {
    difference() {
        pcb_outline(hx_stred,hx711_sirka,hx711_vyska);
        hx711_mounts() translate([0,0,-eps])
            cylinder(d=montazni_prumer_desek,h=1.6+2*eps);
    }
}

module nano_screw_positions() {
    for(y=[-nano_sroub_roztec/2,nano_sroub_roztec/2])
        translate([nano_sroub_x,y,0]) children();
}

module nano_box_position() {
    translate(nano_stred-[0,0,nano_dosednuti]) children();
}

module nano_box_anchors() {
    wall_x = celo_sirka/2-tloustka_bocnice-nano_stred[0]-nano_sroub_x;
    nano_box_position() nano_screw_positions() translate([0,0,-7]) hull() {
        cylinder(d=6,h=7);
        translate([wall_x-0.8,-3,0]) cube([1,6,7]);
    }
}

module nano_corner() {
    clip_z = nano_dosednuti+nano_tloustka+0.25;
    translate([nano_pul_sirka-1.6,nano_pul_delka-2.6,nano_ram_tloustka-eps])
        cube([1.12,3.05,nano_dosednuti-nano_ram_tloustka+eps]);
    translate([nano_pul_sirka-1.6,nano_pul_delka,nano_dosednuti-eps])
        cube([1.25,1.3,1.35]);
    translate([0,nano_pul_delka-0.65,0]) rotate([90,0,0])
        linear_extrude(height=1.9)
            polygon([
                [nano_pul_sirka,nano_ram_tloustka-eps],
                [nano_pul_sirka,clip_z],
                [nano_pul_sirka-0.55,clip_z],
                [nano_pul_sirka+0.05,clip_z+1.35],
                [nano_pul_sirka+1.2,clip_z+1.35],
                [nano_pul_sirka+1.2,nano_ram_tloustka-eps]
            ]);
}

module nano_cradle() {
    half_length = nano_pul_delka+1.65;
    assert(nano_stred[0]+nano_vnejsi_okraj<celo_sirka/2-tloustka_bocnice,
        "Kolébka se rozšířila až k bočnici boxu.");
    difference() {
        union() {
            for(side=[-1,1]) {
                scale([side,1,1]) translate([nano_pul_sirka-0.15,-half_length,0])
                    cube([3.25,2*half_length,nano_ram_tloustka]);
                scale([1,side,1]) translate([-nano_vnejsi_okraj,half_length-3.1,0])
                    cube([2*nano_vnejsi_okraj,3.1,nano_ram_tloustka]);
            }
            for(x=[-1,1],y=[-1,1]) scale([x,y,1]) nano_corner();
        }
        nano_screw_positions() translate([0,0,-eps])
            cylinder(d=2.8,h=nano_ram_tloustka+2*eps);
    }
}

module panel_nano_board_preview() {
    pcb_outline(nano_stred,nano_sirka,nano_vyska,nano_tloustka);
}

module panel_usb_board_preview() {
    board_bottom = usb_podlaha_y+usb_presah_pres_hranu_desky;
    difference() {
        pcb_outline([0,board_bottom+6,usb_dosednuti_z],22,12);
        usb_mounts() translate([0,0,-eps]) cylinder(d=montazni_prumer_desek,h=1.6+2*eps);
    }
}

module perfboard_pad(column,row) {
    // Mřížka A–X (indexy 0–23) a 01–10, viz dokumentace/osazeni-pajiveho-pole.md.
    translate(pole_stred+[(column-11.5)*2.54,(row-5.5)*2.54,1.6]) children();
}

module perfboard_header(column,row,pins,vertical=false) {
    perfboard_pad(column,row) rotate([0,0,vertical ? 90 : 0])
        translate([-1.27,-1.27,0]) cube([pins*2.54,2.54,6]);
}

module perfboard_right_angle(column,row,pins,direction,plug_envelope=false) {
    // Jmenovitá obálka lišty a zástrčky s kabelem, souřadnice mřížky jsou stejné.
    perfboard_pad(column,row) scale([1,direction,1]) {
        if (plug_envelope)
            translate([-1.65,4.52,0.5]) cube([pins*2.54+0.76,8.98,5.5]);
        else {
            translate([-1.27,-1.27,0]) cube([pins*2.54,2.54,4]);
            for(pin=[0:pins-1]) translate([pin*2.54-0.32,1.27,2.08])
                cube([0.64,3.2,0.64]);
        }
    }
}

module perfboard_long_edge_connectors(plug_envelope=false) {
    perfboard_right_angle(0,9,4,1,plug_envelope); // J5 HX711
    perfboard_right_angle(5,9,5,1,plug_envelope); // J2 Hall
    perfboard_right_angle(11,9,9,1,plug_envelope); // J4 LCD
    perfboard_right_angle(0,4,8,-1,plug_envelope); // J6a Nano
    perfboard_right_angle(9,4,8,-1,plug_envelope); // J6b Nano
}

module panel_headers_preview(long_edges=true) {
    if(long_edges) perfboard_long_edge_connectors();
    perfboard_header(17,7,4); // J8 tlačítka
    perfboard_header(21,7,2,true); // JP1
    perfboard_header(22,3,3,true); // J1 servo
    perfboard_pad(19,2) translate([-3.5,-2.5,0]) cube([7,10.08,7.5]); // J7 USB-C, svorka
    perfboard_pad(11,6.1) translate([0,0,3.8]) rotate([0,90,0])
        cylinder(d=7.6,h=10); // Orientační obálka kondenzátoru C1 naležato
    translate(hx_stred+[-8,10,1.6]) cube([16,3,6]);
    translate(hx_stred+[-5.5,-13,1.6]) cube([11,3,6]);
    translate(hx_stred+[-5,-4,1.6]) cube([10,8,1.5]);
    for(x=[-7.5,7.5])
        translate(nano_stred+[x-1.3,-19,1.6]) cube([2.6,38,5]);
    // Mini-USB směřuje do volného prostoru pod Nano.
    translate(nano_stred+[-4,-24,1.6]) cube([8,8,3.8]);
}

module panel_electronics_layout() {
    // Pohled zezadu bez rámu; montážní rozteče se zatím nevrtají.
    color("#c1c9d1") intersection() {
        panel_box_draft();
        translate([-70,-36,-eps]) cube([140,72,37]);
    }
    color("#3d7c61") panel_lcd_board_preview();
    color("#c1c9d1") panel_perfboard_bridges();
    color("#43865d") panel_perfboard_preview();
    color("#35674c") panel_hx_board_preview();
    color("#c1c9d1") nano_box_position() nano_cradle();
    color("#3d6c9e") panel_nano_board_preview();
    color("#ad463e") panel_usb_board_preview();
    color("#323f4e") panel_headers_preview();
    color("#9daab8") panel_usb_preview();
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
if(dil=="rozlozeni_elektroniky") panel_electronics_layout();
if(dil=="mustek_pajiveho_pole") perfboard_bridge();
if(dil=="kolebka_nano") nano_cradle();

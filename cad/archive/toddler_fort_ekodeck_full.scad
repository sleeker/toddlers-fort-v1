// ============================================================================
// Archive: Ekodeck Composite Cladding Full Model (Shared Gemini chat Turn 8)
// Dimensions in millimeters (mm)
// Note: Final build switched panel cladding to 90x22mm pine slats (see cad/toddler_fort_full.scad).
// ============================================================================

platform_w = 1600;
deck_h = 600;
railing_h = 600;
ground_depth = 600;
post_w = 90;
post_l = 1800;
frame_d = 45;
frame_w = 90;
slat_w = 90;
slat_t = 22;
comp_w = 137;
comp_t = 23;
comp_gap = 10;
panel_w = 1420;

slide_l = 1800;
slide_h = 600;
slide_w = 400;
slide_ang = asin(slide_h / slide_l);

ramp_w = 800;
ramp_base = 1000;
ramp_ang = atan(deck_h / ramp_base);
ramp_l = sqrt(ramp_base*ramp_base + deck_h*deck_h);

lad_w = 600;
lad_base = 500;
lad_ang = atan(deck_h / lad_base);
lad_l = sqrt(lad_base*lad_base + deck_h*deck_h);

module main_posts() {
    color("saddlebrown")
    for (x = [-755, 755])
        for (y = [-755, 755])
            translate([x, y, 300]) cube([post_w, post_w, post_l], center=true);
}

module lower_panel(open_w) {
    color("gold") {
        translate([0, -22.5, 45]) cube([panel_w, frame_d, frame_w], center=true);
        translate([0, -22.5, 555]) cube([panel_w, frame_d, frame_w], center=true);
        translate([-665, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        translate([665, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        if (open_w > 0) {
            translate([-open_w/2 - 45, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
            translate([open_w/2 + 45, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        }
    }
    color("darkslategray")
    for (sx = [-641.5 : 147 : 710]) {
        if (open_w == 0 || abs(sx) > (open_w/2 + 20))
            translate([sx, 11.5, 300]) cube([comp_w, comp_t, deck_h], center=true);
    }
}

module railing_panel(open_w) {
    color("gold") {
        if (open_w == 0) {
            translate([0, -22.5, 645]) cube([panel_w, frame_d, frame_w], center=true);
            translate([0, -22.5, 1155]) cube([panel_w, frame_d, frame_w], center=true);
            translate([-665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
            translate([665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        } else {
            side_w = (panel_w - open_w) / 2;
            translate([-710 + side_w/2, -22.5, 645]) cube([side_w, frame_d, frame_w], center=true);
            translate([-710 + side_w/2, -22.5, 1155]) cube([side_w, frame_d, frame_w], center=true);
            translate([-665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
            translate([-open_w/2 - 45, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
            translate([710 - side_w/2, -22.5, 645]) cube([side_w, frame_d, frame_w], center=true);
            translate([710 - side_w/2, -22.5, 1155]) cube([side_w, frame_d, frame_w], center=true);
            translate([665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
            translate([open_w/2 + 45, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        }
    }
    color("darkslategray")
    for (bx = [-641.5 : 147 : 710]) {
        if (open_w == 0 || abs(bx) > (open_w/2 + 30))
            translate([bx, 11.5, 900]) cube([comp_w, comp_t, railing_h], center=true);
    }
}

module platform_deck() {
    color("burlywood") {
        for (y = [-665 : 400 : 710])
            translate([0, y, 533]) cube([panel_w, frame_d, frame_w], center=true);
        for (by = [-755 : 95 : 800])
            translate([0, by, 589]) cube([platform_w, slat_w, slat_t], center=true);
    }
}

module accessories() {
    color("cyan")
    translate([800, 0, 600]) rotate([0, slide_ang, 0]) translate([900, 0, -25])
        cube([slide_l, slide_w, 50], center=true);

    color("darkorange")
    translate([0, 800, 600]) rotate([-ramp_ang, 0, 0]) translate([0, ramp_l/2, -25]) {
        translate([-375, 0, 25]) cube([50, ramp_l, 90], center=true);
        translate([375, 0, 25]) cube([50, ramp_l, 90], center=true);
        for (i = [-ramp_l/2 + 100 : 150 : ramp_l/2 - 50])
            translate([0, i, 45]) cube([ramp_w, 90, 20], center=true);
    }

    color("firebrick")
    translate([-800, 0, 600]) rotate([0, -lad_ang, 0]) translate([-lad_l/2, 0, -25]) {
        translate([0, -275, 0]) rotate([0, 90, 0]) cylinder(h=lad_l, r=12, center=true, $fn=20);
        translate([0, 275, 0]) rotate([0, 90, 0]) cylinder(h=lad_l, r=12, center=true, $fn=20);
        for (i = [-lad_l/2 + 150 : 180 : lad_l/2 - 100])
            translate([i, 0, 0]) rotate([90, 0, 0]) cylinder(h=lad_w, r=15, center=true, $fn=20);
    }
}

main_posts();
platform_deck();

translate([0, -755, 0]) lower_panel(600);
translate([0, 755, 0]) rotate([0, 0, 180]) lower_panel(0);
translate([-755, 0, 0]) rotate([0, 0, 90]) lower_panel(0);
translate([755, 0, 0]) rotate([0, 0, -90]) lower_panel(0);

translate([0, -755, 0]) railing_panel(0);
translate([0, 755, 0]) rotate([0, 0, 180]) railing_panel(850);
translate([-755, 0, 0]) rotate([0, 0, 90]) railing_panel(650);
translate([755, 0, 0]) rotate([0, 0, -90]) railing_panel(450);

accessories();
// --- END OF FILE ---

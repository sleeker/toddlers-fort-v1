// ============================================================================
// Archive: Ekodeck Composite Cladding Exploded View (Shared Gemini chat Turn 9)
// Dimensions in millimeters (mm)
// ============================================================================

exp_xy = 500;
exp_z = 250;

post_w = 90;
post_l = 1800;
frame_d = 45;
frame_w = 90;
deck_h = 600;
railing_h = 600;
comp_w = 137;
comp_t = 23;
panel_w = 1420;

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

main_posts();

translate([0, -755 - exp_xy, -exp_z/2]) lower_panel(600);
translate([0, 755 + exp_xy, -exp_z/2]) rotate([0, 0, 180]) lower_panel(0);
translate([-755 - exp_xy, 0, -exp_z/2]) rotate([0, 0, 90]) lower_panel(0);
translate([755 + exp_xy, 0, -exp_z/2]) rotate([0, 0, -90]) lower_panel(0);

translate([0, -755 - exp_xy, exp_z/2]) railing_panel(0);
translate([0, 755 + exp_xy, exp_z/2]) rotate([0, 0, 180]) railing_panel(850);
translate([-755 - exp_xy, 0, exp_z/2]) rotate([0, 0, 90]) railing_panel(650);
translate([755 + exp_xy, 0, exp_z/2]) rotate([0, 0, -90]) railing_panel(450);
// --- END OF FILE ---

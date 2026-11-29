// ============================================================================
// Toddlers Fort V1 — Exploded View (4 Posts & 11 Wood-Slat Panels)
// Dimensions in millimeters (mm)
//
// Adjust exp_xy and exp_z to control explosion offset (0 = assembled).
// Source: Shared Gemini chat Turn 12 (2026-10-15)
// ============================================================================

exp_xy = 500;
exp_z = 250;

post_w = 90;
post_l = 1800;
frame_d = 45;
frame_w = 90;
deck_h = 600;
railing_h = 600;
slat_w = 90;
slat_t = 22;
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
    color("goldenrod")
    for (sx = [-665 : 100 : 710]) {
        if (open_w == 0 || abs(sx) > (open_w/2 + 20))
            translate([sx, 11, 300]) cube([slat_w, slat_t, deck_h], center=true);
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
    color("goldenrod")
    for (bx = [-665 : 100 : 710]) {
        if (open_w == 0 || abs(bx) > (open_w/2 + 20))
            translate([bx, 11, 900]) cube([slat_w, slat_t, railing_h], center=true);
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

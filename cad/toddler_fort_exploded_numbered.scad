// ============================================================================
// Toddlers Fort V1 — Numbered & Color-Coded Exploded View (Panels 1–11)
// Dimensions in millimeters (mm)
//
// Adjust exp_xy and exp_z to control explosion offset (0 = assembled).
// Panel numbers and colors match BOM.md, bom/*.csv, and docs/panel-assembly-and-installation-guide.md.
//
// Source: Shared Gemini chat Turn 15 (2026-10-15)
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

module label_3d(txt, x_pos, z_pos) {
    color("black")
    translate([x_pos, 40, z_pos])
    rotate([90, 0, 180])
    linear_extrude(height=25)
    text(txt, size=130, halign="center", valign="center", font="Liberation Sans:style=Bold");
}

module lower_panel(open_w, col, num_str) {
    color(col) {
        translate([0, -22.5, 45]) cube([panel_w, frame_d, frame_w], center=true);
        translate([0, -22.5, 555]) cube([panel_w, frame_d, frame_w], center=true);
        translate([-665, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        translate([665, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        if (open_w > 0) {
            translate([-open_w/2 - 45, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
            translate([open_w/2 + 45, -22.5, 300]) cube([frame_w, frame_d, deck_h], center=true);
        }
        for (sx = [-665 : 100 : 710]) {
            if (open_w == 0 || abs(sx) > (open_w/2 + 20))
                translate([sx, 11, 300]) cube([slat_w, slat_t, deck_h], center=true);
        }
    }
    label_3d(num_str, (open_w > 0 ? -500 : 0), 300);
}

module railing_full(col, num_str) {
    color(col) {
        translate([0, -22.5, 645]) cube([panel_w, frame_d, frame_w], center=true);
        translate([0, -22.5, 1155]) cube([panel_w, frame_d, frame_w], center=true);
        translate([-665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        translate([665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        for (bx = [-665 : 100 : 710])
            translate([bx, 11, 900]) cube([slat_w, slat_t, railing_h], center=true);
    }
    label_3d(num_str, 0, 900);
}

module railing_mini(open_w, side, col, num_str) {
    side_w = (panel_w - open_w) / 2;
    x_center = side * (710 - side_w/2);
    color(col) {
        translate([x_center, -22.5, 645]) cube([side_w, frame_d, frame_w], center=true);
        translate([x_center, -22.5, 1155]) cube([side_w, frame_d, frame_w], center=true);
        translate([side * 665, -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        translate([side * (open_w/2 + 45), -22.5, 900]) cube([frame_w, frame_d, railing_h], center=true);
        for (bx = [-665 : 100 : 710]) {
            if (bx * side > (open_w/2 + 20))
                translate([bx, 11, 900]) cube([slat_w, slat_t, railing_h], center=true);
        }
    }
    label_3d(num_str, x_center, 900);
}

main_posts();

// Lower Panels (1 to 4)
translate([0, -755 - exp_xy, -exp_z/2]) lower_panel(600, "crimson", "1");
translate([0, 755 + exp_xy, -exp_z/2]) rotate([0, 0, 180]) lower_panel(0, "darkorange", "2");
translate([-755 - exp_xy, 0, -exp_z/2]) rotate([0, 0, 90]) lower_panel(0, "gold", "3");
translate([755 + exp_xy, 0, -exp_z/2]) rotate([0, 0, -90]) lower_panel(0, "limegreen", "4");

// Upper Panels (5 to 11)
translate([0, -755 - exp_xy, exp_z/2]) railing_full("dodgerblue", "5");

translate([0, 755 + exp_xy, exp_z/2]) rotate([0, 0, 180]) railing_mini(850, -1, "blueviolet", "6");
translate([0, 755 + exp_xy, exp_z/2]) rotate([0, 0, 180]) railing_mini(850, 1, "deeppink", "7");

translate([-755 - exp_xy, 0, exp_z/2]) rotate([0, 0, 90]) railing_mini(650, -1, "darkturquoise", "8");
translate([-755 - exp_xy, 0, exp_z/2]) rotate([0, 0, 90]) railing_mini(650, 1, "coral", "9");

translate([755 + exp_xy, 0, exp_z/2]) rotate([0, 0, -90]) railing_mini(450, -1, "yellowgreen", "10");
translate([755 + exp_xy, 0, exp_z/2]) rotate([0, 0, -90]) railing_mini(450, 1, "orchid", "11");
// --- END OF FILE ---

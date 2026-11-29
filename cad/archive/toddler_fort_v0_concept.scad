// ============================================================================
// Archive: Initial Solid-Block Prototype (Shared Gemini chat Turn 1)
// Dimensions in millimeters (mm)
// ============================================================================

platform_w = 1600;
platform_h = 600;
wall_thickness = 90;

slide_l_actual = 1800;
slide_h = 600;
slide_w = 400;
slide_angle = asin(slide_h / slide_l_actual);
slide_base = sqrt(pow(slide_l_actual, 2) - pow(slide_h, 2));

ramp_w = 800;
ramp_base = 1000;
ramp_h = platform_h;
ramp_angle = atan(ramp_h / ramp_base);
ramp_l = sqrt(pow(ramp_base, 2) + pow(ramp_h, 2));

ladder_w = 600;
ladder_base = 500;
ladder_h = platform_h;
ladder_angle = atan(ladder_h / ladder_base);
ladder_l = sqrt(pow(ladder_base, 2) + pow(ladder_h, 2));

module central_platform() {
    color("gold") {
        difference() {
            translate([0, 0, platform_h/2])
                cube([platform_w, platform_w, platform_h], center=true);
            translate([0, 0, (platform_h - wall_thickness)/2 - 1])
                cube([platform_w - wall_thickness*2, platform_w - wall_thickness*2, platform_h - wall_thickness + 2], center=true);
            translate([0, -platform_w/2, platform_h/2 - wall_thickness])
                cube([600, wall_thickness*3, platform_h], center=true);
        }
        for (x = [-1, 1]) {
            for (y = [-1, 1]) {
                translate([x * (platform_w/2 - wall_thickness/2), y * (platform_w/2 - wall_thickness/2), platform_h/2 + 250/2])
                    cube([wall_thickness, wall_thickness, platform_h + 250], center=true);
            }
        }
        translate([0, 0, platform_h - wall_thickness/2])
            cube([platform_w, platform_w, wall_thickness], center=true);
    }
}

module slide() {
    color("cyan") {
        translate([platform_w/2, 0, platform_h])
        rotate([0, slide_angle, 0])
        translate([slide_l_actual/2, 0, -25])
            cube([slide_l_actual, slide_w, 50], center=true);
    }
}

module slatted_ramp() {
    color("darkorange") {
        translate([0, platform_w/2, platform_h])
        rotate([-ramp_angle, 0, 0])
        translate([0, ramp_l/2, -25]) {
            translate([-ramp_w/2 + 25, 0, 25])
                cube([50, ramp_l, 90], center=true);
            translate([ramp_w/2 - 25, 0, 25])
                cube([50, ramp_l, 90], center=true);
            for (i = [-ramp_l/2 + 100 : 150 : ramp_l/2 - 50]) {
                translate([0, i, 45])
                    cube([ramp_w, 90, 20], center=true);
            }
        }
    }
}

module rope_ladder() {
    color("firebrick") {
        translate([-platform_w/2, 0, platform_h])
        rotate([0, -ladder_angle, 0])
        translate([-ladder_l/2, 0, -25]) {
            translate([0, -ladder_w/2 + 25, 0])
                rotate([0, 90, 0]) cylinder(h=ladder_l, r=12, center=true, $fn=20);
            translate([0, ladder_w/2 - 25, 0])
                rotate([0, 90, 0]) cylinder(h=ladder_l, r=12, center=true, $fn=20);
            for (i = [-ladder_l/2 + 150 : 180 : ladder_l/2 - 100]) {
                translate([i, 0, 0])
                    rotate([90, 0, 0]) cylinder(h=ladder_w, r=15, center=true, $fn=20);
            }
        }
    }
}

central_platform();
slide();
slatted_ramp();
rope_ladder();

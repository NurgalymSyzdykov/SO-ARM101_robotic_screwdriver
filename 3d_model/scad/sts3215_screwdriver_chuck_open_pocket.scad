// Copyright 2026 Nurgalym Syzdykov
// SPDX-License-Identifier: Apache-2.0
// Screwdriver chuck for the Feetech STS3215 disc horn (SO-ARM101 gripper servo).
//
// STS3215 horn, measured on a real horn (Dec 2026):
//   disc diameter 20 mm, 4 threaded M3 THROUGH holes on a 14.0 mm bolt circle,
//   disc 2.1 mm thick, centre screw head 6.85 mm wide, sticks up ~2.0 mm.
//   The flange is 19.4 mm so it clears the wall around the horn on the SO-101 gripper.
//
// Hardware:
//   4 x M3x10 screws (8.2 mm flange + 1.8 mm into the 2.1 mm horn). Not longer:
//     the horn holes go through, and a longer screw would rub on the servo case.
//     The M3x6 screws that come with the servo are too short for this part.
//   2 x neodymium magnets 6 mm x 2 mm, pushed in from the bottom AFTER printing and
//     fixed with a little epoxy (no print pause needed)
//   bits with a 4 mm hex shank (precision screwdriver bits, e.g. Torx T8)
//
// Design notes:
//   - flange 19.4 mm with M3 holes on a 14 mm circle to match the horn
//   - recess in the bottom for the horn's centre screw head, which is 6.85 mm wide
//     and sticks up about 2.0 mm above the horn
//   - flange is 8.2 mm thick and the magnet pocket sits inside it, below the M3 head
//     channels, so the channels never cut into the magnet pocket
//   - magnet pocket open from below: magnets are added after printing, no pause
//   - 2 stacked magnets hold the bit
//   - hex turned 15 deg, so the thinnest wall between the bit and the screw
//     channels is 1.8 mm

$fn = 96;

// ---- Horn interface ----
plate_radius      = 9.7;   // flange 19.4 mm, ~1 mm clearance to the gripper wall
flange_thickness  = 8.2;   // solid part under the screw heads
centre_recess_r   = 4.3;   // clears the 6.85 mm centre screw head
centre_recess_h   = 2.6;   // head sticks up ~2.0 mm
bolt_circle_r     = 7.0;   // 14 mm bolt circle
screw_hole_r      = 1.7;   // M3 clearance (3.4 mm)
screw_head_r      = 2.9;   // channel for the 5.15 mm M3 head and a precision driver (5.8 mm)

// ---- Bit and magnets ----
hex_flats         = 4.2;   // hex hole across flats; measured bit 3.93 mm
hex_circum_r      = hex_flats / sqrt(3);
hex_rotation      = 15;    // keeps hex corners away from the screw channels (thinnest wall 1.8 mm)
magnet_r          = 3.4;   // pocket for 6 mm magnets (6.8 mm)
magnet_top        = 7.8;   // magnets are pushed up against the ring at this height
// The magnet pocket is open to the bottom recess: magnets go in from below,
// stack ~4.0 mm (2 x 2 mm) -> stack bottom at ~3.8 mm, ~1.2 mm above the recess roof (2.6 mm)
// for epoxy, and ~1.8 mm above the horn centre screw head.

// ---- Cone ----
cone_height       = 22;
cone_base_r       = 9.0;
cone_top_r        = 4.4;

total_height = flange_thickness + cone_height;

module body() {
    cylinder(h = flange_thickness, r = plate_radius);
    translate([0, 0, flange_thickness])
        cylinder(h = cone_height, r1 = cone_base_r, r2 = cone_top_r);
}

difference() {
    body();

    // recess for the horn centre screw head
    translate([0, 0, -1])
        cylinder(h = centre_recess_h + 1, r = centre_recess_r);

    // magnet pocket, open to the bottom recess (insert magnets from below after printing)
    translate([0, 0, centre_recess_h - 0.01])
        cylinder(h = magnet_top - centre_recess_h + 0.01, r = magnet_r);

    // hex hole for the bit, from the top of the magnet pocket to the tip
    translate([0, 0, magnet_top - 0.01])
        rotate([0, 0, hex_rotation])
            cylinder(h = total_height, r = hex_circum_r, $fn = 6);

    // 4 x M3 through holes + open channels for screw heads and the driver
    for (a = [0, 90, 180, 270]) rotate([0, 0, a]) {
        translate([bolt_circle_r, 0, -1])
            cylinder(h = flange_thickness + 2, r = screw_hole_r, $fn = 32);
        translate([bolt_circle_r, 0, flange_thickness])
            cylinder(h = total_height, r = screw_head_r, $fn = 48);
    }
}

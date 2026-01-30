// Simple Raspberry Pi 4 Case
// Two-part design: base and lid

// Raspberry Pi 4 Model B dimensions
pi_width = 85;
pi_length = 56;
pi_thickness = 1.6;
pi_height = 17;  // Total height with tallest component

// Mounting holes (M2.5)
hole_positions = [
    [3.5, 3.5],
    [3.5 + 58, 3.5],
    [3.5, 3.5 + 49],
    [3.5 + 58, 3.5 + 49]
];

// Case parameters
wall_thickness = 2;
base_thickness = 2;
clearance = 1;  // Space around Pi
internal_height = pi_height + 2;  // Extra clearance above components

// Standoff parameters
standoff_height = 3;
standoff_diameter = 6;
screw_hole_diameter = 2.7;  // M2.5 with tolerance

// Port cutouts
usb_c_width = 9;
usb_c_height = 3.5;
hdmi_width = 15;
hdmi_height = 6.5;
usb_a_width = 14;
usb_a_height = 16;
ethernet_width = 16;
ethernet_height = 14;
gpio_width = 51;
gpio_height = 5;
gpio_length = 5;  // Depth of cutout

// Calculated dimensions
case_width = pi_width + (clearance * 2) + (wall_thickness * 2);
case_length = pi_length + (clearance * 2) + (wall_thickness * 2);
case_height = base_thickness + standoff_height + internal_height;

// Which part to render (set via command line or here)
part = "base";  // Options: "base", "lid", "both"

module mounting_standoff() {
    difference() {
        cylinder(h=standoff_height, d=standoff_diameter, $fn=32);
        translate([0, 0, -0.5])
            cylinder(h=standoff_height + 1, d=screw_hole_diameter, $fn=16);
    }
}

module pi_case_base() {
    difference() {
        // Outer shell
        cube([case_width, case_length, case_height]);

        // Inner cavity
        translate([wall_thickness, wall_thickness, base_thickness])
            cube([
                pi_width + (clearance * 2),
                pi_length + (clearance * 2),
                case_height
            ]);

        // USB-C power (positioned on short edge)
        translate([
            wall_thickness + clearance + 7.7,
            -1,
            base_thickness + standoff_height + 2
        ])
            cube([usb_c_width, wall_thickness + 2, usb_c_height]);

        // HDMI ports (2x mini HDMI)
        for (i = [0:1]) {
            translate([
                wall_thickness + clearance + 25 + (i * 13.5),
                -1,
                base_thickness + standoff_height + 2
            ])
                cube([hdmi_width, wall_thickness + 2, hdmi_height]);
        }

        // Audio jack
        translate([
            wall_thickness + clearance + 53,
            -1,
            base_thickness + standoff_height + 4
        ])
            cube([7, wall_thickness + 2, 6]);

        // USB 2.0 ports (opposite side)
        for (i = [0:1]) {
            translate([
                wall_thickness + clearance + 9 + (i * 18),
                case_length - wall_thickness - 1,
                base_thickness + standoff_height
            ])
                cube([usb_a_width, wall_thickness + 2, usb_a_height]);
        }

        // USB 3.0 ports
        for (i = [0:1]) {
            translate([
                wall_thickness + clearance + 47 + (i * 18),
                case_length - wall_thickness - 1,
                base_thickness + standoff_height
            ])
                cube([usb_a_width, wall_thickness + 2, usb_a_height]);
        }

        // Ethernet port
        translate([
            case_width - wall_thickness - 1,
            wall_thickness + clearance + 10.25,
            base_thickness + standoff_height + 2
        ])
            cube([wall_thickness + 2, ethernet_width, ethernet_height]);

        // GPIO header access
        translate([
            wall_thickness + clearance + 1,
            wall_thickness + clearance + 3.5,
            case_height - gpio_height
        ])
            cube([gpio_width, gpio_length, gpio_height + 1]);

        // SD card slot
        translate([
            -1,
            wall_thickness + clearance + 20,
            base_thickness + standoff_height - 1
        ])
            cube([wall_thickness + 2, 17, 3]);

        // Ventilation holes in base
        for (x = [15:10:case_width-15]) {
            for (y = [15:10:case_length-15]) {
                translate([x, y, -1])
                    cylinder(h=base_thickness + 2, d=3, $fn=16);
            }
        }
    }

    // Add standoffs
    for (pos = hole_positions) {
        translate([
            wall_thickness + clearance + pos[0],
            wall_thickness + clearance + pos[1],
            base_thickness
        ])
            mounting_standoff();
    }
}

module pi_case_lid() {
    lid_height = 8;

    difference() {
        union() {
            // Top plate
            cube([case_width, case_length, base_thickness]);

            // Lip that fits inside case
            translate([wall_thickness, wall_thickness, base_thickness])
                difference() {
                    cube([
                        pi_width + (clearance * 2),
                        pi_length + (clearance * 2),
                        lid_height
                    ]);

                    translate([wall_thickness/2, wall_thickness/2, -1])
                        cube([
                            pi_width + clearance * 2 - wall_thickness,
                            pi_length + clearance * 2 - wall_thickness,
                            lid_height + 2
                        ]);
                }
        }

        // Ventilation holes
        for (x = [15:10:case_width-15]) {
            for (y = [15:10:case_length-15]) {
                translate([x, y, -1])
                    cylinder(h=base_thickness + 2, d=3, $fn=16);
            }
        }

        // Text label (optional)
        translate([case_width/2, case_length/2, base_thickness - 0.5])
            linear_extrude(height=1)
                text("Pi 4", size=8, halign="center", valign="center");
    }
}

// Render selected part
if (part == "base") {
    pi_case_base();
} else if (part == "lid") {
    pi_case_lid();
} else if (part == "both") {
    pi_case_base();
    translate([0, case_length + 10, 0])
        pi_case_lid();
}

// Print instructions
echo("=== Raspberry Pi 4 Case ===");
echo(str("Part: ", part));
echo(str("Dimensions: ", case_width, "mm x ", case_length, "mm x ", case_height, "mm"));
echo("Print settings:");
echo("  - Layer height: 0.2mm");
echo("  - Infill: 20%");
echo("  - Supports: Not needed");
echo("  - Print both parts separately");
echo("==========================");

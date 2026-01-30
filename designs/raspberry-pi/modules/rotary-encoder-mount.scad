// Rotary Encoder Mount for Raspberry Pi
// Compatible with KY-040 and similar rotary encoders
// Designed for mounting on Raspberry Pi GPIO header area

// Parameters - adjust these for your needs
encoder_width = 19;          // Width of encoder PCB
encoder_depth = 26;          // Depth of encoder PCB
encoder_pcb_thickness = 1.6; // PCB thickness
shaft_diameter = 6.2;        // Encoder shaft diameter (D-shaft, 6mm nominal)
shaft_height = 15;           // Height of shaft above PCB

mounting_hole_spacing = 15;  // Distance between mounting holes on encoder
mounting_hole_diameter = 2.2; // Mounting hole size (for M2 screws)

base_thickness = 3;          // Thickness of mounting base
wall_thickness = 2;          // Thickness of walls
clearance = 0.5;             // Clearance around encoder

pi_mounting = true;          // Add mounting holes for Pi GPIO header
pi_gpio_spacing = 2.54;      // GPIO pin spacing (standard 0.1")

// Calculated values
total_width = encoder_width + (wall_thickness * 2) + (clearance * 2);
total_depth = encoder_depth + (wall_thickness * 2) + (clearance * 2);
total_height = base_thickness + encoder_pcb_thickness + 5;

// Main assembly
module rotary_encoder_mount() {
    difference() {
        // Main body
        union() {
            // Base plate
            cube([total_width, total_depth, base_thickness]);

            // Side walls
            translate([0, 0, base_thickness])
                difference() {
                    cube([total_width, total_depth, total_height - base_thickness]);
                    translate([wall_thickness, wall_thickness, -1])
                        cube([
                            encoder_width + clearance*2,
                            encoder_depth + clearance*2,
                            total_height
                        ]);
                }
        }

        // Shaft hole
        translate([total_width/2, total_depth/2, -1])
            cylinder(h=base_thickness + 2, d=shaft_diameter + 0.5, $fn=32);

        // Mounting holes for encoder screws
        translate([
            total_width/2 - mounting_hole_spacing/2,
            total_depth/2,
            -1
        ])
            cylinder(h=base_thickness + 2, d=mounting_hole_diameter, $fn=16);

        translate([
            total_width/2 + mounting_hole_spacing/2,
            total_depth/2,
            -1
        ])
            cylinder(h=base_thickness + 2, d=mounting_hole_diameter, $fn=16);

        // Pi mounting holes (if enabled)
        if (pi_mounting) {
            // Holes for securing to Pi GPIO area
            // Positioned at corners of base
            mounting_margin = 4;

            translate([mounting_margin, mounting_margin, -1])
                cylinder(h=base_thickness + 2, d=2.7, $fn=16);

            translate([total_width - mounting_margin, mounting_margin, -1])
                cylinder(h=base_thickness + 2, d=2.7, $fn=16);

            translate([mounting_margin, total_depth - mounting_margin, -1])
                cylinder(h=base_thickness + 2, d=2.7, $fn=16);

            translate([total_width - mounting_margin, total_depth - mounting_margin, -1])
                cylinder(h=base_thickness + 2, d=2.7, $fn=16);
        }
    }
}

// Render the mount
rotary_encoder_mount();

// Print instructions
echo("=== Rotary Encoder Mount ===");
echo(str("Dimensions: ", total_width, "mm x ", total_depth, "mm x ", total_height, "mm"));
echo("Print settings:");
echo("  - Layer height: 0.2mm");
echo("  - Infill: 20%");
echo("  - No supports needed");
echo("  - Material: PLA or PETG");
echo("=========================");

// OpenSCAD Tutorial 01: Basics
// Learn the fundamentals by uncommenting sections one at a time

// ========================================
// LESSON 1: Basic Shapes (Primitives)
// ========================================

// Uncomment ONE section at a time to see how it works
// Use F5 to preview (fast) or F6 to render (slower, accurate)

// 1. Simple cube
//cube([20, 10, 5]);

// 2. Centered cube (centered at origin)
//cube([20, 10, 5], center=true);

// 3. Cylinder (h=height, r=radius)
//cylinder(h=20, r=5);

// 4. Cylinder with diameter instead of radius
//cylinder(h=20, d=10);

// 5. Sphere
//sphere(r=10);

// 6. Higher resolution sphere ($fn = fragments/smoothness)
//sphere(r=10, $fn=50);   // Try changing $fn to see difference


// ========================================
// LESSON 2: Transformations
// ========================================

// 7. Moving objects with translate([x, y, z])
//translate([15, 0, 0])
//    cube([10, 10, 10]);

// 8. Rotating objects (angles in degrees)
//rotate([0, 0, 45])
//    cube([20, 10, 5]);

// 9. Combining translate and rotate
//translate([0, 0, 10])
//    rotate([0, 0, 45])
//        cube([20, 10, 5]);


// ========================================
// LESSON 3: Boolean Operations
// ========================================

// 10. Union - combine shapes (this is default behavior)
//union() {
//    cube([20, 20, 10]);
//    translate([10, 10, 10])
//        sphere(r=8, $fn=32);
//}

// 11. Difference - subtract shapes (make holes!)
//difference() {
//    cube([20, 20, 10]);           // Base shape
//    translate([10, 10, -1])       // Shape to subtract
//        cylinder(h=12, r=3, $fn=32);
//}

// 12. Multiple subtractions
//difference() {
//    cube([30, 30, 5]);
//
//    // First hole
//    translate([7, 7, -1])
//        cylinder(h=7, d=4, $fn=32);
//
//    // Second hole
//    translate([23, 7, -1])
//        cylinder(h=7, d=4, $fn=32);
//
//    // Third hole
//    translate([7, 23, -1])
//        cylinder(h=7, d=4, $fn=32);
//
//    // Fourth hole
//    translate([23, 23, -1])
//        cylinder(h=7, d=4, $fn=32);
//}

// 13. Intersection - only keep overlapping parts
//intersection() {
//    cube([20, 20, 20]);
//    sphere(r=12, $fn=64);
//}


// ========================================
// LESSON 4: Variables and Parameters
// ========================================

// 14. Using variables
//box_width = 25;
//box_depth = 15;
//box_height = 8;
//hole_diameter = 5;
//
//difference() {
//    cube([box_width, box_depth, box_height]);
//    translate([box_width/2, box_depth/2, -1])
//        cylinder(h=box_height+2, d=hole_diameter, $fn=32);
//}


// ========================================
// LESSON 5: Modules (Reusable Components)
// ========================================

// 15. Define and use a module
//module mounting_hole(diameter=3) {
//    cylinder(h=20, d=diameter, center=true, $fn=32);
//}
//
//// Use the module
//difference() {
//    cube([40, 30, 5]);
//
//    translate([7, 7, 0])
//        mounting_hole(diameter=4);
//
//    translate([33, 7, 0])
//        mounting_hole(diameter=4);
//
//    translate([7, 23, 0])
//        mounting_hole(diameter=4);
//
//    translate([33, 23, 0])
//        mounting_hole(diameter=4);
//}


// ========================================
// LESSON 6: Loops (Automate Repetition)
// ========================================

// 16. For loop to create multiple objects
//for (i = [0:4]) {
//    translate([i*12, 0, 0])
//        cube([10, 10, 5]);
//}

// 17. Nested loops for a grid
//for (x = [0:3]) {
//    for (y = [0:3]) {
//        translate([x*12, y*12, 0])
//            cylinder(h=5, d=8, $fn=32);
//    }
//}

// 18. Loop with array of positions
//positions = [
//    [5, 5],
//    [35, 5],
//    [5, 25],
//    [35, 25]
//];
//
//difference() {
//    cube([40, 30, 5]);
//
//    for (pos = positions) {
//        translate([pos[0], pos[1], -1])
//            cylinder(h=7, d=3, $fn=16);
//    }
//}


// ========================================
// YOUR FIRST PROJECT: Simple Mounting Plate
// ========================================

// 19. Complete example - uncomment to see it all together
plate_width = 50;
plate_length = 40;
plate_thickness = 3;
corner_margin = 5;
hole_diameter = 2.7;  // M2.5 screw

difference() {
    // Main plate with rounded corners
    hull() {
        translate([corner_margin/2, corner_margin/2, 0])
            cylinder(h=plate_thickness, d=corner_margin, $fn=32);

        translate([plate_width-corner_margin/2, corner_margin/2, 0])
            cylinder(h=plate_thickness, d=corner_margin, $fn=32);

        translate([corner_margin/2, plate_length-corner_margin/2, 0])
            cylinder(h=plate_thickness, d=corner_margin, $fn=32);

        translate([plate_width-corner_margin/2, plate_length-corner_margin/2, 0])
            cylinder(h=plate_thickness, d=corner_margin, $fn=32);
    }

    // Corner mounting holes
    corner_positions = [
        [corner_margin, corner_margin],
        [plate_width-corner_margin, corner_margin],
        [corner_margin, plate_length-corner_margin],
        [plate_width-corner_margin, plate_length-corner_margin]
    ];

    for (pos = corner_positions) {
        translate([pos[0], pos[1], -1])
            cylinder(h=plate_thickness+2, d=hole_diameter, $fn=16);
    }

    // Center hole for cable routing
    translate([plate_width/2, plate_length/2, -1])
        cylinder(h=plate_thickness+2, d=8, $fn=32);
}

// Add text label
translate([plate_width/2, plate_length/2, plate_thickness-0.5])
    linear_extrude(height=0.6)
        text("CAD", size=6, halign="center", valign="center", font="Liberation Sans:style=Bold");


// ========================================
// TIPS:
// ========================================
// - F5: Quick preview (use while designing)
// - F6: Full render (use before exporting)
// - F7: Show edges
// - Mouse: Left=rotate, Right=pan, Scroll=zoom
// - Change $fn (fragments) for smoothness vs speed
// - Always extend subtractions by 1mm beyond the object (avoid z-fighting)

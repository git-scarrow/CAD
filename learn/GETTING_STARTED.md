# Getting Started with CAD for 3D Printing

This guide will help you learn CAD software from scratch, focusing on creating designs for Raspberry Pi projects and 3D printing.

## Learning Paths

### Path 1: OpenSCAD (Recommended for Programmers)

**Best for**: Those comfortable with coding, want version-controllable designs

**Learning curve**: Medium (if you know programming)

#### Week 1: Basics
1. Install OpenSCAD (see [../GENTOO_SETUP.md](../GENTOO_SETUP.md))
2. Learn basic primitives: `cube()`, `cylinder()`, `sphere()`
3. Understand transformations: `translate()`, `rotate()`, `scale()`
4. Practice boolean operations: `union()`, `difference()`, `intersection()`

#### Week 2: Parametric Design
1. Variables and parameters
2. Modules (functions)
3. Loops and conditionals
4. Creating reusable components

#### Week 3: Real Projects
1. Simple Raspberry Pi case
2. Rotary encoder mount
3. Custom enclosures

### Path 2: FreeCAD (Traditional CAD Approach)

**Best for**: Those familiar with CAD software, prefer GUI interaction

**Learning curve**: Medium-High

#### Week 1: Interface & Sketching
1. Understand workbenches (Part Design, Sketcher, etc.)
2. Create 2D sketches
3. Apply constraints
4. Basic extrusion

#### Week 2: 3D Modeling
1. Pads and pockets
2. Holes and patterns
3. Fillets and chamfers
4. Boolean operations

#### Week 3: Assembly & Export
1. Create multi-part assemblies
2. Export to STL
3. Design for 3D printing

### Path 3: build123d (Python CAD)

**Best for**: Python developers, automation enthusiasts

**Learning curve**: Medium (requires Python knowledge)

#### Week 1: Python CAD Basics
1. Understand builder contexts
2. Create basic shapes
3. Boolean operations
4. Extrusion and lofting

#### Week 2: Parametric Python Models
1. Functions for reusable designs
2. Classes for complex objects
3. Scripting batch operations

## OpenSCAD Quick Reference

### Basic Shapes

```openscad
// Cube (box)
cube([10, 20, 30]);           // width, depth, height
cube([10, 10, 10], center=true);  // centered at origin

// Cylinder
cylinder(h=20, r=5);          // height and radius
cylinder(h=20, d=10);         // height and diameter
cylinder(h=20, r1=5, r2=2);   // cone (different radii)

// Sphere
sphere(r=10);                 // radius
sphere(d=20);                 // diameter

// Set resolution (higher = smoother)
sphere(r=10, $fn=100);        // 100 fragments
```

### Transformations

```openscad
// Move objects
translate([x, y, z])
    cube([10, 10, 10]);

// Rotate (angles in degrees)
rotate([0, 0, 45])            // rotate around Z axis
    cube([10, 10, 10]);

// Scale
scale([2, 1, 1])              // stretch in X direction
    cube([10, 10, 10]);

// Mirror
mirror([1, 0, 0])             // mirror across YZ plane
    cylinder(h=10, r=5);
```

### Boolean Operations

```openscad
// Union (combine)
union() {
    cube([20, 20, 10]);
    translate([10, 10, 10])
        sphere(r=8);
}

// Difference (subtract)
difference() {
    cube([20, 20, 10]);       // base object
    translate([10, 10, -1])
        cylinder(h=12, r=3);  // hole
}

// Intersection
intersection() {
    cube([20, 20, 10]);
    sphere(r=12);
}
```

### Parametric Design

```openscad
// Variables
width = 20;
depth = 30;
height = 10;
hole_diameter = 5;

// Module (reusable component)
module mounting_hole(diameter=3, height=10) {
    cylinder(h=height, d=diameter, $fn=32);
}

// Use module
difference() {
    cube([width, depth, height]);

    // Create mounting holes
    translate([5, 5, -1])
        mounting_hole(diameter=hole_diameter, height=height+2);

    translate([width-5, depth-5, -1])
        mounting_hole(diameter=hole_diameter, height=height+2);
}
```

## FreeCAD Quick Reference

### Python Console Examples

```python
import FreeCAD as App
import Part

# Create new document
doc = App.newDocument()

# Create a box
box = doc.addObject("Part::Box", "MyBox")
box.Length = 20
box.Width = 20
box.Height = 10

# Create a cylinder
cylinder = doc.addObject("Part::Cylinder", "MyCylinder")
cylinder.Radius = 3
cylinder.Height = 12
cylinder.Placement = App.Placement(App.Vector(10, 10, -1), App.Rotation())

# Boolean operation (cut)
cut = doc.addObject("Part::Cut", "Cut")
cut.Base = box
cut.Tool = cylinder

# Recompute
doc.recompute()

# Export to STL
import Mesh
Mesh.export([cut], "/path/to/output.stl")
```

### Key Workbenches

- **Part Design**: Parametric solid modeling
- **Sketcher**: 2D constraint-based drawing
- **Part**: Basic geometric operations
- **Mesh Design**: Working with STL meshes

## build123d Quick Reference

### Basic Example

```python
from build123d import *

# Simple box with holes
with BuildPart() as my_part:
    Box(20, 20, 10)

    # Create mounting holes
    with Locations((5, 5), (15, 15)):
        Cylinder(radius=1.5, height=10, mode=Mode.SUBTRACT)

# Export
my_part.part.export_stl("output.stl")
```

### Parametric Design

```python
from build123d import *

def create_mounting_plate(width=30, length=40, thickness=3, hole_dia=3):
    """Create a mounting plate with corner holes"""

    with BuildPart() as plate:
        Box(width, length, thickness)

        # Corner holes
        margin = 5
        with Locations(
            (margin-width/2, margin-length/2),
            (width/2-margin, margin-length/2),
            (margin-width/2, length/2-margin),
            (width/2-margin, length/2-margin)
        ):
            Cylinder(
                radius=hole_dia/2,
                height=thickness,
                mode=Mode.SUBTRACT
            )

    return plate.part

# Create and export
plate = create_mounting_plate(width=85, length=56, thickness=3)
plate.export_stl("pi_mounting_plate.stl")
```

## Raspberry Pi Specific Tips

### Design Considerations

1. **Mounting Holes**: M2.5 screws, 58mm × 49mm spacing
2. **Clearance**: Leave 2-3mm around components
3. **Port Access**: GPIO, HDMI, USB-C, Ethernet
4. **Cooling**: Ventilation holes or fan mounts
5. **Assembly**: Design for easy access to SD card

### Common Dimensions

```openscad
// Raspberry Pi 4/5 constants
pi_width = 85;
pi_length = 56;
pi_board_thickness = 1.6;
pi_total_height = 17;  // with components

// Mounting holes (from corner)
hole1_x = 3.5;
hole1_y = 3.5;
hole2_x = 3.5 + 58;
hole2_y = 3.5 + 49;

// M2.5 screw
screw_diameter = 2.7;  // slightly larger for tolerance
screw_head_diameter = 5;
```

## 3D Printing Tips

### Design for Printability

1. **Overhangs**: Avoid angles >45° without support
2. **Bridging**: Keep bridges under 10mm
3. **Wall Thickness**: Minimum 1-2mm (2+ walls)
4. **Tolerances**: Add 0.2-0.4mm for sliding fits
5. **Layer Lines**: Orient critical dimensions perpendicular to layers

### Test Pieces

Before printing full designs:
- Print tolerance test (holes and pegs)
- Test snap fits
- Verify screw hole sizes

## Next Steps

1. **Start with a tutorial**: Choose one from the paths above
2. **Create a simple project**: Begin with [../designs/raspberry-pi/modules/rotary-encoder-mount.scad](../designs/raspberry-pi/modules/rotary-encoder-mount.scad)
3. **Iterate**: Design, print, measure, improve
4. **Join communities**:
   - r/OpenSCAD
   - FreeCAD Forums
   - 3D Printing subreddits

## Resources

### Documentation
- [OpenSCAD Cheat Sheet](https://openscad.org/cheatsheet/)
- [FreeCAD Wiki](https://wiki.freecad.org/)
- [build123d Docs](https://build123d.readthedocs.io/)

### Raspberry Pi
- [Official Mechanical Drawings](https://www.raspberrypi.com/documentation/computers/raspberry-pi.html)
- [GPIO Pinout](https://pinout.xyz/)

### 3D Printing
- [3D Printing Guidelines](https://www.simplify3d.com/resources/print-quality-troubleshooting/)

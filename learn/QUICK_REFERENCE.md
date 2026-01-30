# CAD Quick Reference Card

## Common Commands

### OpenSCAD (Command Line)

```bash
# Open GUI
openscad

# Render to STL
openscad -o output.stl input.scad

# Set resolution ($fn parameter)
openscad -o output.stl -D '$fn=100' input.scad

# Preview (faster, lower quality)
openscad -o output.stl --preview input.scad

# Export to different formats
openscad -o output.dxf input.scad  # 2D DXF
openscad -o output.svg input.scad  # 2D SVG
```

### FreeCAD (Command Line)

```bash
# Open GUI
freecad

# Open specific file
freecad mydesign.FCStd

# Run Python script
freecad -c script.py

# Console mode
freecad --console
```

### build123d (Python)

```bash
# Run Python CAD script
python3 mydesign.py

# With OCP viewer (if installed)
python3 -m ocp_vscode mydesign.py
```

## OpenSCAD Cheat Sheet

### Primitives

```openscad
cube([x, y, z]);
sphere(r=radius);
cylinder(h=height, r=radius);
cylinder(h=height, r1=bottom_r, r2=top_r);  // Cone
```

### Transformations

```openscad
translate([x, y, z]) { ... }
rotate([x, y, z]) { ... }      // Angles in degrees
scale([x, y, z]) { ... }
mirror([x, y, z]) { ... }
```

### Boolean Operations

```openscad
union() { obj1; obj2; }
difference() { base; subtract1; subtract2; }
intersection() { obj1; obj2; }
```

### Control Flow

```openscad
// For loop
for (i = [0:10]) { ... }
for (i = [0:2:10]) { ... }  // Step by 2

// If statement
if (condition) { ... } else { ... }

// Conditional operator
value = condition ? true_value : false_value;
```

### Modules (Functions)

```openscad
module my_part(width=10, height=5) {
    cube([width, width, height]);
}

// Use
my_part(width=20, height=10);
```

## FreeCAD Python API

### Document Operations

```python
import FreeCAD as App

# New document
doc = App.newDocument("MyDoc")

# Save
doc.save("/path/to/file.FCStd")

# Recompute
doc.recompute()
```

### Basic Shapes

```python
import Part

# Box
box = doc.addObject("Part::Box", "MyBox")
box.Length = 10
box.Width = 20
box.Height = 5

# Cylinder
cyl = doc.addObject("Part::Cylinder", "MyCyl")
cyl.Radius = 5
cyl.Height = 10

# Sphere
sphere = doc.addObject("Part::Sphere", "MySphere")
sphere.Radius = 8
```

### Boolean Operations

```python
# Union
union = doc.addObject("Part::Fuse", "Union")
union.Base = obj1
union.Tool = obj2

# Difference
diff = doc.addObject("Part::Cut", "Diff")
diff.Base = obj1
diff.Tool = obj2

# Intersection
inter = doc.addObject("Part::Common", "Inter")
inter.Base = obj1
inter.Tool = obj2
```

### Export

```python
import Mesh

# Export to STL
Mesh.export([obj], "/path/to/output.stl")

# Export to STEP
Part.export([obj], "/path/to/output.step")
```

## build123d Quick Reference

### Basic Part

```python
from build123d import *

with BuildPart() as my_part:
    Box(10, 20, 5)
```

### Common Operations

```python
# Create shapes
Box(width, depth, height)
Cylinder(radius, height)
Sphere(radius)

# Boolean operations (use mode parameter)
Box(10, 10, 10)
Cylinder(3, 10, mode=Mode.SUBTRACT)  # Subtract
Cylinder(3, 10, mode=Mode.INTERSECT)  # Intersect

# Positioning
with Locations((x, y, z)):
    Cylinder(5, 10)
```

### Export

```python
my_part.part.export_stl("output.stl")
my_part.part.export_step("output.step")
```

## Raspberry Pi Constants

```openscad
// Board dimensions
pi_width = 85;
pi_length = 56;
pi_thickness = 1.6;

// Mounting holes (M2.5)
// From corner: 3.5mm x 3.5mm
// Spacing: 58mm x 49mm
hole_positions = [
    [3.5, 3.5],
    [61.5, 3.5],
    [3.5, 52.5],
    [61.5, 52.5]
];

// Total height with components
pi_height = 17;

// GPIO header
gpio_width = 51;
gpio_length = 5;
gpio_height = 8.5;
```

## 3D Printing Guidelines

### Tolerances

- Press fit: -0.1mm to -0.2mm
- Sliding fit: +0.2mm to +0.3mm
- Loose fit: +0.4mm to +0.5mm
- Threaded holes: M3 = 3.2mm, M2.5 = 2.7mm

### Design Rules

- Minimum wall thickness: 1-2mm
- Maximum overhang without support: 45°
- Maximum bridge length: 5-10mm
- Minimum feature size: 0.4mm (1 nozzle width)

### Common Print Settings

- Layer height: 0.1-0.3mm
- Infill: 10-20% (structural: 50%+)
- Wall count: 2-3
- Top/bottom layers: 3-5

## Useful Measurement Tools

```bash
# Measure STL file
admesh model.stl

# Show dimensions
admesh --exact model.stl

# Repair STL
admesh --write-binary-stl=fixed.stl model.stl
```

## Project Scripts

```bash
# Build all SCAD files
./scripts/build_all.sh

# Individual file
openscad -o output/mypart.stl designs/mypart.scad
```

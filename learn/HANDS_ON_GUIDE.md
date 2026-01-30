# OpenSCAD Hands-On Guide

## Getting Started (Right Now!)

### Step 1: Learn with the Tutorial File

I've opened `tutorial-01-basics.scad` in OpenSCAD for you. Here's what to do:

1. **Look at the OpenSCAD window** - you should see:
   - Left panel: Code editor
   - Right panel: 3D preview
   - Bottom: Console output

2. **Uncomment sections one at a time**:
   - Find `// 1. Simple cube` in the file (around line 10)
   - Remove the `//` from the line `//cube([20, 10, 5]);`
   - Press **F5** to preview

3. **Try different shapes**:
   - Comment out (add `//` back) the cube line
   - Uncomment the cylinder line
   - Press **F5** again

4. **Navigate the 3D view**:
   - **Left mouse button**: Rotate view
   - **Right mouse button**: Pan
   - **Scroll wheel**: Zoom
   - **Mouse wheel click**: Reset view

### Step 2: Keyboard Shortcuts

| Key | Action |
|-----|--------|
| **F5** | Preview (fast, use while designing) |
| **F6** | Render (slower, for final export) |
| **F7** | Show edges/wireframe |
| **Ctrl+R** | Reload and compile |
| **Ctrl+S** | Save file |

### Step 3: Understand the Rotary Encoder Mount

Open the encoder mount to see a real-world example:

```bash
cd /home/sam/projects/CAD/designs/raspberry-pi/modules
openscad rotary-encoder-mount.scad
```

**Key concepts in this file**:

1. **Variables at the top** (lines 6-20):
   ```openscad
   encoder_width = 19;
   base_thickness = 3;
   ```
   These make the design parametric - change one value, everything updates!

2. **Module definition** (line 28):
   ```openscad
   module rotary_encoder_mount() {
   ```
   A reusable function that creates the whole mount

3. **Boolean operations**:
   - `difference()` creates the base with holes cut out
   - `union()` combines the base plate and walls

4. **Smart positioning**:
   - `total_width/2` centers things automatically
   - `-1` on hole depth prevents rendering issues

### Step 4: Modify the Encoder Mount

Try customizing it for your Inland encoder:

1. **Measure your encoder** with calipers or ruler:
   - PCB width and depth
   - Shaft diameter
   - Mounting hole spacing

2. **Edit the parameters** at the top of the file:
   ```openscad
   encoder_width = 20;  // Change to your measurement
   base_thickness = 4;  // Try making it thicker
   ```

3. **Preview changes** with F5

4. **See dimensions** in the console at the bottom

### Step 5: Render Your First STL

Once you're happy with the design:

1. **In OpenSCAD GUI**:
   - Press **F6** to render (wait for it to complete)
   - Click **File → Export → Export as STL**
   - Save to `/home/sam/projects/CAD/output/`

2. **From command line**:
   ```bash
   cd designs/raspberry-pi/modules
   openscad -o encoder-mount.stl rotary-encoder-mount.scad
   ```

## Common Beginner Mistakes

### 1. Forgetting the semicolon
```openscad
// WRONG:
cube([10, 10, 10])

// RIGHT:
cube([10, 10, 10]);
```

### 2. Not extending holes through objects
```openscad
// WRONG (causes rendering artifacts):
difference() {
    cube([10, 10, 10]);
    cylinder(h=10, r=2);  // Exact height
}

// RIGHT:
difference() {
    cube([10, 10, 10]);
    translate([0, 0, -1])
        cylinder(h=12, r=2);  // Extended beyond
}
```

### 3. Using low $fn values
```openscad
// UGLY (low resolution):
cylinder(r=10, h=5, $fn=8);

// NICE (smooth):
cylinder(r=10, h=5, $fn=32);  // Or higher for final render
```

### 4. Not centering when needed
```openscad
// This cube starts at origin [0,0,0]:
cube([10, 10, 10]);

// This cube is centered at origin:
cube([10, 10, 10], center=true);
```

## Quick Exercises

### Exercise 1: Make a Simple Box
Create a box with a lid:
```openscad
// Box base
difference() {
    cube([30, 20, 15]);
    translate([2, 2, 2])
        cube([26, 16, 15]);  // Hollow inside
}
```

### Exercise 2: Add Mounting Holes
Add four corner holes to a plate:
```openscad
difference() {
    cube([40, 30, 3]);

    // Corner holes
    translate([5, 5, -1])
        cylinder(h=5, d=3, $fn=16);

    translate([35, 5, -1])
        cylinder(h=5, d=3, $fn=16);

    translate([5, 25, -1])
        cylinder(h=5, d=3, $fn=16);

    translate([35, 25, -1])
        cylinder(h=5, d=3, $fn=16);
}
```

### Exercise 3: Use a Loop
Improve Exercise 2 with a loop:
```openscad
positions = [[5,5], [35,5], [5,25], [35,25]];

difference() {
    cube([40, 30, 3]);

    for (pos = positions) {
        translate([pos[0], pos[1], -1])
            cylinder(h=5, d=3, $fn=16);
    }
}
```

## Next Steps

1. **Complete the tutorial**: Work through all sections of `tutorial-01-basics.scad`

2. **Customize the encoder mount**: Adjust it for your specific encoder

3. **Try the Pi case**: Open `designs/raspberry-pi/pi4/simple-case.scad`

4. **Design something new**: Start with a simple bracket or mount

5. **Learn advanced features**:
   - `hull()` for rounded edges
   - `linear_extrude()` for 2D to 3D
   - `rotate_extrude()` for rotational shapes
   - `minkowski()` for adding fillets

## Useful Resources

- OpenSCAD Cheat Sheet: https://openscad.org/cheatsheet/
- OpenSCAD Manual: https://openscad.org/documentation.html
- Your quick reference: `/home/sam/projects/CAD/learn/QUICK_REFERENCE.md`

## Tips for Success

1. **Start simple**: Don't try to build complex things right away
2. **Use variables**: Makes designs easier to modify
3. **Comment your code**: Explain what each section does
4. **Preview often**: Use F5 constantly while designing
5. **Test print small**: Print a small test version before full size
6. **Iterate**: Design → Print → Measure → Improve → Repeat

Happy designing! 🎨

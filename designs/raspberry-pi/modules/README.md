# Raspberry Pi Modules

This directory contains CAD designs for various Raspberry Pi add-on modules and accessories.

## Available Designs

### Rotary Encoder Mount

- **Files**:
  - `rotary-encoder-mount.scad` - OpenSCAD version
  - `rotary_encoder_mount.py` - build123d Python version

- **Compatible with**: KY-040 and similar rotary encoders
- **Features**:
  - Mounting holes for encoder PCB
  - Centered shaft clearance
  - Optional Pi GPIO header mounting points
  - Adjustable parameters

#### Usage (OpenSCAD)

```bash
# Render with default parameters
openscad -o encoder-mount.stl rotary-encoder-mount.scad

# Customize parameters (edit file or use -D flag)
openscad -o encoder-mount.stl -D 'encoder_width=20' rotary-encoder-mount.scad
```

#### Usage (Python/build123d)

```bash
# Generate STL
python3 rotary_encoder_mount.py

# Or customize in code
python3
>>> from rotary_encoder_mount import create_encoder_mount
>>> mount = create_encoder_mount(encoder_width=20, base_thickness=4)
>>> mount.export_stl("custom_mount.stl")
```

#### Parameters

- `encoder_width`: Width of encoder PCB (default: 19mm)
- `encoder_depth`: Depth of encoder PCB (default: 26mm)
- `shaft_diameter`: Encoder shaft diameter (default: 6.2mm for D-shaft)
- `mounting_hole_spacing`: Distance between mounting holes (default: 15mm)
- `base_thickness`: Thickness of base plate (default: 3mm)
- `wall_thickness`: Thickness of side walls (default: 2mm)

## Adding Your Own Modules

When creating new module designs:

1. **Naming**: Use descriptive names (e.g., `button-panel.scad`, `display_mount.py`)
2. **Parameters**: Make designs parametric where possible
3. **Documentation**: Add a comment block explaining dimensions and usage
4. **Dimensions**: Include actual component measurements in comments
5. **Test prints**: Start with a small test piece to verify fitment

## Common Module Dimensions

### Rotary Encoder (KY-040)
- PCB: 26mm × 19mm
- Shaft: 6mm D-shaft
- Mounting holes: 15mm spacing

### OLED Display (0.96" I2C)
- PCB: 27mm × 27mm
- Mounting holes: M2, 23mm × 23mm spacing

### Button Switches (6×6mm tactile)
- Body: 6mm × 6mm
- Height: 5mm
- Pin spacing: 4.5mm

### HC-SR04 Ultrasonic Sensor
- PCB: 45mm × 20mm
- Sensor spacing: 26mm
- Mounting holes: 40mm spacing (if present)

### Camera Module V2
- PCB: 25mm × 24mm
- Mounting holes: M2, 12.5mm × 21mm spacing
- Lens diameter: 8mm

## Tips

- Always add 0.2-0.5mm tolerance for tight fits
- Use M2.5 screws for mounting to Pi GPIO area
- Consider cable routing in your designs
- Test fit before final print

## Contributing

Add your module designs here and update this README with:
- Design name and file(s)
- Compatible hardware
- Key parameters
- Usage examples

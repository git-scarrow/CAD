# CAD & 3D Printing for Raspberry Pi Projects

This repository contains CAD designs, learning resources, and tools for creating 3D printable parts focused on Raspberry Pi 4 and 5 builds, including modules like rotary encoders.

## Project Structure

```
.
├── designs/
│   ├── raspberry-pi/
│   │   ├── pi4/          # Raspberry Pi 4 specific designs
│   │   ├── pi5/          # Raspberry Pi 5 specific designs
│   │   └── modules/      # Add-on modules (rotary encoders, displays, etc.)
│   └── general/          # General purpose designs
├── learn/                # Learning materials and tutorials
├── tools/                # Helper scripts and utilities
└── scripts/              # Build and export automation
```

## Recommended CAD Software for Gentoo

### 1. **OpenSCAD** (Code-based, Parametric)
- **Best for**: Programmers, parametric designs, version control
- **Gentoo package**: `media-gfx/openscad`
- **Pros**: Script-based, highly parametric, great for version control
- **Cons**: Steeper learning curve for non-programmers

### 2. **FreeCAD** (GUI-based, Parametric)
- **Best for**: Traditional CAD users, complex assemblies, mechanical design
- **Gentoo package**: `media-gfx/freecad`
- **Pros**: Full-featured, parametric modeling, assembly workbench
- **Cons**: Can be resource-intensive

### 3. **build123d** (Python-based, Parametric)
- **Best for**: Python developers, programmatic design
- **Installation**: Via pip or git
- **Pros**: Modern Python API, excellent for automation
- **Cons**: Requires Python knowledge

## Quick Start

### Install CAD Software on Gentoo

See [GENTOO_SETUP.md](GENTOO_SETUP.md) for detailed installation instructions.

```bash
# OpenSCAD (recommended for beginners)
sudo emerge media-gfx/openscad

# FreeCAD (for GUI-based design)
sudo emerge media-gfx/freecad

# build123d (Python-based)
pip install build123d
```

### Learning Resources

Check out [learn/GETTING_STARTED.md](learn/GETTING_STARTED.md) for tutorials and learning paths.

## Raspberry Pi Dimensions

### Raspberry Pi 4 Model B
- Board: 85mm × 56mm
- Mounting holes: M2.5, 58mm × 49mm spacing
- Height (with components): ~17mm

### Raspberry Pi 5
- Board: 85mm × 56mm
- Mounting holes: M2.5, 58mm × 49mm spacing
- Height (with components): ~17mm

## Common Modules

### Rotary Encoder (Inland/Generic KY-040)
- Dimensions: ~26mm × 19mm
- Shaft diameter: 6mm (D-shaft)
- Mounting hole spacing: 15mm

## Contributing

Feel free to add your own designs to the appropriate directories and update documentation as you learn!

## Resources

- [OpenSCAD Documentation](https://openscad.org/documentation.html)
- [FreeCAD Documentation](https://wiki.freecad.org/)
- [build123d Documentation](https://build123d.readthedocs.io/)
- [Raspberry Pi Mechanical Drawings](https://www.raspberrypi.com/documentation/computers/raspberry-pi.html)

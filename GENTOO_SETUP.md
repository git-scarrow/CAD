# CAD Software Setup on Gentoo Linux

This guide covers installing and configuring CAD and 3D printing software on Gentoo.

## OpenSCAD

### Installation

```bash
# Install OpenSCAD from Gentoo repository
sudo emerge media-gfx/openscad

# Optional: Install BOSL2 library for advanced features
git clone https://github.com/BelfrySCAD/BOSL2.git ~/.local/share/OpenSCAD/libraries/BOSL2

# Optional: Install NopSCADlib for 3D printer parts library
git clone https://github.com/nophead/NopSCADlib.git ~/.local/share/OpenSCAD/libraries/NopSCADlib
```

### Verify Installation

```bash
openscad --version
```

### Usage

```bash
# Open GUI
openscad

# Render from command line
openscad -o output.stl input.scad

# Export to STL with specific resolution
openscad -o output.stl --render input.scad
```

## FreeCAD

### Installation

```bash
# Install FreeCAD from Gentoo repository
sudo emerge media-gfx/freecad

# Check available USE flags
emerge -pv media-gfx/freecad
```

### Common USE Flags

```bash
# Add to /etc/portage/package.use/freecad
media-gfx/freecad netgen opencv pcl
```

### Verify Installation

```bash
freecad --version
```

### Python Scripting

FreeCAD includes Python bindings. Test with:

```bash
freecad --console
>>> import FreeCAD
>>> import Part
>>> doc = FreeCAD.newDocument()
```

## build123d (Python-based CAD)

### Installation

```bash
# Ensure Python and pip are installed
sudo emerge dev-python/pip

# Install build123d
pip install --user build123d

# Or install from git for latest version
pip install --user git+https://github.com/gumyr/build123d.git
```

### Dependencies

build123d requires:
- Python 3.9+
- cadquery-ocp (OpenCascade bindings)
- numpy

### Verify Installation

```python
python -c "import build123d; print(build123d.__version__)"
```

### OCP CAD Viewer (Optional GUI)

```bash
pip install --user ocp-vscode
```

## Slicer Software

### PrusaSlicer

```bash
sudo emerge media-gfx/prusaslicer
```

### Cura

```bash
sudo emerge media-gfx/cura
```

### SuperSlicer (from overlay)

```bash
# Add the overlay first
sudo eselect repository enable guru
sudo emerge --sync

# Install SuperSlicer
sudo emerge media-gfx/superslicer
```

## Mesh Tools

### MeshLab

```bash
sudo emerge media-gfx/meshlab
```

### Blender (for mesh editing)

```bash
sudo emerge media-gfx/blender
```

## Command-line STL Tools

### OpenSCAD for batch processing

```bash
# Convert SCAD to STL
openscad -o model.stl model.scad

# Set resolution (fragments)
openscad -o model.stl --render -D '$fn=100' model.scad
```

### admesh (STL repair and analysis)

```bash
sudo emerge media-gfx/admesh

# Check STL file
admesh model.stl

# Repair STL
admesh --write-binary-stl=fixed.stl model.stl
```

## Git Integration

### Recommended .gitignore for CAD projects

```gitignore
# OpenSCAD
*.stl
*.amf
*.3mf
*.dxf
*.svg

# FreeCAD
*.FCStd1
*.FCBak
*~

# Python build123d
__pycache__/
*.pyc
*.step
*.stp

# Slicers
*.gcode
*.bgcode

# Keep design files
!designs/**/*.stl
```

### Large File Storage (Optional)

For tracking STL files in git:

```bash
# Install git-lfs
sudo emerge dev-vcs/git-lfs

# Initialize in repo
git lfs install
git lfs track "*.stl"
git add .gitattributes
```

## Tips for Gentoo

### Compilation Optimizations

If building from source (OpenSCAD, FreeCAD), consider:

```bash
# /etc/portage/make.conf
MAKEOPTS="-j$(nproc)"
EMERGE_DEFAULT_OPTS="--jobs=$(nproc) --load-average=$(nproc)"
```

### Testing Versions

To try newer versions:

```bash
# /etc/portage/package.accept_keywords
media-gfx/openscad ~amd64
media-gfx/freecad ~amd64
```

## Troubleshooting

### OpenSCAD rendering issues

If OpenSCAD crashes on rendering:
```bash
# Try software rendering
openscad --view=axes --colorscheme=Cornfield
```

### FreeCAD Python errors

Ensure Qt bindings are installed:
```bash
sudo emerge dev-python/pyside2
```

### build123d import errors

Check OpenCascade bindings:
```bash
pip install --user --upgrade cadquery-ocp
```

## Next Steps

See [learn/GETTING_STARTED.md](learn/GETTING_STARTED.md) for tutorials on using these tools.

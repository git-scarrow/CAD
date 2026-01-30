#!/usr/bin/env bash
# Build all SCAD files to STL

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DESIGNS_DIR="$PROJECT_ROOT/designs"
OUTPUT_DIR="$PROJECT_ROOT/output"

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Find all .scad files
echo "=== Building OpenSCAD files ==="
find "$DESIGNS_DIR" -name "*.scad" -type f | while read -r scad_file; do
    echo "Processing: $scad_file"

    # Get relative path
    rel_path="${scad_file#$DESIGNS_DIR/}"
    base_name="$(basename "$scad_file" .scad)"
    dir_name="$(dirname "$rel_path")"

    # Create output subdirectory
    output_subdir="$OUTPUT_DIR/$dir_name"
    mkdir -p "$output_subdir"

    output_file="$output_subdir/${base_name}.stl"

    # Render with OpenSCAD
    openscad -o "$output_file" --render "$scad_file"

    echo "  -> $output_file"
done

echo ""
echo "=== Building build123d Python files ==="
find "$DESIGNS_DIR" -name "*.py" -type f | while read -r py_file; do
    echo "Processing: $py_file"

    # Get directory and run the script there
    py_dir="$(dirname "$py_file")"

    (
        cd "$py_dir"
        python3 "$(basename "$py_file")"
    )
done

echo ""
echo "=== Build complete ==="
echo "Output files in: $OUTPUT_DIR"

#!/usr/bin/env python3
"""
Rotary Encoder Mount for Raspberry Pi (build123d version)
Compatible with KY-040 and similar rotary encoders
"""

from build123d import *

# Parameters
ENCODER_WIDTH = 19
ENCODER_DEPTH = 26
ENCODER_PCB_THICKNESS = 1.6
SHAFT_DIAMETER = 6.2  # D-shaft, 6mm nominal
SHAFT_HEIGHT = 15

MOUNTING_HOLE_SPACING = 15  # Distance between encoder mounting holes
MOUNTING_HOLE_DIA = 2.2  # For M2 screws

BASE_THICKNESS = 3
WALL_THICKNESS = 2
CLEARANCE = 0.5

PI_MOUNTING = True  # Add mounting holes for Pi GPIO header


def create_encoder_mount(
    encoder_width=ENCODER_WIDTH,
    encoder_depth=ENCODER_DEPTH,
    base_thickness=BASE_THICKNESS,
    wall_thickness=WALL_THICKNESS,
    clearance=CLEARANCE,
    shaft_diameter=SHAFT_DIAMETER,
    mounting_hole_spacing=MOUNTING_HOLE_SPACING,
    mounting_hole_dia=MOUNTING_HOLE_DIA,
    pi_mounting=PI_MOUNTING
):
    """
    Create a rotary encoder mount.

    Returns:
        Part: The encoder mount as a build123d Part object
    """

    # Calculated dimensions
    total_width = encoder_width + (wall_thickness * 2) + (clearance * 2)
    total_depth = encoder_depth + (wall_thickness * 2) + (clearance * 2)
    total_height = base_thickness + ENCODER_PCB_THICKNESS + 5

    with BuildPart() as mount:
        # Base plate
        Box(total_width, total_depth, base_thickness, align=(Align.MIN, Align.MIN, Align.MIN))

        # Side walls
        with BuildPart() as walls:
            Box(
                total_width,
                total_depth,
                total_height - base_thickness,
                align=(Align.MIN, Align.MIN, Align.MIN)
            )

            # Cut out the interior
            with Locations((total_width/2, total_depth/2, 0)):
                Box(
                    encoder_width + clearance * 2,
                    encoder_depth + clearance * 2,
                    total_height,
                    mode=Mode.SUBTRACT
                )

        # Move walls to top of base
        walls.part.move(Location((0, 0, base_thickness)))
        add(walls.part)

        # Shaft hole (centered)
        with Locations((total_width/2, total_depth/2, 0)):
            Cylinder(
                radius=(shaft_diameter + 0.5) / 2,
                height=base_thickness,
                mode=Mode.SUBTRACT
            )

        # Mounting holes for encoder screws
        hole_y = total_depth / 2
        hole_x1 = total_width/2 - mounting_hole_spacing/2
        hole_x2 = total_width/2 + mounting_hole_spacing/2

        with Locations((hole_x1, hole_y, 0), (hole_x2, hole_y, 0)):
            Cylinder(
                radius=mounting_hole_dia / 2,
                height=base_thickness,
                mode=Mode.SUBTRACT
            )

        # Pi mounting holes (if enabled)
        if pi_mounting:
            mounting_margin = 4

            corner_positions = [
                (mounting_margin, mounting_margin),
                (total_width - mounting_margin, mounting_margin),
                (mounting_margin, total_depth - mounting_margin),
                (total_width - mounting_margin, total_depth - mounting_margin)
            ]

            with Locations(*[(x, y, 0) for x, y in corner_positions]):
                Cylinder(
                    radius=2.7 / 2,  # M2.5 with tolerance
                    height=base_thickness,
                    mode=Mode.SUBTRACT
                )

    print(f"=== Rotary Encoder Mount ===")
    print(f"Dimensions: {total_width:.1f}mm x {total_depth:.1f}mm x {total_height:.1f}mm")
    print(f"Print settings:")
    print(f"  - Layer height: 0.2mm")
    print(f"  - Infill: 20%")
    print(f"  - No supports needed")
    print(f"  - Material: PLA or PETG")
    print(f"============================")

    return mount.part


def main():
    """Generate and export the encoder mount"""

    # Create the mount
    encoder_mount = create_encoder_mount()

    # Export to various formats
    encoder_mount.export_stl("rotary_encoder_mount.stl")
    encoder_mount.export_step("rotary_encoder_mount.step")

    print(f"\nExported:")
    print(f"  - rotary_encoder_mount.stl")
    print(f"  - rotary_encoder_mount.step")

    # For interactive use with OCP viewer
    return encoder_mount


if __name__ == "__main__":
    mount = main()

    # If running in an environment with show() support (like OCP viewer)
    try:
        show(mount)
    except NameError:
        pass

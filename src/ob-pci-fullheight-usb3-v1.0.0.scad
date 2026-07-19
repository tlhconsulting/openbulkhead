//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// ob-pci-fullheight-usb3-v1.0.0.scad
//
// OpenBulkhead 1.0.0 Gold Master
// Reference implementation: Full-height PCI USB 3.0 bulkhead bracket
//
// Product Owner: Tony Howard
//
// Validated baseline: bracket v9.1
//
// Coordinate architecture:
//   X = bracket length
//   Y = bracket width
//   Z = thickness
//   Z = 0 is the flat bottom datum of the main plate
//

include <config.scad>
include <geometry/plate.scad>
include <geometry/flange.scad>
include <geometry/ribs.scad>
include <geometry/debug.scad>
include <geometry/dimensions.scad>
include <connectors/usb3.scad>
include <../test/validation.scad>

module ob_bracket_solid()
{
    union()
    {
        ob_main_plate();
        ob_top_flange();
        ob_reinforcement_ribs();
    }
}

module ob_assembled_bracket()
{
    difference()
    {
        ob_bracket_solid();

        translate([
            usb_offset,
            0,
            body_thickness_top / 2
        ])
            ob_usb3_cutout();
    }
}

if (validate_model)
{
    ob_validate();
}

if (show_part == "assembled")
{
    ob_assembled_bracket();
}
else if (show_part == "plate")
{
    difference()
    {
        ob_main_plate();

        translate([
            usb_offset,
            0,
            body_thickness_top / 2
        ])
            ob_usb3_cutout();
    }
}
else if (show_part == "flange")
{
    ob_top_flange();
}
else if (show_part == "ribs")
{
    ob_reinforcement_ribs();
}
else if (show_part == "debug")
{
    ob_assembled_bracket();
    ob_debug_axes();
    ob_debug_datums();
}
else
{
    echo("Unknown show_part value: ", show_part);
    ob_assembled_bracket();
}

if (show_debug_datums && show_part != "debug")
{
    ob_debug_axes();
    ob_debug_datums();
}

if (show_dimensions)
{
    ob_usb_hole_spacing_dimension();
}

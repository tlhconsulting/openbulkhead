//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// test/validation.scad
//

module ob_validate()
{
    echo("=== OpenBulkhead validation ===");
    echo(str("Overall length: ", bracket_length, " mm"));
    echo(str("Plate width: ", bracket_width, " mm"));
    echo(str("Maximum plate thickness: ", body_thickness_top, " mm"));
    echo(str("Minimum taper thickness: ", body_thickness_bottom, " mm"));
    echo(str("Taper length: ", taper_length, " mm"));
    echo(str("Thickness at body_bottom_x: ", ob_plate_thickness_at(body_bottom_x), " mm"));
    echo(str("Thickness at body_top_x: ", ob_plate_thickness_at(body_top_x), " mm"));
    echo(str("Flange thickness: ", flange_thickness, " mm"));
    echo(str("Flange height: ", bend_height, " mm"));
    echo(str("USB opening: ", usb_opening_width, " x ", usb_opening_height, " mm"));
    echo(str("USB screw spacing: ", usb_hole_spacing, " mm"));
    echo(str("Rib size: ", rib_width, " x ", rib_height, " mm"));
    echo("Bottom datum: Z = 0");
    echo("Ribs project from Z = 0 toward negative Z");

    assert(bracket_length == 120.02, "Overall length changed");
    assert(body_thickness_top > body_thickness_bottom,
           "Top thickness must exceed taper-end thickness");
    assert(taper_length > 0 && taper_length < body_length,
           "Taper length is invalid");
    assert(abs(ob_plate_thickness_at(body_bottom_x) - body_thickness_bottom) < 0.001,
           "Tapered lower-end thickness is incorrect");
    assert(abs(ob_plate_thickness_at(body_top_x) - body_thickness_top) < 0.001,
           "Full-thickness USB/flange end is incorrect");
    assert(rib_height > 0 && rib_width > 0,
           "Rib dimensions must be positive");
    assert(usb_opening_width > 0 && usb_opening_height > 0,
           "USB opening dimensions must be positive");
}

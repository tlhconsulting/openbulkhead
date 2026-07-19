//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// connectors/usb3.scad
//

module ob_usb3_cutout(
    opening_width  = usb_opening_width,
    opening_height = usb_opening_height,
    hole_spacing   = usb_hole_spacing,
    screw_diameter = usb_screw_diameter,
    depth           = 30
)
{
    union()
    {
        linear_extrude(height = depth, center = true)
            square([opening_width, opening_height], center = true);

        translate([-hole_spacing / 2, 0, 0])
            cylinder(d = screw_diameter, h = depth, center = true);

        translate([hole_spacing / 2, 0, 0])
            cylinder(d = screw_diameter, h = depth, center = true);
    }
}

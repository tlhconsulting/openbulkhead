//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// geometry/debug.scad
//

module ob_debug_axes()
{
    color("red")
        translate([debug_axis_length / 2, 0, 0])
            rotate([0, 90, 0])
                cylinder(
                    d = debug_axis_diameter,
                    h = debug_axis_length,
                    center = true
                );

    color("green")
        translate([0, debug_axis_length / 2, 0])
            rotate([90, 0, 0])
                cylinder(
                    d = debug_axis_diameter,
                    h = debug_axis_length,
                    center = true
                );

    color("blue")
        translate([0, 0, debug_axis_length / 2])
            cylinder(
                d = debug_axis_diameter,
                h = debug_axis_length,
                center = true
            );
}

module ob_debug_datums()
{
    color([0, 0.5, 1, 0.25])
        translate([
            body_center,
            body_y_center,
            -debug_plane_thickness / 2
        ])
            cube([
                body_length,
                bracket_width + 6,
                debug_plane_thickness
            ], center = true);

    color([1, 0.5, 0, 0.8])
        translate([
            body_bottom_x + taper_length,
            body_y_center,
            body_thickness_top / 2
        ])
            cube([
                0.35,
                bracket_width + 4,
                body_thickness_top + 4
            ], center = true);

    for (y = [
        body_y_center - bracket_width / 2 + rib_width / 2,
        body_y_center + bracket_width / 2 - rib_width / 2
    ])
    {
        color([0.7, 0, 1, 0.8])
            translate([
                body_center,
                y,
                -rib_height - 0.2
            ])
                cube([body_length, 0.25, 0.25], center = true);
    }
}

//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// geometry/flange.scad
//

module ob_top_flange()
{
    difference()
    {
        translate([
            vertical_tab_x,
            2.5,
            plate_top_z + bend_height / 2
        ])
            cube([
                flange_thickness,
                bracket_width,
                bend_height
            ], center = true);

        translate([
            vertical_tab_x,
            10.75,
            plate_top_z + 5.5
        ])
            cube([
                flange_thickness + 2,
                6,
                4
            ], center = true);

        translate([
            vertical_tab_x,
            8,
            plate_top_z + 5.5
        ])
            rotate([0, 90, 0])
                cylinder(
                    r = 2,
                    h = flange_thickness + 2,
                    center = true
                );
    }
}

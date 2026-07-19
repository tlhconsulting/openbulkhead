//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// geometry/dimensions.scad
//

module ob_dimension_line_2d(x1, y1, x2, y2, width = dimension_thickness)
{
    hull()
    {
        translate([x1, y1]) circle(d = width);
        translate([x2, y2]) circle(d = width);
    }
}

module ob_usb_hole_spacing_dimension(
    spacing = usb_hole_spacing,
    y = -12,
    z = body_thickness_top + 0.5
)
{
    color("red")
        translate([0, 0, z])
            linear_extrude(height = dimension_height)
            {
                ob_dimension_line_2d(-spacing / 2, 0, -spacing / 2, y);
                ob_dimension_line_2d( spacing / 2, 0,  spacing / 2, y);
                ob_dimension_line_2d(-spacing / 2, y,  spacing / 2, y);

                polygon([
                    [-spacing / 2, y],
                    [-spacing / 2 + 1, y + 0.5],
                    [-spacing / 2 + 1, y - 0.5]
                ]);

                polygon([
                    [spacing / 2, y],
                    [spacing / 2 - 1, y + 0.5],
                    [spacing / 2 - 1, y - 0.5]
                ]);

                translate([0, y - 4])
                    text(
                        str(spacing, " mm"),
                        size = 3,
                        halign = "center",
                        valign = "center"
                    );
            }
}

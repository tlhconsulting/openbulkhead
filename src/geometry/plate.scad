//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// geometry/plate.scad
// OpenBulkhead 1.0.3
//
// Corrected taper orientation:
// - The bottom face remains exactly flat at Z = 0.
// - The TOP surface starts at minimum thickness at body_bottom_x.
// - It rises smoothly to full thickness over taper_length.
// - The USB / flange end remains at full thickness.
//

module ob_thin_station(x, y_center, width, height, station_width = 0.20)
{
    translate([x, y_center, plate_bottom_z + height / 2])
        cube([station_width, width, height], center = true);
}

// Single source of truth for main-plate thickness.
function ob_plate_thickness_at(x) =
    let(
        normalized_x = min(
            1,
            max(
                0,
                (x - body_bottom_x) / taper_length
            )
        ),
        blend = 0.5 - 0.5 * cos(180 * normalized_x)
    )
    x >= body_bottom_x + taper_length
        ? body_thickness_top
        : body_thickness_bottom
          + (body_thickness_top - body_thickness_bottom) * blend;

module ob_tapered_main_body()
{
    taper_end_x = body_bottom_x + taper_length;

    union()
    {
        // Smooth top-only taper at the lower longitudinal end.
        for (i = [0 : taper_steps - 1])
        {
            x1 = body_bottom_x + taper_length * i / taper_steps;
            x2 = body_bottom_x + taper_length * (i + 1) / taper_steps;

            h1 = ob_plate_thickness_at(x1);
            h2 = ob_plate_thickness_at(x2);

            hull()
            {
                ob_thin_station(
                    x1,
                    body_y_center,
                    bracket_width,
                    h1
                );

                ob_thin_station(
                    x2,
                    body_y_center,
                    bracket_width,
                    h2
                );
            }
        }

        // Full-thickness region through the USB and flange end.
        translate([
            (taper_end_x + body_top_x) / 2,
            body_y_center,
            body_thickness_top / 2
        ])
            cube([
                body_top_x - taper_end_x,
                bracket_width,
                body_thickness_top
            ], center = true);
    }
}

module ob_main_plate_raw()
{
    union()
    {
        ob_tapered_main_body();

        translate([
            top_tab_center,
            2.5,
            body_thickness_top / 2
        ])
            cube([
                top_tab_length,
                bracket_width,
                body_thickness_top
            ], center = true);
    }
}

module ob_main_plate()
{
    difference()
    {
        ob_main_plate_raw();

        // Validated top-end shaping
        translate([top_tab_center - 1.5, -13.7, body_thickness_top / 2])
            rotate([0, 0, 40])
                cube([10, 10, 10], center = true);

        translate([top_tab_center - 3.5, 16, body_thickness_top / 2])
            rotate([0, 0, 40])
                cube([10, 10, 10], center = true);

        // Validated lower-end shaping
        translate([body_bottom_x + 7.5, -12.5, body_thickness_top / 2])
            rotate([0, 0, 45])
                cube([10, 10, 10], center = true);

        translate([body_bottom_x + 7.5, 12.5, body_thickness_top / 2])
            rotate([0, 0, 45])
                cube([10, 10, 10], center = true);

        translate([body_bottom_x + 2.5, -10.5, body_thickness_top / 2])
            cube([10, 10, 10], center = true);

        translate([body_bottom_x + 2.5, 10.5, body_thickness_top / 2])
            cube([10, 10, 10], center = true);
    }
}

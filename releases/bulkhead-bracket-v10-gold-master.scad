//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// bulkhead-bracket-v10-gold-master.scad
//
// Full-height PCI USB 3.0 bulkhead bracket
// Version 10.0 Gold Master
//
// Datum architecture:
//   Z = 0 is the perfectly flat bottom face of the main plate.
//   The plate grows upward from Z = 0.
//   The top-only taper changes the upper surface.
//   Both reinforcement ribs grow downward directly from Z = 0.
//
// View controls:
//   show_part = "assembled", "plate", "flange", "ribs", or "debug"
//

$fn = 50;

//======================================================
// View Controls
//======================================================

show_part         = "assembled";
show_dimensions   = false;
show_debug_datums = false;

//======================================================
// Main Plate
//======================================================

bracket_length = 120.02;
bracket_width  = 18.5;

body_thickness_top    = 2.5;
body_thickness_bottom = 1.5;

taper_length = 15;
taper_steps  = 16;

// Top transition area
top_tab_length = 8;

// Main plate Y alignment retained from the validated model
body_y_center = -0.25;

//======================================================
// Bent Top Flange
//======================================================

flange_thickness = 3.5;
bend_height      = 11;

//======================================================
// Reinforcement Ribs
//======================================================

rib_width         = 2;
rib_height        = 2;
rib_top_offset    = 1;
rib_bottom_offset = 12;
rib_end_taper     = 6;
rib_root_radius   = 0.8;
rib_profile_steps = 24;

//======================================================
// USB 3.0 Cutout
//======================================================

usb_offset = 0;

usb_opening_width  = 14.4;
usb_opening_height = 7.8;
usb_hole_spacing   = 28.3;
usb_screw_diameter = 3.2;

//======================================================
// Existing Mounting Parameter
//======================================================

mount_hole_diameter = 4.75;

//======================================================
// Debug and Dimension Display
//======================================================

debug_axis_length    = 25;
debug_axis_diameter  = 0.35;
debug_plane_thickness = 0.15;

dimension_thickness = 0.35;
dimension_height    = 0.35;

//======================================================
// Derived Geometry
//======================================================

body_length = bracket_length - top_tab_length;

// Retains the validated longitudinal placement.
body_center = -(bracket_length - 120.02) / 2;

body_bottom_x = body_center - body_length / 2;
body_top_x    = body_center + body_length / 2;

top_tab_center =
    body_center
    + body_length / 2
    + top_tab_length / 2;

vertical_tab_x =
    top_tab_center
    + top_tab_length / 2
    - flange_thickness / 2;

// Master datum
plate_bottom_z = 0;

// Full-thickness upper surface
plate_top_z = body_thickness_top;

//======================================================
// Utility Modules
//======================================================

module thin_station(x, y_center, width, height, station_width = 0.20)
{
    translate([
        x,
        y_center,
        plate_bottom_z + height / 2
    ])
        cube(
            [station_width, width, height],
            center = true
        );
}

//======================================================
// Smooth Top-Only Tapered Main Body
//======================================================

module tapered_main_body()
{
    taper_end_x = body_bottom_x + taper_length;

    union()
    {
        // The bottom face remains exactly at Z = 0.
        // Only the upper surface changes from 1.5 mm to 2.5 mm.
        for (i = [0 : taper_steps - 1])
        {
            x1 = body_bottom_x
               + taper_length * i / taper_steps;

            x2 = body_bottom_x
               + taper_length * (i + 1) / taper_steps;

            t1 = i / taper_steps;
            t2 = (i + 1) / taper_steps;

            // Raised-cosine blend gives zero slope at both ends.
            h1 = body_thickness_bottom
               + (body_thickness_top - body_thickness_bottom)
               * (0.5 - 0.5 * cos(180 * t1));

            h2 = body_thickness_bottom
               + (body_thickness_top - body_thickness_bottom)
               * (0.5 - 0.5 * cos(180 * t2));

            hull()
            {
                thin_station(
                    x1,
                    body_y_center,
                    bracket_width,
                    h1
                );

                thin_station(
                    x2,
                    body_y_center,
                    bracket_width,
                    h2
                );
            }
        }

        // Constant-thickness remainder.
        translate([
            (taper_end_x + body_top_x) / 2,
            body_y_center,
            body_thickness_top / 2
        ])
            cube(
                [
                    body_top_x - taper_end_x,
                    bracket_width,
                    body_thickness_top
                ],
                center = true
            );
    }
}

//======================================================
// Main Plate
//======================================================

module main_plate_raw()
{
    union()
    {
        tapered_main_body();

        translate([
            top_tab_center,
            2.5,
            body_thickness_top / 2
        ])
            cube(
                [
                    top_tab_length,
                    bracket_width,
                    body_thickness_top
                ],
                center = true
            );
    }
}

module main_plate()
{
    difference()
    {
        main_plate_raw();

        // Validated top-end shaping
        translate([
            top_tab_center - 1.5,
            -13.7,
            body_thickness_top / 2
        ])
            rotate([0, 0, 40])
                cube([10, 10, 10], center = true);

        translate([
            top_tab_center - 3.5,
            16,
            body_thickness_top / 2
        ])
            rotate([0, 0, 40])
                cube([10, 10, 10], center = true);

        // Validated lower-end shaping
        translate([
            body_bottom_x + 7.5,
            -12.5,
            body_thickness_top / 2
        ])
            rotate([0, 0, 45])
                cube([10, 10, 10], center = true);

        translate([
            body_bottom_x + 7.5,
            12.5,
            body_thickness_top / 2
        ])
            rotate([0, 0, 45])
                cube([10, 10, 10], center = true);

        translate([
            body_bottom_x + 2.5,
            -10.5,
            body_thickness_top / 2
        ])
            cube([10, 10, 10], center = true);

        translate([
            body_bottom_x + 2.5,
            10.5,
            body_thickness_top / 2
        ])
            cube([10, 10, 10], center = true);
    }
}

//======================================================
// Bent Top Flange
//======================================================

module bent_top_flange()
{
    difference()
    {
        translate([
            vertical_tab_x,
            2.5,
            plate_top_z + bend_height / 2
        ])
            cube(
                [
                    flange_thickness,
                    bracket_width,
                    bend_height
                ],
                center = true
            );

        // Validated flange slot
        translate([
            vertical_tab_x,
            10.75,
            plate_top_z + 5.5
        ])
            cube(
                [
                    flange_thickness + 2,
                    6,
                    4
                ],
                center = true
            );

        // Validated flange round opening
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

//======================================================
// Ribs on the Flat Bottom Datum
//======================================================


module tapered_bottom_rib(y_center)
{
    rib_start_x = body_bottom_x + rib_bottom_offset;
    rib_end_x   = body_top_x - rib_top_offset;
    rib_length  = rib_end_x - rib_start_x;

    // Clean rib with tapered ends. No exposed cylinders.
    for (i = [0 : rib_profile_steps - 1])
    {
        x1 = rib_start_x + rib_length * i / rib_profile_steps;
        x2 = rib_start_x + rib_length * (i + 1) / rib_profile_steps;

        d1 = min(x1 - rib_start_x, rib_end_x - x1);
        d2 = min(x2 - rib_start_x, rib_end_x - x2);

        h1 = rib_height * min(1, max(0.10, d1 / rib_end_taper));
        h2 = rib_height * min(1, max(0.10, d2 / rib_end_taper));

        hull()
        {
            translate([x1,y_center,-h1/2])
                cube([0.20,rib_width,h1],center=true);

            translate([x2,y_center,-h2/2])
                cube([0.20,rib_width,h2],center=true);
        }
    }
}

module reinforcement_ribs()
{
    left_rib_y =
        body_y_center
        - bracket_width / 2
        + rib_width / 2;

    right_rib_y =
        body_y_center
        + bracket_width / 2
        - rib_width / 2;

    tapered_bottom_rib(left_rib_y);
    tapered_bottom_rib(right_rib_y);
}

//======================================================
// USB 3.0 Panel-Mount Cutout
//======================================================

module usb3_panel_cutout(
    opening_width  = usb_opening_width,
    opening_height = usb_opening_height,
    hole_spacing   = usb_hole_spacing,
    screw_diameter = usb_screw_diameter,
    depth           = 30
)
{
    union()
    {
        linear_extrude(
            height = depth,
            center = true
        )
            square(
                [opening_width, opening_height],
                center = true
            );

        translate([-hole_spacing / 2, 0, 0])
            cylinder(
                d = screw_diameter,
                h = depth,
                center = true
            );

        translate([hole_spacing / 2, 0, 0])
            cylinder(
                d = screw_diameter,
                h = depth,
                center = true
            );
    }
}

//======================================================
// Printable Assembly
//======================================================

module bracket_solid()
{
    union()
    {
        main_plate();
        bent_top_flange();
        reinforcement_ribs();
    }
}

module assembled_bracket()
{
    difference()
    {
        bracket_solid();

        translate([
            usb_offset,
            0,
            body_thickness_top / 2
        ])
            usb3_panel_cutout();
    }
}

//======================================================
// Debug Geometry
//======================================================

module debug_axes()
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

module debug_datums()
{
    // Flat bottom datum
    color([0, 0.5, 1, 0.25])
        translate([
            body_center,
            body_y_center,
            -debug_plane_thickness / 2
        ])
            cube(
                [
                    body_length,
                    bracket_width + 6,
                    debug_plane_thickness
                ],
                center = true
            );

    // Taper-end station
    color([1, 0.5, 0, 0.8])
        translate([
            body_bottom_x + taper_length,
            body_y_center,
            body_thickness_top / 2
        ])
            cube(
                [
                    0.35,
                    bracket_width + 4,
                    body_thickness_top + 4
                ],
                center = true
            );

    // Rib centerlines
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
                cube(
                    [
                        body_length,
                        0.25,
                        0.25
                    ],
                    center = true
                );
    }
}

//======================================================
// Optional Dimension Overlay
//======================================================

module dimension_line_2d(x1, y1, x2, y2, width = dimension_thickness)
{
    hull()
    {
        translate([x1, y1])
            circle(d = width);

        translate([x2, y2])
            circle(d = width);
    }
}

module hole_spacing_dimension(
    spacing = usb_hole_spacing,
    y = -12,
    z = body_thickness_top + 0.5
)
{
    color("red")
        translate([0, 0, z])
            linear_extrude(height = dimension_height)
            {
                dimension_line_2d(
                    -spacing / 2,
                    0,
                    -spacing / 2,
                    y
                );

                dimension_line_2d(
                    spacing / 2,
                    0,
                    spacing / 2,
                    y
                );

                dimension_line_2d(
                    -spacing / 2,
                    y,
                    spacing / 2,
                    y
                );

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

//======================================================
// Selected View
//======================================================

if (show_part == "assembled")
{
    assembled_bracket();
}
else if (show_part == "plate")
{
    difference()
    {
        main_plate();

        translate([
            usb_offset,
            0,
            body_thickness_top / 2
        ])
            usb3_panel_cutout();
    }
}
else if (show_part == "flange")
{
    bent_top_flange();
}
else if (show_part == "ribs")
{
    reinforcement_ribs();
}
else if (show_part == "debug")
{
    assembled_bracket();
    debug_axes();
    debug_datums();
}
else
{
    echo("Unknown show_part value: ", show_part);
    assembled_bracket();
}

if (show_debug_datums && show_part != "debug")
{
    debug_axes();
    debug_datums();
}

if (show_dimensions)
{
    hole_spacing_dimension();
}

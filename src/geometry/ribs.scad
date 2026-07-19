//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// geometry/ribs.scad
// OpenBulkhead 1.0.1
//
// Support-conscious asymmetric ribs:
//
//   outside edge                USB / bracket center
//       |                              |
//       |________ plate datum Z=0 _____|
//       | \
//       |  \   inward sloping face
//       |___\
//
// Each outside face remains vertical. Only the face toward the USB
// opening slopes inward. The ribs retain tapered longitudinal ends.
//

module ob_left_rib_station(x_position, station_height)
{
    station_width = 0.20;

    y_outer = body_y_center - bracket_width / 2;
    y_inner = y_outer + rib_width;

    // A short flat at the outside edge preserves a strong vertical wall.
    flat_width = min(rib_outer_flat_width, rib_width);

    y_bottom_inner = y_outer + flat_width;
    z_bottom = -station_height;

    polyhedron(
        points = [
            // X-min section
            [x_position - station_width / 2, y_outer,        0],
            [x_position - station_width / 2, y_inner,        0],
            [x_position - station_width / 2, y_bottom_inner, z_bottom],
            [x_position - station_width / 2, y_outer,        z_bottom],

            // X-max section
            [x_position + station_width / 2, y_outer,        0],
            [x_position + station_width / 2, y_inner,        0],
            [x_position + station_width / 2, y_bottom_inner, z_bottom],
            [x_position + station_width / 2, y_outer,        z_bottom]
        ],
        faces = [
            [0, 3, 2, 1],
            [4, 5, 6, 7],
            [0, 1, 5, 4],
            [1, 2, 6, 5],
            [2, 3, 7, 6],
            [3, 0, 4, 7]
        ],
        convexity = 10
    );
}

module ob_left_support_free_rib()
{
    rib_start_x = body_bottom_x + rib_bottom_offset;
    rib_end_x   = body_top_x - rib_top_offset;
    rib_length  = rib_end_x - rib_start_x;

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
            ob_left_rib_station(x1, h1);
            ob_left_rib_station(x2, h2);
        }
    }
}

module ob_reinforcement_ribs()
{
    // Left rib: vertical outside wall, slope toward positive Y.
    ob_left_support_free_rib();

    // Right rib: mirrored around the bracket centerline so its slope
    // points toward negative Y and therefore toward the USB opening.
    translate([0, body_y_center, 0])
        mirror([0, 1, 0])
            translate([0, -body_y_center, 0])
                ob_left_support_free_rib();
}

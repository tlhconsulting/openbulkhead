//
// OpenBulkhead
//
// Copyright (c) 2026 Tony Howard
//
// Licensed under the MIT License.
// See LICENSE in the project root for license information.
//

//
// OpenBulkhead configuration
// Release: 1.0.0
//

$fn = 50;

//------------------------------------------------------
// View controls
//------------------------------------------------------
show_part         = "assembled"; // assembled, plate, flange, ribs, debug
show_dimensions   = false;
show_debug_datums = false;
validate_model    = true;

//------------------------------------------------------
// Main plate
//------------------------------------------------------
bracket_length = 120.02;
bracket_width  = 18.5;

body_thickness_top    = 2.5;
body_thickness_bottom = 1.5;

taper_length = 15;
taper_steps  = 16;

top_tab_length = 8;
body_y_center = -0.25;

//------------------------------------------------------
// Bent top flange
//------------------------------------------------------
flange_thickness = 3.5;
bend_height      = 11;

//------------------------------------------------------
// Reinforcement ribs
//------------------------------------------------------
rib_width         = 2;
rib_height        = 2;
rib_top_offset    = 1;
rib_bottom_offset = 12;
rib_end_taper     = 6;
rib_outer_flat_width = 0.60; // flat portion at each outside edge
rib_profile_steps = 24;

//------------------------------------------------------
// USB 3.0 cutout
//------------------------------------------------------
usb_offset = 0;

usb_opening_width  = 14.4;
usb_opening_height = 7.8;
usb_hole_spacing   = 28.3;
usb_screw_diameter = 3.2;

//------------------------------------------------------
// Existing mounting parameter
//------------------------------------------------------
mount_hole_diameter = 4.75;

//------------------------------------------------------
// Debug
//------------------------------------------------------
debug_axis_length     = 25;
debug_axis_diameter   = 0.35;
debug_plane_thickness = 0.15;

dimension_thickness = 0.35;
dimension_height    = 0.35;

//------------------------------------------------------
// Derived dimensions
//------------------------------------------------------
body_length = bracket_length - top_tab_length;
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
plate_top_z    = body_thickness_top;

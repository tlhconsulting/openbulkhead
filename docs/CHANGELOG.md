# Changelog

## 1.0.3

- Corrected the main plate taper end.
- Minimum thickness is now at `body_bottom_x`.
- Full 2.5 mm thickness is reached after `taper_length`.
- The USB and flange end remains fully thick.
- The flat Z = 0 bottom datum is unchanged.
- The asymmetric inward-facing ribs are unchanged.

## 1.0.2

- Moved the main plate thickness taper to the opposite longitudinal end.
- Kept the main plate bottom perfectly flat at Z = 0.
- Added `ob_plate_thickness_at(x)` as the single taper definition.
- Added validation for thickness at both longitudinal ends.
- Preserved the corrected asymmetric inward-facing ribs from 1.0.1.

## 1.0.1

- Corrected the parser error in `geometry/ribs.scad`.
- Replaced the invalid conditional expression with valid OpenSCAD geometry.
- Added mirrored asymmetric rib solids.
- Kept each outside rib wall vertical.
- Sloped only the rib face directed toward the USB opening.
- Preserved longitudinally tapered rib ends.
- Added `rib_outer_flat_width` to `config.scad`.
- Updated the primary source filename and documentation to 1.0.1.

## 1.0.0

- Established the OpenBulkhead gold-master release.
- Preserved the product-owner-approved Version 9.1 geometry.
- Adopted Z = 0 as the flat-bottom master datum.
- Preserved the top-only smooth thickness taper.
- Preserved tapered reinforcement ribs on the flat bottom.
- Split geometry, connector, debug, dimension, and validation logic into modules.

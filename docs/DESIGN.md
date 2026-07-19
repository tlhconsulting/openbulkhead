# Design Notes

## Gold-master decisions

1. The full-height PCI overall length is 120.02 mm.
2. The main plate uses a flat bottom datum at Z = 0.
3. The lower end transitions from 1.5 mm to 2.5 mm using a smooth raised-cosine top taper.
4. The bottom surface does not move through the taper.
5. Two rectangular reinforcement ribs attach to the flat bottom face.
6. Rib ends taper cleanly without cylindrical fillet artifacts.
7. The USB 3.0 connector cutout is independent from the bracket geometry.

## Module boundaries

- `plate.scad` — plate and top-surface taper
- `flange.scad` — bent upper mounting flange
- `ribs.scad` — bottom-datum reinforcement ribs
- `usb3.scad` — connector cutout
- `debug.scad` — datum and axis overlays
- `dimensions.scad` — optional dimension overlays
- `validation.scad` — console output and assertions

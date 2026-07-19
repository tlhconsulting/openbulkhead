<p align="center">
  <img src="docs/images/openbulkhead-banner.svg" alt="OpenBulkhead banner" width="100%">
</p>

# OpenBulkhead

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Release](https://img.shields.io/badge/release-v1.0.0-blue.svg)](release/RELEASE_NOTES.md)
[![OpenSCAD](https://img.shields.io/badge/OpenSCAD-parametric-green.svg)](https://openscad.org/)

**OpenBulkhead** is an open-source parametric framework for creating full-height PCI bulkhead brackets in OpenSCAD.

Created by **Tony Howard** and released under the **MIT License**.

## Version 1.0.0

The first public release provides a validated USB 3.0 reference bracket with:

- Standard full-height PCI bracket geometry
- A perfectly flat `Z = 0` bottom datum
- A top-only thickness transition from 1.5 mm to 2.5 mm
- Full thickness through the USB and mounting-flange region
- Support-friendly asymmetric reinforcement ribs
- A modular USB 3.0 connector cutout
- Validation and debug modes
- Parametric dimensions in one configuration file

## Quick start

1. Install OpenSCAD.
2. Open `src/ob-pci-fullheight-usb3-v1.0.0.scad`.
3. Press **F5** to preview.
4. Press **F6** to render.
5. Export the model as STL.

The main configuration values are in `src/config.scad`.

## Repository structure

```text
src/          Core OpenSCAD source
examples/     Ready-to-open examples
test/         Model validation
docs/         Design and printing documentation
scripts/      Local release and validation helpers
release/      Public release notes and checksums
```

## Printing

See [`docs/PRINTING.md`](docs/PRINTING.md). The model is designed to print with its flat datum surface on the build plate and to minimize support material.

## Contributing

Contributions are welcome. Read [`CONTRIBUTING.md`](CONTRIBUTING.md) before submitting a pull request.

## Attribution and license

Copyright © 2026 Tony Howard.

OpenBulkhead is available under the [MIT License](LICENSE). You may use, modify, distribute, and sell copies or derivative works provided the copyright and license notice are retained.

## Citation

GitHub can generate a citation from [`CITATION.cff`](CITATION.cff).

## Acknowledgements

OpenBulkhead is built with OpenSCAD and is inspired by the open-source hardware, maker, and homelab communities.

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODEL="$ROOT/src/ob-pci-fullheight-usb3-v1.0.0.scad"
OUTPUT="$ROOT/build/openbulkhead-usb3-v1.0.0.stl"

command -v openscad >/dev/null 2>&1 || {
  echo "OpenSCAD CLI was not found." >&2
  exit 1
}

mkdir -p "$ROOT/build"
openscad -o "$OUTPUT" "$MODEL"
test -s "$OUTPUT"
echo "Validated: $OUTPUT"

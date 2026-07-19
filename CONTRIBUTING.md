# Contributing to OpenBulkhead

Thank you for helping improve OpenBulkhead.

## Ground rules

- Preserve the reference PCI geometry unless a dimensional correction is documented.
- Keep connector implementations modular.
- Keep derived dimensions centralized and parameterized.
- Maintain the flat `Z = 0` bottom datum.
- Avoid duplicated geometry calculations.
- Update documentation and tests with functional changes.
- Use clear commit messages and one logical change per pull request.

## Validation

Before opening a pull request:

1. Open the affected model in OpenSCAD.
2. Confirm F5 preview succeeds.
3. Confirm F6 render succeeds.
4. Confirm STL export succeeds.
5. Run `scripts/validate.ps1` or `scripts/validate.sh` when OpenSCAD CLI is installed.

By contributing, you agree that your contribution will be licensed under the MIT License.

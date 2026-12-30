# Kitchenfinity — Agent Guidelines

## Goal
Build an open-source collection of parametric, 3D-printable, Gridfinity-compatible kitchen organizers using OpenSCAD.

## Architecture
- `models/`: one `.scad` file per utensil, container, or organizational function.
- `lib/`: shared Gridfinity geometry, constants, and reusable helpers.
- `drawer.scad`: configurable drawer dimensions and composition of individual models.

## Modelling conventions
- Each model must be independently previewable and printable, and expose a named module for reuse via `use <...>`.
- Keep dimensions and fit tolerances configurable through module parameters with sensible defaults.
- Use millimetres, a 42 mm Gridfinity pitch, and 7 mm height increments where applicable.
- Use a consistent origin: lower-left corner of the nominal grid footprint at Z=0; positive X/Y extend into the footprint.
- Reuse shared Gridfinity geometry rather than duplicating it.
- Document required grid footprint, overall height, and supported product references (including IKEA article numbers when known).
- Prioritize easy printing, minimal material, finger access, and support-free geometry where practical.

## Drawer composition
- Define usable drawer width, depth, and height as parameters.
- Import model modules with `use`; position them by grid coordinates and rotation.
- Keep layout and placement logic separate from individual model geometry.
- Account for model and utensil envelopes, overlaps, and drawer closing clearance.

## Contributions
- Keep editable `.scad` sources as the source of truth; STL/3MF exports are optional derivatives.
- Use descriptive snake_case filenames and module names.
- Record measurement assumptions and distinguish untested models from physically validated ones.
- Render and check changed models when tooling is available; report any checks not performed.
- Keep dependencies minimal and respect upstream licenses.

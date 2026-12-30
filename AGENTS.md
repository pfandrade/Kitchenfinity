# Kitchenfinity

Build parametric, Gridfinity-compatible kitchen organizers in OpenSCAD. Keep editable `.scad` files as the source of truth.

**Do not export anything unless the user explicitly requests it.** This includes STL, 3MF, images and temporary exports for verification.

## Models

Import `use <../lib/gridfinity_base.scad>` from models. Use `gridfinity_base(columns, rows)`, `gridfinity_pitch()` and `gridfinity_base_height()`. Keep Kitchenfinity changes outside `lib/vendor/`.

- Create one `models/<name>.scad` per utensil, container or function. Use the same descriptive `snake_case` name for the public module. Call it once at file scope for standalone preview and printing.
- Make the module work when imported with `use <...>`. Put item dimensions and fit clearances in separate parameters with useful defaults. Avoid dependencies on caller variables.
- Share Gridfinity geometry and constants in `lib/`. Use millimetres, a 42 mm XY pitch and 7 mm height increments where applicable. Keep dependencies minimal and preserve upstream licences and attribution.
- Set the origin at the lower-left corner of the nominal footprint at Z = 0. Extend into positive X and Y. Document any loaded overhangs.
- Record the item reference (including IKEA article number when known), measurements, estimates, footprint in cells, printed height and loaded height. Prefer easy removal, low material use and support-free printing.

## Drawer layout

- Keep usable width, depth, height and grid offset in `drawer.scad`. Import holders with `use`. Keep placement out of model files.
- Place by zero-based column and row from the grid’s lower left. For quarter turns, compensate for rotation so the requested cell remains the lower-left corner of the rotated footprint.
- Check drawer bounds, neighbouring holders, loaded overhangs, finger access and closing clearance with the baseplate installed if applicable.

## Verification

- Preview and render changed models in OpenSCAD without exporting files. Check defaults and a representative parameter change. Inspect warnings, dimensions and printable geometry.
- Check imports and placement in the drawer or a temporary scene. Confirm each call produces one holder and try a rotated placement for rectangular footprints.
- Report checks performed and skipped. Distinguish rendered, printed and physically fit-tested designs. Update the README when models or setup steps become available.

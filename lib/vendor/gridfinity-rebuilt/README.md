# Gridfinity Rebuilt

Unmodified subset of [kennetek/gridfinity-rebuilt-openscad at 910e22d](https://github.com/kennetek/gridfinity-rebuilt-openscad/tree/910e22d8607fd7f5f51ad5e5cbc5287a76810bfd).

Kenneth Hodson’s code is distributed under the [MIT licence](LICENSE). Ryan A. Colyer’s bundled [threads.scad](src/external/threads-scad/threads.scad) carries its own CC0 notice.

To update, copy `src/core/base.scad`, `src/core/gridfinity-baseplate.scad` (Arthur Moore, MIT) and their transitive OpenSCAD dependencies from one upstream revision, preserving paths and licence notices. Update the revision above and render the [Kitchenfinity wrapper](../../gridfinity_base.scad) at 1 × 1 and 2 × 1 to check the origin, perimeter gap and deck height.

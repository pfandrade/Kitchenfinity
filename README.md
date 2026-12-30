# Kitchenfinity

Kitchenfinity is an open-source project for designing 3D-printable, Gridfinity-compatible kitchen drawer organizers in [OpenSCAD](https://openscad.org/). The first use cases are holders for IKEA utensils, salt jars and other short containers.

Each holder lives in its own file. You can adjust it to fit your item, preview it on its own and print it individually. A separate drawer file lets you arrange the holders together and check how much room you have before printing.

**Project status** — The shared holder base is ready to preview and render. Physical fit is untested. The holders and drawer layout are planned.

## Try the base

Open [lib/gridfinity_base.scad](lib/gridfinity_base.scad) in OpenSCAD to preview a 1 × 1 base. The feet sit in a Gridfinity baseplate and support a flat deck for your holder. The base has no magnet or screw holes.

To try a larger base, save this example beside the README and render it in OpenSCAD.

```scad
use <lib/gridfinity_base.scad>

gridfinity_base(columns = 2, rows = 1);
```

Use positive whole numbers for both dimensions. The origin is the lower-left corner of the nominal footprint at Z = 0. This example occupies two 42 mm cells and measures 83.5 × 41.5 × 7 mm, leaving 0.25 mm on each outer edge. Use `gridfinity_pitch()` for placement and `gridfinity_base_height()` for the top of the deck.

The required [Gridfinity Rebuilt](https://github.com/kennetek/gridfinity-rebuilt-openscad) sources are [included locally](lib/vendor/gridfinity-rebuilt/README.md). No separate library installation is needed.

## Plan your drawer

1. Measure the usable inside width and depth at the narrowest points. Measure the height available throughout the drawer’s travel, including any rails or lips it passes under.
2. Allow space for obstructions and installation clearance. Divide each remaining horizontal dimension by 42 mm and round down to count whole Gridfinity cells.
3. Check the height with the utensils or containers in place. Include the baseplate if you use one, and leave room to close the drawer.

For example, a 450 × 380 mm usable area fits a nominal 10 × 9 grid (420 × 378 mm). That leaves 30 mm across the width and only 2 mm in depth. Check the actual baseplate edges and fit before committing to nine rows.

## How the files fit together

| Path | Purpose |
| --- | --- |
| `models/` | One standalone OpenSCAD file per utensil, container or function |
| `lib/` | Shared Gridfinity base geometry, dimensions and helpers |
| `drawer.scad` | Usable drawer dimensions, grid origin, holder positions and rotations |

For example, a future `models/salt_jar_holder.scad` would define a module named `salt_jar_holder` and call it once with its defaults. Opening the file directly would show one printable holder. In `drawer.scad`, OpenSCAD’s `use` imports the module without running that default call.

```scad
// Illustrative layout for two 2 × 2 holders, with the grid starting at (0, 0).
use <lib/gridfinity_base.scad>
use <models/salt_jar_holder.scad>

pitch = gridfinity_pitch();
salt_jar_holder(jar_diameter = 65);
translate([2 * pitch, 0, 0]) salt_jar_holder(jar_diameter = 70);
```

The second holder starts two columns to the right of the first. Both jars must fit inside their respective footprints with space for walls and clearance. Render and export each holder from its own file.

## Contribute the first holder

Start with a real item. Include its name and IKEA article number if known, a sketch or photo with dimensions, and how you want to pick it up. For a jar, measure the widest part that enters the holder, the lid diameter and the total height. For a utensil, include the handle, head and any overhang beyond the supports.

Keep measured dimensions separate from extra space added for fit. Document the grid footprint, printed height, loaded height and any estimates. Say whether you have previewed, rendered, printed or tested the design with the item in a drawer. A small test print of the contact area can help tune the fit before printing the whole holder.

See [AGENTS.md](AGENTS.md) for modelling and validation conventions.

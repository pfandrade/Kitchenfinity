# Kitchenfinity

Kitchenfinity is an open-source project for designing 3D-printable, Gridfinity-compatible kitchen drawer organizers in [OpenSCAD](https://openscad.org/). The first use cases are holders for IKEA utensils, salt jars and other short containers.

Each holder lives in its own file. You can adjust it to fit your item, preview it on its own and print it individually. A separate drawer file lets you arrange the holders together and check how much room you have before printing.

**Project status** — The baseplate tiles and shared holder base have been rendered. Physical fit is untested. Individual utensil holders are planned.

## Try the base

Open [lib/gridfinity_base.scad](lib/gridfinity_base.scad) in OpenSCAD to preview a 1 × 1 base. The feet sit in a Gridfinity baseplate and support a flat deck for your holder. The base has no magnet or screw holes.

To try a larger base, save this example beside the README and render it in OpenSCAD.

```scad
use <lib/gridfinity_base.scad>

gridfinity_base(columns = 2, rows = 1);
```

Use positive whole numbers for both dimensions. The origin is the lower-left corner of the nominal footprint at Z = 0. This example occupies two 42 mm cells and measures 83.5 × 41.5 × 7 mm, leaving 0.25 mm on each outer edge. Use `gridfinity_pitch()` for placement and `gridfinity_base_height()` for the top of the deck.

The required [Gridfinity Rebuilt](https://github.com/kennetek/gridfinity-rebuilt-openscad) sources are [included locally](lib/vendor/gridfinity-rebuilt/README.md). No separate library installation is needed.

## Print the drawer grid

[drawer.scad](drawer.scad) assumes an unobstructed 883 × 475 × 70 mm interior and a Bambu Lab A1 mini with a 180 × 180 mm bed. The 21 × 11 grid (882 × 462 mm) sits against the front with 0.5 mm on each side. Check the narrowest drawer width and test one assembled row before printing the rest. The six tile widths have just 1 mm of total tolerance.

Open the drawer with `tile_index = -1` to inspect the layout. Select an index to isolate one tile. Indices run left to right from the front row. The open-bottom tiles butt together without connectors.

| Tile indices | Cells | Size in mm | Copies | Placement |
| --- | --- | --- | --- | --- |
| 0–4, 6–10 | 4 × 4 | 168 × 168 × 5 | 10 | Front and middle |
| 5, 11 | 1 × 4 | 42 × 168 × 5 | 2 | Right ends |
| 12–16 | 4 × 3 | 168 × 126 × 5 | 5 | Back |
| 17 | 1 × 3 | 42 × 126 × 5 | 1 | Back right |

The 13 mm rear gap takes six [ribbed spacers](models/drawer_spacer.scad), five 168 mm wide and one 42 mm wide (`columns = 1`). Each is 5 mm high and 12.5 mm deep, leaving an estimated 0.5 mm fitting allowance at the back. Adjust `back_clearance` in the layout to tune it. No front or side spacers are needed.

The split adapts to the bed size and reserves 3 mm per edge. Each 168 mm tile leaves 6 mm per side when centred. Check any brim or other slicer additions. For another drawer, edit the usable dimensions and check the new tile count and sizes in the OpenSCAD console.

The holder feet nest in the 5 mm plate. Allow about 0.25 mm beneath the feet and 2 mm above the loaded item for closing clearance. Aim for a loaded height of 67 mm or less from the bottom of the feet. Verify the actual clearance throughout the drawer’s travel.

## How the files fit together

| Path | Purpose |
| --- | --- |
| `models/` | One standalone OpenSCAD file per utensil, container or function |
| `lib/` | Shared Gridfinity base geometry, dimensions and helpers |
| `drawer.scad` | Usable drawer dimensions, grid origin, holder positions and rotations |

To try a placement, uncomment the example in the assembly block of `drawer.scad`:

```scad
place(0, 0, 2, 1, 7, 90) gridfinity_base(2, 1);
```

The arguments are zero-based column and row, unrotated width and depth in cells, loaded height in mm and counterclockwise rotation in degrees. This example occupies the first two cells of the leftmost column. The helper checks bounds and height. Check neighbouring items and finger access visually.

## Contribute the first holder

Start with a real item. Include its name and IKEA article number if known, a sketch or photo with dimensions, and how you want to pick it up. For a jar, measure the widest part that enters the holder, the lid diameter and the total height. For a utensil, include the handle, head and any overhang beyond the supports.

Keep measured dimensions separate from extra space added for fit. Document the grid footprint, printed height, loaded height and any estimates. Say whether you have previewed, rendered, printed or tested the design with the item in a drawer. A small test print of the contact area can help tune the fit before printing the whole holder.

See [AGENTS.md](AGENTS.md) for modelling and validation conventions.

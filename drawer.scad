use <lib/gridfinity_base.scad>
use <models/baseplate_tile.scad>
use <models/drawer_spacer.scad>

// Usable interior in mm, X across, Y front to back, Z above the floor.
drawer_width = 883;
drawer_depth = 475;
drawer_height = 70;
bed_width = 180;
bed_depth = 180;
bed_margin = 3; // Reserved on each edge, in mm.
grid_shift = [0, 0]; // Relative to front-aligned, horizontally centred placement.
back_clearance = 0.5; // Estimated fitting allowance, mm.
closing_clearance = 2; // Estimated, verify with the loaded drawer.

// -1 shows the assembly. Select a zero-based tile to export it at the origin.
tile_index = -1;

pitch = gridfinity_pitch();
interior = [drawer_width, drawer_depth];
cells = [for (length = interior) floor(length / pitch)];
offset_xy = [(drawer_width - cells.x * pitch) / 2, 0] + grid_shift;
back_gap = drawer_depth - offset_xy.y - cells.y * pitch;
assert(back_clearance >= 0);
capacity = [for (length = [bed_width, bed_depth])
    floor((length - 2 * bed_margin) / pitch)];
assert(bed_margin >= 0 && min(capacity) >= 1 && min(cells) >= 1);
assert(min(offset_xy) >= 0 && min(interior - offset_xy - cells * pitch) >= 0,
       "Grid extends beyond drawer");
tiles_x = ceil(cells.x / capacity.x);
tiles_y = ceil(cells.y / capacity.y);
assert(tile_index >= -1 && tile_index < tiles_x * tiles_y && floor(tile_index) == tile_index);

module tile(i) {
    x = (i % tiles_x) * capacity.x;
    y = floor(i / tiles_x) * capacity.y;
    w = min(capacity.x, cells.x - x);
    d = min(capacity.y, cells.y - y);
    if (tile_index == -1)
        color(i % 2 ? "CadetBlue" : "LightSteelBlue")
            translate([x * pitch, y * pitch, 0]) render() baseplate_tile(w, d);
    else {
        echo(tile_cells = [w, d], print_mm = [w * pitch, d * pitch]);
        baseplate_tile(w, d);
    }
}

// Loaded height is measured from the bottom of the feet, including the item.
// The 4.75 mm foot profile nests in the 5 mm open plate.
module place(column, row, columns, rows, loaded_height, turn = 0) {
    assert(turn == 0 || turn == 90 || turn == 180 || turn == 270);
    size = turn % 180 == 0 ? [columns, rows] : [rows, columns];
    assert(column >= 0 && row >= 0 && column + size.x <= cells.x && row + size.y <= cells.y);
    seat = 0.25 + 0.01; // Separate touching faces in the preview.
    assert(loaded_height + seat + closing_clearance <= drawer_height, "Too tall to close");
    dx = turn == 90 || turn == 180 ? size.x : 0;
    dy = turn == 180 || turn == 270 ? size.y : 0;
    translate([(column + dx) * pitch, (row + dy) * pitch, seat])
        rotate([0, 0, turn]) children();
}

if (tile_index == -1) {
    echo(grid = cells, offset_mm = offset_xy, tile_count = tiles_x * tiles_y);
    // Preview-only floor and closing plane.
    %translate([0, 0, -1]) cube([drawer_width, drawer_depth, 1]);
    %translate([0, 0, drawer_height]) cube([drawer_width, drawer_depth, 0.1]);
    translate([offset_xy.x, offset_xy.y, 0]) {
        for (i = [0:tiles_x * tiles_y - 1]) tile(i);
        if (back_gap > back_clearance) {
            echo(back_spacers = tiles_x, depth_mm = back_gap - back_clearance);
            for (i = [0:tiles_x - 1]) {
                x = i * capacity.x;
                color("Goldenrod") translate([x * pitch, cells.y * pitch, 0])
                    drawer_spacer(min(capacity.x, cells.x - x), back_gap, back_clearance);
            }
        }
        // Add holders here, e.g. place(0, 0, 2, 1, 7, 90) gridfinity_base(2, 1);
    }
} else tile(tile_index);

// Open-bottom Gridfinity plate. Default 4 x 4 cells, 168 x 168 x 5 mm.
// No hardware or connectors. Physical fit untested.
use <../lib/gridfinity_base.scad>
use <../lib/vendor/gridfinity-rebuilt/src/core/gridfinity-baseplate.scad>

module baseplate_tile(columns = 4, rows = 4) {
    for (n = [columns, rows])
        assert(is_num(n) && n > 0 && floor(n) == n, "Expected whole cells");

    pitch = gridfinity_pitch();
    height = 5;
    // Extend cutters below the plate while keeping the seating lip at Z = 5.
    overlap = 0.02;
    difference() {
        cube([columns * pitch, rows * pitch, height]);
        for (x = [0:columns-1], y = [0:rows-1])
            translate([(x + 0.5) * pitch, (y + 0.5) * pitch, -overlap])
                baseplate_cutter([pitch, pitch], height + overlap, $fn = 48);
    }
}

baseplate_tile();

// Gridfinity feet and a flat deck for one holder. All dimensions in mm.
include <vendor/gridfinity-rebuilt/src/core/standard.scad>
use <vendor/gridfinity-rebuilt/src/core/base.scad>

function gridfinity_pitch() = GRID_DIMENSIONS_MM.x;
function gridfinity_base_height() = BASE_HEIGHT;

module gridfinity_base(columns = 1, rows = 1) {
    for (n = [columns, rows])
        assert(is_num(n) && n > 0 && floor(n) == n,
               "columns and rows must be positive integers");

    // Upstream centres the base. Keep the perimeter gap inside the nominal cells.
    translate([columns, rows, 0] * (gridfinity_pitch() / 2))
        gridfinityBase(grid_size = [columns, rows], $fa = 6, $fs = 0.3);
}

gridfinity_base();

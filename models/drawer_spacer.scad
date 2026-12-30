// Rear strip, 4 cells wide by default, 168 x 12.5 x 5 mm. Fit untested.
use <../lib/gridfinity_base.scad>

module drawer_spacer(columns = 4, gap = 13, clearance = 0.5, height = 5) {
    assert(columns >= 1 && floor(columns) == columns);
    assert(clearance >= 0 && gap > clearance && height > 0);
    width = columns * gridfinity_pitch();
    depth = gap - clearance;
    wall = 1.6;
    // Open frames with one cross rib per cell boundary. Keep narrow strips solid.
    difference() {
        cube([width, depth, height]);
        if (depth > 2 * wall)
            for (i = [0:columns - 1])
                translate([wall + i * (width - wall) / columns, wall, -0.1])
                    cube([(width - wall) / columns - wall, depth - 2 * wall, height + 0.2]);
    }
}

drawer_spacer();

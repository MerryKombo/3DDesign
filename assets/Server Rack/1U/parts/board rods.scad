// Puts a bracket on the mount for two 15 mm rods. In a file of its own: the rod mount brings its variables with it
include <../../../Mobile Studio/15mm rod mount/rod mount.scad>
use <rod mount.scad>

// span: [x, y] between the outer holes. height: of the bracket above the mount
module on_rods(span, linkThickness, height) {
    translate([0, 0, bar_z]) rotate([0, 0, 90]) difference() {
        rod_module();
        cube([bar_x, rod_spread - (rod_d + linkThickness), bar_x / 2], center = true);
    }
    translate([(- bar_y + span.x) / 2 - 17, - (bar_x + span.y) / 2 + 7, bar_z + height]) children();
}

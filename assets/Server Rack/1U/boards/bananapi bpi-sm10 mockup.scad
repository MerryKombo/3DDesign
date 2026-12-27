// Kept apart from the bracket: BOSL2 replaces cube(), which then fails in files that "use" this module
include <bananapi bpi-sm10 dimensions.scad>

bananapi_bpi_sm10_mockup();

// Rough volume of the board, to check clearances. Origin: board corner, DC jack side, ports edge (y = 0),
// under the board. Positions and heights are read on the NVIDIA figures.
module bananapi_bpi_sm10_mockup() {
    top = size.z;
    color("#1B3A2B") difference() {
        cube(size);
        for (foot = feet) translate([holesOffset.x + foot.x, holesOffset.y + foot.y, - 1])
            cylinder(d = holeSize, h = size.z + 2, $fn = 40);
    }
    // [x, width, depth, height]: DC jack, DisplayPort, 2 x dual USB, Ethernet, USB-C
    color("silver") for (port = [[1.3, 9.4, 14.6, 10.9], [14.1, 17.2, 14.5, 7], [35.4, 14.1, 18.5, 16.7],
            [52.3, 14.1, 18.5, 16.7], [68.6, 16.2, 21.5, 13.5], [87.3, 8.9, 10.5, 3.5]])
        translate([port[0], - portsOverhang, top]) cube([port[1], port[2], port[3]]);
    // 40-pin header
    color("#222222") translate([93.2, 20.8, top]) cube([5.2, 50.8, 8.9]);
    // Module socket, then heatsink and fan
    color("#333333") translate([11, 28.3, top]) cube([74, 12, 9]);
    color("#444444") translate([19.3, 39.1, top + 9]) cube([58.2, 39.2, height[0] - 9]);
    color("#111111") translate([48.4, 58.7, top + height[0] - 0.5]) cylinder(d = 37, h = 0.6, $fn = 60);
    // M.2 slots and drives
    color("#225577") translate([10, 21, - height[1]]) cube([80, 46, height[1]]);
}

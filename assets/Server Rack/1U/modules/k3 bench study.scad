// Design study, not made to be printed yet: a 19 inch bench for one Banana Pi BPI-SM10 (SpacemiT K3), with
// one mains inlet, a DUTLink board (switches the power of the K3 and reads its console), the Raspberry Pi 3B+
// that drives it, and the power supply.
//
// Where the dimensions come from (NOTHING IS MEASURED on the real parts):
// - K3: see "bananapi bpi-sm10 dimensions.scad"
// - DUTLink: outline and holes read in dutlink.kicad_pcb (github.com/jumpstarter-dev/dutlink-board). It is a
//   Mini-ITX board that has the 86 x 58 mm holes of the K3 carrier, so the K3 can stand on it.
//   The heights of its parts are not in that file: dutlinkPartsHeight is a guess
// - Raspberry Pi 3 and mains inlets with a fuse, and a switch in 2U: NopSCADlib
// - Power supply: Mean Well RD-65A datasheet (129 x 98 x 38 mm, 5 V 6 A and 12 V 3 A). The one of the shelf is a
//   guess of a common open frame size
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/pcbs.scad>
include <NopSCADlib/vitamins/iecs.scad>
include <../boards/bananapi bpi-sm10 dimensions.scad>
use <../boards/bananapi bpi-sm10 mockup.scad>

// "1U": everything flat. "2U": the K3 stands on the DUTLink. "2U shelf": same on a bought steel shelf
variant = "2U"; // ["1U", "2U", "2U shelf"]
showRoom = false; // shows the room kept free for the cables

shelf = variant == "2U shelf";
rackUnits = variant == "1U" ? 1 : 2;
stacked = rackUnits == 2;

bodyWidth = 440;
panelWidth = 482.6;
panelHeight = rackUnits * 44.45 - 0.79;
wall = shelf ? 1.5 : 3;
floorThickness = shelf ? 1.5 : 3;
depth = shelf ? 310 : 250;

k3 = [size.x, size.y];
dutlink = [170, 170, 1.6];
dutlinkHoles = [[6.35, 10.16], [163.83, 33.02], [6.35, 165.1], [163.83, 165.1]];
dutlinkK3Hole = [42.18, 60.86];
dutlinkPartsHeight = 16;
dutlinkStandoff = 6;
// 20 mm is too short: the parts under the K3 would touch the ones of the DUTLink
stackSpacer = 25;
pi = [85, 56, 17.5];
psu = shelf ? [115, 215, 50] : [98, 129, 38];
terminalCover = 25;
// The inlet with a switch stands on its side, with one screw above and one below: too high for 1U
inlet = stacked ? IEC_320_C14_switched_fused_inlet : IEC_fused_inlet;
// Width and height on the panel, with the screw lugs
inletSize = stacked ? [iec_flange_h(inlet), iec_width(inlet)] : [iec_width(inlet), iec_flange_h(inlet)];
inletCutout = stacked ? [iec_body_h(inlet), iec_body_w(inlet)] : [iec_body_w(inlet), iec_body_h(inlet)];
inletDepth = iec_spade_depth(inlet) + 5;

// Corners of the parts
psuAt = [wall + 5, 30, floorThickness + (shelf ? 6 : 1)];
dutlinkAt = [psuAt.x + psu.x + 8, 35, floorThickness + dutlinkStandoff];
k3At = stacked ?
    [dutlinkAt.x + dutlinkK3Hole.x - holesOffset.x, dutlinkAt.y + dutlinkK3Hole.y - holesOffset.y, dutlinkAt.z + dutlink.z + stackSpacer] :
    [dutlinkAt.x + dutlink.x + 10, 5, floorThickness + height[1] + 1];
piAt = stacked ? [dutlinkAt.x + dutlink.x + 12, 45, floorThickness + 5] : [k3At.x, 135, floorThickness + 5];
piSize = stacked ? [pi.y, pi.x, pi.z] : pi;
inletAt = [psuAt.x + psu.x / 2, depth, floorThickness + (panelHeight - floorThickness) / 2];

// [name, corner, size] of each part, and of the room its cables need. The K3 fills its box from its lowest part
parts = [
    ["power supply", psuAt, psu],
    ["terminal cover", [psuAt.x, psuAt.y + psu.y, psuAt.z], [psu.x, terminalCover, psu.z]],
    ["mains inlet", [inletAt.x - inletSize.x / 2, depth - inletDepth, inletAt.z - inletSize.y / 2],
        [inletSize.x, inletDepth, inletSize.y]],
    ["DUTLink", dutlinkAt, [dutlink.x, dutlink.y, dutlink.z + dutlinkPartsHeight]],
    ["DUTLink front cables", [dutlinkAt.x, dutlinkAt.y - 30, dutlinkAt.z], [dutlink.x, 30, 14]],
    ["DUTLink rear cables", [dutlinkAt.x, dutlinkAt.y + dutlink.y, dutlinkAt.z], [dutlink.x, 35, 14]],
    ["K3", [k3At.x, k3At.y - portsOverhang, k3At.z - height[1]], [size.x, size.y + portsOverhang, height[1] + size.z + height[0]]],
    ["K3 wires at the rear", [k3At.x, k3At.y + size.y, k3At.z], [size.x, 27, 12]],
    ["Raspberry Pi", piAt, piSize],
    ["Raspberry Pi cables", stacked ? [piAt.x, piAt.y - 40, piAt.z] : [piAt.x + piSize.x, piAt.y, piAt.z],
        stacked ? [piSize.x, 40, piSize.z] : [40, piSize.y, piSize.z]]
];

function overlap(a, b) = min([for (i = [0:2]) min(a[1][i] + a[2][i], b[1][i] + b[2][i]) - max(a[1][i], b[1][i])]);
function inside(p) = p[1].x >= wall && p[1].x + p[2].x <= bodyWidth - wall && p[1].y >= 0
    && p[1].y + p[2].y <= depth && p[1].z >= floorThickness && p[1].z + p[2].z <= panelHeight;

for (i = [0:len(parts) - 1]) {
    p = parts[i];
    echo(str(p[0], ": ", p[1], " to ", p[1] + p[2], ", free above ", panelHeight - p[1].z - p[2].z));
    assert(inside(p), str(p[0], " is outside the bench"));
    for (j = [i + 1:1:len(parts) - 1]) assert(overlap(p, parts[j]) <= 0.001, str(p[0], " touches ", parts[j][0]));
}

bench();

module bench() {
    enclosure();
    // The rack posts in front of the parts are the front panel, y = 0
    translate(psuAt) powerSupplyMockup();
    translate(inletAt) rotate([90, 0, 180]) rotate(stacked ? 90 : 0) iec(inlet);
    translate(dutlinkAt) dutlinkMockup();
    translate(k3At) bananapi_bpi_sm10_mockup();
    // USB and Ethernet to the front in 2U, to the side in 1U
    translate(piAt + [piSize.x / 2, piSize.y / 2, 0]) rotate(stacked ? -90 : 0) pcb(RPI3);
    if (stacked) for (h = feet) translate([k3At.x + holesOffset.x + h.x, k3At.y + holesOffset.y + h.y, dutlinkAt.z + dutlink.z])
        color("gold") cylinder(d = 5, h = stackSpacer, $fn = 6);
    if (showRoom) for (p = parts) if (search("cables", p[0]) && len(search(["b"], p[0])[0]) != 0)
        translate(p[1]) color("orange", 0.3) cube(p[2]);
}

module enclosure() {
    color(shelf ? "#8A8F94" : "#C9CED6") difference() {
        union() {
            cube([bodyWidth, depth, floorThickness]);
            for (x = [0, bodyWidth - wall]) translate([x, 0, 0]) cube([wall, depth, shelf ? 30 : panelHeight]);
            // Front panel with the rack ears, rear panel
            translate([(bodyWidth - panelWidth) / 2, - 3, 0]) cube([panelWidth, 3, panelHeight]);
            translate([0, depth - wall, 0]) cube([shelf ? psuAt.x + psu.x + 5 : bodyWidth, wall, panelHeight]);
        }
        for (x = [- 12.55, bodyWidth + 12.55], u = [0:rackUnits - 1], z = [6.35, 38.1])
            translate([x, 0, u * 44.45 + z - 0.4]) rotate([90, 0, 0]) cylinder(d = 6.5, h = 20, center = true, $fn = 30);
        // Openings: ports of the K3 and cables of the DUTLink, Pi, air in front of the power supply
        translate([dutlinkAt.x, - 10, floorThickness + 4]) cube([dutlink.x, 20, panelHeight - floorThickness - 9]);
        translate([(stacked ? piAt.x : k3At.x) - 2, - 10, floorThickness + 2]) cube([(stacked ? piSize.x : size.x) + 4, 20, stacked ? 25 : 24]);
        for (i = [0:9]) translate([psuAt.x + 4 + i * (psu.x - 8) / 9.5, - 10, floorThickness + 5]) cube([4, 20, panelHeight - 13]);
        translate([inletAt.x - inletCutout.x / 2, depth - 10, inletAt.z - inletCutout.y / 2]) cube([inletCutout.x, 20, inletCutout.y]);
        if (!shelf) translate([dutlinkAt.x, depth - 10, floorThickness + 5]) cube([bodyWidth - dutlinkAt.x - 12, 20, panelHeight - 14]);
    }
    for (h = dutlinkHoles) translate([dutlinkAt.x + h.x, dutlinkAt.y + h.y, floorThickness]) color("gold") cylinder(d = 7, h = dutlinkStandoff, $fn = 6);
    for (dx = [3.5, piSize.x - 3.5], dy = [stacked ? 23.5 : 3.5, piSize.y - 3.5])
        translate([piAt.x + (stacked ? dx : min(dx, 61.5)), piAt.y + dy, floorThickness]) color("gold") cylinder(d = 5, h = 5, $fn = 6);
}

module powerSupplyMockup() {
    color("#B8BCC2") cube(psu);
    color("#333333") for (i = [0:7], j = [0:5]) translate([12 + i * (psu.x - 24) / 7, 15 + j * (psu.y - 30) / 5, psu.z]) cylinder(d = 5, h = 0.3, $fn = 20);
    // Cover over the live terminals
    color("#D9822B") translate([0, psu.y, 0]) cube([psu.x, terminalCover, psu.z]);
}

module dutlinkMockup() {
    color("#2A5CAA") difference() {
        cube(dutlink);
        for (h = dutlinkHoles) translate([h.x, h.y, - 1]) cylinder(d = 4.3, h = 5, $fn = 30);
    }
    // Connectors, positions from the KiCad file: [centre, size]
    color("silver") for (c = [[[48.2, 10.6], [14, 18, 7]], [[64.6, 4], [9, 8, 3.3]], [[127.2, 4], [9, 8, 3.3]], [[21.5, 139.3], [14, 18, 7]], [[49.1, 163], [9, 8, 3.3]]])
        translate([c[0].x - c[1].x / 2, max(0, min(c[0].y - c[1].y / 2, 170 - c[1].y)), dutlink.z]) cube(c[1]);
    color("#222222") for (c = [[[82.1, 7], [9, 14, 11]], [[34.2, 150], [9, 14, 11]], [[162.5, 65.8], [5, 13, 9]], [[160.3, 139.7], [5, 15, 9]], [[119.1, 20.3], [5, 8, 9]]])
        translate([c[0].x - c[1].x / 2, c[0].y - c[1].y / 2, dutlink.z]) cube(c[1]);
}

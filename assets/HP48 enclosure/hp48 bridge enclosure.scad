// Case for the HP-48 Ethernet bridge, rev B: a 78 x 66 mm board with a WT32-ETH01 module on sockets.
//
// Coordinates are those of the board: x as in KiCad, y = 66 - KiCad y, z = 0 at the bottom of the board. The network
// jack is at the front (y = 0), USB on the left, the two cables to the calculator on the right.
//
// NOT MEASURED on a real board, NOT PRINTED. Where a number comes from:
//   [board]  the KiCad file of rev B, with LED D2 where the board of 2026-12-28 has it (y = 30.5)
//   [model]  a 3D model of the part, for the module a third-party one
//   [sheet]  a drawing or data sheet
//   [chosen] our choice
include <../Server Rack/1U/parts/insert dimensions.scad>

/* [What to show] */
part = "assembly"; // ["assembly", "closed", "base", "lid", "cap", "check", "check screws"]
// Set it to true after the module has been measured: see "module" below
measured = false;

/* [Module: measure these with the module plugged in] */
// Top of the network jack above the bottom of the board, if the module sits as low as possible [model]
jackTop = 25.15;
// How much higher the module may sit: the plastic of its pins, about 2.5 mm, is not in the model. All heights between
// 0 and this one fit.
moduleLift = 2.5;
// How far the jack sticks out in front of the board [model]
jackOut = 4.8;

/* [Case] */
wall = 2.4;
// Air around the board
gap = 1;
// Air below the board: 1.8 of solder pins, and the room for the screw heads
under = 5.5;

/* [Hidden] */
$fn = 96;
eps = 0.01;

board = [78, 66, 1.6];                                          // [board]
holes = [for (x = [4, board.x - 4], y = [4, board.y - 4]) [x, y]]; // [board]
jackX = [15.93, 31.97];                                         // [model]
jackHeight = 13.5;                                              // [model]

rim = 11;         // where base and lid meet: below the jack, above USB and the serial connector [chosen]
jackAir = 0.63;   // beside the jack
roof = jackTop + moduleLift + 1.05;
corner = 3;
tongue = 2;       // the lid goes this far into the base
tongueGap = 0.15;
ledge = 1.5;      // the wall of the lid is this much thicker at the rim, to carry the tongue
ledgeHeight = 3;
bottom = - under - wall;
top = roof + wall;

// M3 x 10 with a cylinder head, from below, into a ruthex insert in a column of the lid
screwHole = 3.4;
screwLength = 10;
head = [5.5, 3];          // ISO 4762 [sheet]
headRecess = [6.2, 5.2];
standoff = 9;
column = 8;
columnGap = 0.1;          // so that a thicker board does not hold the lid open
layer = 0.2;              // the recess ends in two steps of one layer: it prints without support
insertHole = ruthexM3x5_7[3];
insertDepth = ruthexM3x5_7[1] + ruthexExtraDepth + 0.3;

// Cap over a screw head, and foot. The screws are on the ground of the board: with the calculator connected they must
// not touch the minus of its battery.
capFoot = [11, 1.5];
capStem = [5.9, 2];
capRibs = 6.4;            // over the three ribs: 0.2 more than the recess, NOT TESTED

// Pin holes and light holes in the lid: x, y, outside, hole, lower end
reset = [4.2, 25.5, 5, 2.2, 8];
boot = [4.2, 13.5, 5, 2.2, 8];
ledUsb = [7.65, 47.4, 5.5, 3.2, 5];     // D1 is at x = 7.95: moved away from the socket of the module
ledCalculator = [74.7, 30.5, 5.5, 3.2, 5];
tubes = [reset, boot, ledUsb, ledCalculator];

usbAt = [31.5, 13, - 0.8, 8];           // y, width, z, height: the body of a plug goes in
serialAt = [8.5, 12, 1, 7];
leadAt = [37.5, 5, rim - 4];            // y, width, z: the 4.5 V lead, open at the top

screwSeat = bottom + headRecess[1];
screwEnd = screwSeat + screwLength;
insertAt = board.z + columnGap;

assert(rim < jackTop - jackHeight, "The jack touches the front of the base");
assert(screwEnd - insertAt >= ruthexM3x5_7[1] - 0.2, "The screws do not fill the inserts");
assert(screwEnd < insertAt + insertDepth, "The screws are too long");
assert((column - insertHole) / 2 >= ruthexM3Wall, "Too little plastic around an insert");
assert(headRecess[1] - head[1] - capStem[1] >= 0.15, "The caps touch the screw heads");
assert(screwSeat < - 2, "Too little plastic between the screw heads and the board");
assert(jackOut >= gap + wall, "The jack ends inside the wall: a plug may not reach it");
assert(moduleLift >= 0, "moduleLift cannot be negative");
parts = ["assembly", "closed", "base", "lid", "cap", "check", "check screws", "none"];
assert(len([for (p = parts) if (p == part) p]) == 1, str("Unknown part: ", part));
// The assembly stays open to all: the gallery draws it, with the board in it. It is not for printing.
assert(measured || (part != "base" && part != "lid"), "DO NOT PRINT YET: measure the module first, see measured");

if (part == "base") translate([0, 0, - bottom]) base();
else if (part == "lid") translate([0, 0, top]) rotate([180, 0, 0]) lid();
else if (part == "cap") cap();
else if (part == "closed") assembly(0);
// These two must be empty. The ribs of the caps are not in them: they are meant to be pressed.
else if (part == "check") intersection() {
    union() { base(); lid(); }
    union() { boardBlocks(0); boardBlocks(moduleLift); }
}
else if (part == "check screws") {
    intersection() { union() { base(); lid(); } screws(); }
    intersection() { base(); lid(); }
    intersection() { caps(); screws(); }
}
else if (part != "none") assembly(22);

module at(points) for (p = points) translate([p.x, p.y, 0]) children();

// A block around the board, grown by a distance, between two heights
module around(grow, from, to) translate([- grow, - grow, from]) cube([board.x + 2 * grow, board.y + 2 * grow, to - from]);

module outside(from, to) translate([0, 0, from]) linear_extrude(to - from)
    translate([corner - gap - wall, corner - gap - wall]) offset(corner)
        square([board.x + 2 * (gap + wall - corner), board.y + 2 * (gap + wall - corner)]);

module base() difference() {
    union() {
        difference() {
            outside(bottom, rim);
            around(gap, - under, rim + 1);
        }
        at(holes) translate([0, 0, - under - 0.5]) cylinder(d = standoff, h = under + 0.5);
    }
    at(holes) {
        translate([0, 0, bottom - 1]) cylinder(d = screwHole, h = under + wall + 2);
        translate([0, 0, bottom - 1]) cylinder(d = headRecess[0], h = headRecess[1] + 1);
        // First layer over the recess: a slot. Second: a square. The round hole starts on top of them.
        translate([0, 0, screwSeat - eps]) linear_extrude(layer + eps) intersection() {
            circle(d = headRecess[0]);
            square([screwHole, headRecess[0]], center = true);
        }
        translate([- screwHole / 2, - screwHole / 2, screwSeat]) cube([screwHole, screwHole, 2 * layer]);
    }
    translate([- gap - wall - 1, usbAt[0], usbAt[2]]) cube([wall + 1.5, usbAt[1], usbAt[3]]);
    translate([board.x + gap - 0.5, serialAt[0], serialAt[2]]) cube([wall + 1.5, serialAt[1], serialAt[3]]);
    translate([board.x + gap - 0.5, leadAt[0], leadAt[2]]) cube([wall + 1.5, leadAt[1], 10]);
}

module lid() difference() {
    union() {
        difference() {
            outside(rim, top);
            around(gap, rim - 1, roof);
        }
        // Thicker wall at the rim, with a slope of 45 degrees: the lid prints on its roof
        difference() {
            around(gap + eps, rim, rim + ledgeHeight);
            around(gap - ledge, rim - 1, rim + ledgeHeight + 1);
            slope();
        }
        difference() {
            around(gap - tongueGap, rim - tongue, rim + 0.5);
            around(gap - ledge, rim - tongue - 1, rim + 1);
        }
        at(holes) translate([0, 0, insertAt]) cylinder(d = column, h = roof - insertAt + 0.5);
        for (t = tubes) translate([t.x, t.y, t[4]]) cylinder(d = t[2], h = roof - t[4] + 0.5);
    }
    at(holes) translate([0, 0, insertAt - 1]) cylinder(d = insertHole, h = insertDepth + 1);
    for (t = tubes) translate([t.x, t.y, t[4] - 1]) cylinder(d = t[3], h = top - t[4] + 2);
    // The jack, up to the roof so that no thin strip is left above it
    translate([jackX[0] - jackAir, - gap - wall - 1, rim - tongue - 1])
        cube([jackX[1] - jackX[0] + 2 * jackAir, wall + 1 + ledge + 1, roof - rim + tongue + 1]);
    translate([board.x + gap - ledge - 0.5, leadAt[0], rim - tongue - 1]) cube([ledge + 0.5, leadAt[1], tongue + 1]);
    // Air: over the module, over the regulator U2, and in the rear wall
    for (i = [0 : 5]) {
        translate([14 + 4 * i, 24, roof - 1]) cube([2, 24, wall + 2]);
        translate([14 + 4 * i, board.y + gap - 0.5, 14.5]) cube([2, wall + 1.5, 9.5]);
    }
    for (i = [0 : 2]) translate([64 + 4 * i, 35, roof - 1]) cube([2, 10, wall + 2]);
}

module slope() {
    inner = [board.x + 2 * (gap - ledge), board.y + 2 * (gap - ledge)];
    grown = [inner.x + 2 * (ledge + 2 * eps), inner.y + 2 * (ledge + 2 * eps)];
    translate([board.x / 2, board.y / 2, rim + ledgeHeight - ledge])
        linear_extrude(ledge + 2 * eps, scale = [grown.x / inner.x, grown.y / inner.y]) square(inner, center = true);
}

// Stands on its foot. Print it four times.
module cap() {
    cylinder(d = capFoot[0], h = capFoot[1]);
    cylinder(d = capStem[0], h = capFoot[1] + capStem[1]);
    for (a = [90, 210, 330]) rotate(a) translate([capRibs / 2 - 0.5, 0, 0]) cylinder(d = 1, h = capFoot[1] + capStem[1]);
}

module caps() at(holes) translate([0, 0, bottom - capFoot[1]]) cap();

module screws() at(holes) {
    translate([0, 0, screwSeat - head[1]]) cylinder(d = head[0], h = head[1]);
    translate([0, 0, screwSeat - eps]) cylinder(d = 3, h = screwLength + eps);
}

module block(x, y, z) translate([x[0], y[0], z[0]]) cube([x[1] - x[0], y[1] - y[0], z[1] - z[0]]);

// The parts of the board as blocks that touch or enclose them
module boardBlocks(lift) {
    on = board.z;
    color("green") difference() {
        translate([0, 0, eps]) cube([board.x, board.y, board.z - eps]);
        at(holes) translate([0, 0, - 1]) cylinder(d = 3.2, h = 4);
    }
    color("silver") {
        block(jackX, [- jackOut, 11.2], [jackTop - jackHeight + lift, jackTop + lift]);
        block([- 0.5, 8.92], [33.6, 42.4], [on, 4.9]);           // USB-C [board], height assumed
        block([69.85, 77.45], [9.55, 19.45], [on, 6.45]);        // J5, serial [model]
        block([62.95, 67.5], [31.05, 36.95], [on, 7.6]);         // J6, 4.5 V [model]
    }
    color("firebrick") {
        // Module [model]: 16.55 to 11.45 below the top of its jack, so it moves with jackTop
        block([11.45, 36.85], [4.6, 55.5], [jackTop - 16.55 + lift, jackTop - 11.45 + lift]);
        block([48.9, 65.1], [44.5, 57.5], [on, 13.5]);           // T1 [sheet]
    }
    color("dimgray") {
        block([11.18, 36.82], [14.68, 47.94], [on, 8.6]);        // sockets of the module, with the space between them
        block([45.78, 48.32], [10.53, 25.77], [on, 10.13]);      // J4, programming [model]
        block([65.69, 70.77], [24.23, 26.77], [on, 10.13]);      // J7, ammeter [model]
        for (y = [boot.y, reset.y]) block([1.2, 7.2], [y - 4.5, y + 4.5], [on, 5.9]);
    }
    color("lime") for (p = [[7.95, 47.4], [74.7, 30.5]]) translate([p.x - 0.7, p.y - 1.05, on]) cube([1.4, 2.1, 1.1]);
    // Solder pins: no more than 3 mm below the board, inside the rows of holes
    color("silver") block([9, 69], [9, 57], [- 3, eps]);
}

module assembly(open) {
    color("steelblue") base();
    color("darkorange") caps();
    boardBlocks(0);
    translate([0, 0, open]) color("wheat") lid();
}

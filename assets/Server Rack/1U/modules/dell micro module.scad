// 2U of the printed rack for three Dell OptiPlex 7060 Micro and their power bricks. See "dell micro module/README.md"
//
//      | Dell 3 | bricks |      four times the same compartment, each three slots wide
//      | Dell 1 | Dell 2 |
//
// Seen from the front: x to the right, y to the rear, z up.
include <BOSL2/std.scad> // needed by the ears
include <module-dimensions.scad>
use <ears.scad>

// "assembly", or a part to print: "compartment", "brick compartment", "left ear", "right ear", "latch"
part = "assembly";
// Set to true when the sizes marked "not measured" are the ones of your machines and bricks
measured = false;

/* [Machine, lying flat] */
// Dell: height 182, depth 178, width 36 mm, standing. Not measured
dell = [182, 178, 36];
// Rubber feet under the machine. Not measured, a guess
dellFeet = 2;

/* [Power brick] */
// Not measured, a guess: about the largest that fits three times
brick = [66, 150, 30];
bricks = 3;

/* [Compartment] */
play = 1;               // on each side of the machine, and behind it
floorThickness = 4;
guideThickness = 3;
guideHeight = 10;       // from the bottom of the compartment
floorMargin = 30;       // closed floor along the edges of the machine, for its feet
floorBar = 12;          // between the openings of the floor, also for straps around the bricks

unit = moduleHeight;    // 43.66 mm
rackUnit = 44.45;       // from the holes of one unit to those of the next: a panel is a little lower than that
width = moduleWidth * numberOfUnits / 2;
inside = width - 2 * wallThickness;
rodTube = threadedRodDiameter + 2 * surroundingDiameter;
length = dell.y + play + rodTube;
side = (inside - dell.x) / 2;           // free beside the machine
machineBottom = floorThickness + dellFeet;

// Front: bolts instead of a rod, because the machine cannot pass over a rod
boltHole = 5.4;
bolt = [22, unit / 2];                  // y, z

// Latches that keep the machine from sliding out
m3Hole = 3.4;
m3NutWidth = 5.7;
m3NutSlot = 2.8;
latchBlock = [side - play, 10, 15];
latchThickness = 3;
latchWidth = 9;
latchReach = 14;                        // from its screw
latchScrew = [wallThickness + 4.6, 9];  // x, z

// Between the posts of the rack: compartments, ears, then thin nuts
thinNut = m5FinishedJamNut * m5NutScalingRatio;
rodLength = 450;

$fn = 48;
e = 0.01;

assert(side - play - guideThickness >= 7, "Not enough room beside the machine for the nuts of the front bolts");
assert(2 * width + 2 * wallThickness + 2 * thinNut <= totalWidth + e && rodLength <= totalWidth, "Too wide for the rack");
assert(machineBottom + dell.z + 1 <= unit, "The machine with its feet is too high for one unit");
assert(bricks * brick.x <= inside, "The bricks are too wide to lie side by side");
brickFront = length - rodTube - brick.y;  // against the rear beam
assert(brickFront >= bolt[0] + 6, "The bricks are too long, they touch the front bolts");
assert(floorThickness + brick.z + 1 <= unit, "The bricks are too high");
assert(measured || part == "assembly", "Measure the machines and the bricks first, put the sizes in this file and set measured = true");

if (part == "compartment") compartment();
else if (part == "brick compartment") compartment(machine = false);
else if (part == "left ear") rotate([0, 90, 0]) leftEar();
else if (part == "right ear") rotate([0, - 90, 0]) rightEar();
else if (part == "latch") rotate([90, 0, 0]) latch();
else assembly();

module assembly() {
    for (p = places()) translate(p) {
        color("SteelBlue") compartment();
        color("DimGray") machine();
        latches();
    }
    translate([width, 0, unit]) {
        color("LightSteelBlue") compartment(machine = false);
        color("Black") allBricks();
    }
    color("Orange") {
        leftEar();
        rightEar();
    }
    color("Silver") {
        rods();
        frontBolts();
    }
}

function places() = [[0, 0, 0], [width, 0, 0], [0, 0, unit]];

// One of the four. Printed as it lies, without supports
module compartment(machine = true) {
    difference() {
        union() {
            compartmentFloor();
            for (x = [0, width - wallThickness]) translate([x, 0, 0]) sideWall();
            rearBeam();
            if (machine) mirrored() guide();
        }
        rodHoles();
        boltHoles();
        if (machine) mirrored() latchHoles();
    }
}

module mirrored() {
    children();
    translate([width, 0, 0]) mirror([1, 0, 0]) children();
}

module compartmentFloor() {
    columns = 3;
    rows = 3;
    x0 = wallThickness + side + floorMargin;
    y0 = floorMargin;
    opening = [(width - 2 * x0 - (columns - 1) * floorBar) / columns, (dell.y - 2 * y0 - (rows - 1) * floorBar) / rows];
    difference() {
        cube([width, length, floorThickness]);
        for (i = [0:columns - 1], j = [0:rows - 1])
            translate([x0 + i * (opening.x + floorBar), y0 + j * (opening.y + floorBar), - 1])
                cube([opening.x, opening.y, floorThickness + 2]);
    }
}

module sideWall() {
    windows = 3;
    first = bolt[0] + 13;
    bar = 12;
    last = length - rodTube - 6;
    size = (last - first - (windows - 1) * bar) / windows;
    difference() {
        cube([wallThickness, length, unit]);
        for (i = [0:windows - 1]) translate([- 1, first + i * (size + bar), guideHeight + 3])
            cube([wallThickness + 2, size, unit - guideHeight - 3 - 8]);
    }
}

// Around the lower rear rod. Also stops the machine
module rearBeam() {
    translate([0, length - rodTube, 0]) cube([width, rodTube, rodTube / 2]);
    translate([0, length - rodTube / 2, rodTube / 2]) rotate([0, 90, 0]) cylinder(d = rodTube, h = width);
}

module guide() {
    translate([wallThickness + side - play - guideThickness, 0, 0]) cube([guideThickness, length - rodTube / 2, guideHeight]);
    translate([wallThickness - e, 0, 0]) cube([latchBlock.x + e, latchBlock.y, latchBlock.z]);
}

module latchHoles() {
    translate([latchScrew[0], - 1, latchScrew[1]]) rotate([- 90, 0, 0]) cylinder(d = m3Hole, h = latchBlock.y + 2);
    translate([latchScrew[0] - m3NutWidth / 2, 4, latchScrew[1] - m3NutWidth / 2 - 0.4])
        cube([m3NutWidth, m3NutSlot, latchBlock.z]);
}

// The bare rods cross the compartment: a printed tube around the upper one would hang in the air
function rodHeights() = [rodTube / 2, unit - rodTube / 2];

module rodHoles(from = - 1, to = width + 1, diameter = threadedRodDiameterHole) {
    for (z = rodHeights()) translate([from, length - rodTube / 2, z]) rotate([0, 90, 0]) cylinder(d = diameter, h = to - from);
}

module boltHoles(from = - 1, to = width + 1) {
    translate([from, bolt[0], bolt[1]]) rotate([0, 90, 0]) cylinder(d = boltHole, h = to - from);
}

// Turns on an M3 screw. Drawn closed, in front of the lower left corner of the machine
module latch() {
    difference() {
        translate([0, 0, 0]) rotate([90, 0, 0]) linear_extrude(latchThickness) hull() {
            circle(d = latchWidth);
            translate([latchReach - latchWidth / 2, 0]) circle(d = latchWidth);
        }
        rotate([90, 0, 0]) translate([0, 0, - 1]) cylinder(d = m3Hole, h = latchThickness + 2);
    }
}

module latches(angle = 0) {
    color("Orange") mirrored() translate([latchScrew[0], 0, latchScrew[1]]) rotate([0, - angle, 0]) latch();
}

// One piece for both levels, so that it also holds them together
module leftEar() {
    difference() {
        union() {
            for (z = [0, unit]) translate([- wallThickness, 0, z]) sideWall();
            for (z = [0, rackUnit]) translate([- moduleWidth, 0, z]) earFacePlate();
            translate([- earsWidth - wallThickness, - wallThickness, unit - 1]) cube([earsWidth + wallThickness, wallThickness, rackUnit - unit + 2]);
            translate([- wallThickness, - e, 0]) cube([wallThickness, 1, 2 * unit]);
        }
        for (z = [0, unit]) translate([0, 0, z]) {
            rodHoles(- wallThickness - 1, 1);
            boltHoles(- wallThickness - 1, 1);
        }
    }
}

module rightEar() translate([2 * width, 0, 0]) mirror([1, 0, 0]) leftEar();

// For the pictures and the checks

module machine(out = 0) {
    translate([wallThickness + side, - out, machineBottom]) cube([dell.x, dell.y + out, dell.z]);
    translate([wallThickness + side + 10, 10 - out, floorThickness + e]) cube([dell.x - 20, dell.y - 20 + out, dellFeet]);
}

module allBricks() {
    gap = (inside - bricks * brick.x) / (bricks + 1);
    for (i = [0:bricks - 1]) translate([wallThickness + gap + i * (brick.x + gap), brickFront, floorThickness + e]) cube(brick);
}

module rods() {
    for (z = [0, unit]) translate([0, 0, z]) rodHoles(width - rodLength / 2, width + rodLength / 2, threadedRodDiameter);
    for (x = [- wallThickness - thinNut, 2 * width + wallThickness], z = [0, unit], h = rodHeights())
        translate([x, length - rodTube / 2, z + h]) rotate([0, 90, 0]) rotate(30) cylinder(d = m5NutWidthAcrossSpikes, h = thinNut, $fn = 6);
}

// M5 x 16, button head and nut. At the ears the head is outside, there is no room for the other end
module frontBolts() {
    for (z = [0, unit]) translate([0, bolt[0], z + bolt[1]]) {
        for (x = [- wallThickness, width - wallThickness]) translate([x, 0, 0]) frontBolt();
        translate([2 * width + wallThickness, 0, 0]) mirror([1, 0, 0]) frontBolt();
    }
}

module frontBolt() {
    rotate([0, 90, 0]) {
        translate([0, 0, - 2.8]) cylinder(d = 9.5, h = 2.8);
        cylinder(d = 5, h = 16);
        translate([0, 0, 2 * wallThickness]) cylinder(d = 9.3, h = 4, $fn = 6);
    }
}

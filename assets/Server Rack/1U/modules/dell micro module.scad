// 2U of the printed rack for three Dell OptiPlex 7060 Micro and their power bricks. See "dell micro module/README.md"
//
//      | Dell 3 | bricks |      four times the same compartment, each three slots wide
//      | Dell 1 | Dell 2 |
//
// Seen from the front: x to the right, y to the rear, z up.
include <module-dimensions.scad>

// "assembly", or a part to print: "compartment", "brick compartment", "left ear", "right ear", "latch"
part = "assembly";
// Set to true when the sizes marked "not measured" are the ones of your machines and bricks
measured = false;
partsToPrint = ["compartment", "brick compartment", "left ear", "right ear", "latch"];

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
stopReach = 5;          // behind the rear corners of the machine
stopHeight = 26;
floorMargin = 30;       // closed floor along the edges of the machine, for its feet
floorBar = 12;          // between the openings of the floor, also for straps around the bricks

unit = moduleHeight;    // 43.66 mm
rackUnit = 44.45;       // from the holes of one unit to those of the next: a panel is a little lower than that
// Not the ears of ears.scad: their holes are 458.3 mm apart
rackHolesDistance = 465.1;
panelWidth = 482.6;
rackSlot = [10.3, 6.8];   // for M6 screws
// IEC 60297-3-100 and -105: at least 450 mm between the posts, and at most 449 mm for what goes there, with its screws
chassisWidth = 449;
thinNut = m5FinishedJamNut * m5NutScalingRatio;
rodLength = 448;
width = (chassisWidth - 2 * wallThickness - 2 * thinNut) / 2;     // half of the rack, for one compartment
earWidth = (panelWidth - 2 * width) / 2;            // beside the compartments
earHole = (rackHolesDistance - 2 * width) / 2;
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
latchScrew = [wallThickness + 4.6, 9];  // x, z
latchOverlap = 6;                       // in front of the machine
latchReach = wallThickness + side + latchOverlap - latchScrew[0];     // from its screw

$fn = 48;
e = 0.01;

assert(side - play - guideThickness >= 7, "Not enough room beside the machine for the nuts of the front bolts");
assert(rodLength <= chassisWidth && rodLength >= 2 * (width + wallThickness) + 6, "The rods do not fit");
assert(machineBottom + dell.z + 1 <= unit, "The machine with its feet is too high for one unit");
assert(bricks * brick.x <= inside, "The bricks are too wide to lie side by side");
brickFront = length - rodTube - brick.y;  // against the rear beam
assert(brickFront >= bolt[0] + 6, "The bricks are too long, they touch the front bolts");
assert(floorThickness + brick.z + 1 <= unit, "The bricks are too high");
assert(measured || len([for (p = partsToPrint) if (p == part) p]) == 0, "Measure the machines and the bricks first, put the sizes in this file and set measured = true");

if (part == "compartment") compartment();
else if (part == "brick compartment") compartment(machine = false);
else if (part == "left ear") rotate([0, 90, 0]) leftEar();
else if (part == "right ear") rotate([0, - 90, 0]) translate([- 2 * width, 0, 0]) rightEar();
else if (part == "latch") rotate([- 90, 0, 0]) latch();
else if (part == "assembly") assembly();
else assert(part == "none", str("There is no part called ", part));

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
            if (machine) mirrored() {
                guide();
                rearStop();
            }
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

// Around the lower rear rod
module rearBeam() {
    translate([0, length - rodTube, 0]) cube([width, rodTube, rodTube / 2]);
    translate([0, length - rodTube / 2, rodTube / 2]) rotate([0, 90, 0]) cylinder(d = rodTube, h = width);
}

// Flat, behind the corners of the machine: it would ride up on the round beam
module rearStop() {
    translate([wallThickness - e, dell.y + play, 0]) cube([side + stopReach + e, length - dell.y - play, stopHeight]);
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
            translate([- earWidth, - wallThickness, 0]) cube([earWidth, wallThickness, rackUnit + unit]);
            translate([- wallThickness, - e, 0]) cube([wallThickness, 1, 2 * unit]);
        }
        for (z = [0, rackUnit], hole = [- 1:1]) translate([- earHole, 0, z + unit / 2 + hole * earsBetweenHolesDistance]) rackHole();
        for (z = [0, unit]) translate([0, 0, z]) {
            rodHoles(- wallThickness - 1, 1);
            boltHoles(- wallThickness - 1, 1);
        }
    }
}

module rackHole() {
    rotate([90, 0, 0]) translate([0, 0, - 1]) linear_extrude(wallThickness + 2) hull()
        for (x = [- 1, 1]) translate([x * (rackSlot.x - rackSlot.y) / 2, 0]) circle(d = rackSlot.y);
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
    for (x = [- wallThickness - thinNut, 2 * width + wallThickness], z = [0, unit], h = rodHeights()) rodNut(x, z + h);
    // Nothing keeps the walls apart at the upper rod, so there are nuts on their inner sides too
    for (x = [wallThickness, width - wallThickness - thinNut, width + wallThickness, 2 * width - wallThickness - thinNut], z = [0, unit])
        rodNut(x, z + rodHeights()[1]);
}

module rodNut(x, z) {
    translate([x, length - rodTube / 2, z]) rotate([0, 90, 0]) rotate(30) cylinder(d = m5NutWidthAcrossSpikes, h = thinNut, $fn = 6);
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

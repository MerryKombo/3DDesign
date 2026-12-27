// 1U frame for four Banana Pi BPI-SM10, ports to the front.
//
// How many fit:
// - 1U: 4. The ports are on the 100 mm edge, so the boards lie flat, side by side.
// - 2U: 8, with two of these frames. Standing the boards up with the ports to the front needs 100 mm
//   of height, and 2U gives about 88.
// - Twice as many (8 in 1U, 16 in 2U) with the same frames on the rear posts of the rack, ports to the rear.
//
// A frame is two printed halves, clamped together by two M5 threaded rods like the other modules.
include <module-dimensions.scad>
include <../boards/bananapi bpi-sm10 dimensions.scad>
use <../boards/bananapi bpi-sm10 mockup.scad>

// What to show: "left", "right" (to print), "1U", "2U", "2U rear" (previews with the boards)
part = "1U";

boardsPerHalf = 2;
// Between the rack posts there are 450 mm: this leaves 5 mm per side for the nuts of the rods
bodyWidth = 440;
halfWidth = bodyWidth / 2;
sideWall = 3.5;
bayWidth = (halfWidth - (boardsPerHalf + 1) * sideWall) / boardsPerHalf;
bayPitch = bayWidth + sideWall;

floorThickness = 2.4;
// Underside of the board: the parts under it must clear the floor. Takes M2.5 x 8 screws
boardBottom = floorThickness + height[1] + 0.3;
standoffDiameter = 7;
m25NutAcrossFlats = 5.2;
m25NutHeight = 2.2;

// Behind the board: room for the wires of the 12-pin header, and a flat strip to stick the Wi-Fi antennas on
wiringDepth = 27;
frameDepth = portsOverhang + size.y + wiringDepth + sideWall;

// 19 inch front panel
panelWidth = 482.6;
rackHolesDistance = 465.1;
rackUnit = 44.45;
earWidth = (panelWidth - bodyWidth) / 2;
earThickness = 5;
// M6. The dimensions file of the board redefines earsHoleDiameter, so it cannot be used here
rackHoleDiameter = 6.5;

rodHeight = oneU - 5.5;
rodFront = earThickness + 6;
rodRear = frameDepth - sideWall - 6;

boardTop = boardBottom + size.z + height[0];
echo("Bay width", bayWidth, "board width", size.x);
echo("Printed half", halfWidth + earWidth, "x", frameDepth, "x", oneU);
echo("Free height above the fan", rackUnit - boardTop);

assert(bayWidth >= size.x + 2, "The board does not fit between the walls");
assert(boardTop < oneU, "The board is too high for 1U");
assert(max(halfWidth + earWidth, frameDepth) <= printerMaxSize, "A half does not fit on the printer");
assert(boardBottom >= floorThickness + height[1], "The parts under the board touch the floor");

if (part == "left") leftHalf();
else if (part == "right") rightHalf();
else if (part == "1U") fullFrame();
else if (part == "2U") for (u = [0, 1]) translate([0, 0, u * rackUnit]) fullFrame();
else if (part == "2U rear") for (u = [0, 1]) translate([0, 0, u * rackUnit]) {
    fullFrame();
    translate([bodyWidth, 600, 0]) rotate([0, 0, 180]) fullFrame();
}

module fullFrame(boards = true) {
    color("WhiteSmoke") leftHalf();
    color("Gainsboro") translate([halfWidth, 0, 0]) rightHalf();
    if (boards) for (half = [0, 1], bay = [0 : boardsPerHalf - 1])
        translate([half * halfWidth + boardX(bay), portsOverhang, boardBottom]) bananapi_bpi_sm10_mockup();
    color("DimGray") for (y = [rodFront, rodRear])
        translate([- m5FinishedJamNut, y, rodHeight]) rotate([0, 90, 0])
            cylinder(d = threadedRodDiameter, h = bodyWidth + 2 * m5FinishedJamNut, $fn = 30);
}

module leftHalf() {
    halfBody();
    translate([- earWidth, 0, 0]) ear(earWidth - (rackHolesDistance - bodyWidth) / 2);
}

// Not a mirror image of the left half: the holes of the board are not centered
module rightHalf() {
    halfBody();
    translate([halfWidth, 0, 0]) ear((rackHolesDistance - bodyWidth) / 2);
}

function boardX(bay) = sideWall + bay * bayPitch + (bayWidth - size.x) / 2;

module halfBody() {
    difference() {
        union() {
            difference() {
                cube([halfWidth, frameDepth, floorThickness]);
                for (bay = [0 : boardsPerHalf - 1]) floorWindow(bay);
            }
            for (wall = [0 : boardsPerHalf]) translate([wall * bayPitch, 0, 0]) sidePanel();
            rearPanel();
            for (bay = [0 : boardsPerHalf - 1]) atBoardHoles(bay) cylinder(d = standoffDiameter, h = boardBottom, $fn = 60);
        }
        // Screws go in from the top, nuts sit under the floor
        for (bay = [0 : boardsPerHalf - 1]) atBoardHoles(bay) {
            translate([0, 0, - 1]) cylinder(d = holeSize, h = boardBottom + 2, $fn = 40);
            translate([0, 0, - 0.01]) cylinder(d = m25NutAcrossFlats / cos(30), h = m25NutHeight, $fn = 6);
        }
        for (y = [rodFront, rodRear]) translate([- 1, y, rodHeight]) rotate([0, 90, 0])
            cylinder(d = threadedRodDiameterHole, h = halfWidth + 2, $fn = 40);
    }
}

module atBoardHoles(bay) {
    for (foot = feet)
        translate([boardX(bay) + holesOffset.x + foot.x, portsOverhang + holesOffset.y + foot.y, 0]) children();
}

// Between the standoffs: room for the M.2 drives, and air
module floorWindow(bay) {
    margin = standoffDiameter / 2 + 2;
    translate([boardX(bay) + holesOffset.x + margin, portsOverhang + holesOffset.y, - 1])
        cube([feet[3].x - 2 * margin, feet[3].y, floorThickness + 2]);
}

module sidePanel() {
    openings = 4;
    openingWidth = 15;
    first = rodFront + 8;
    step = (rodRear - 8 - openingWidth - first) / (openings - 1);
    difference() {
        cube([sideWall, frameDepth, oneU]);
        for (i = [0 : openings - 1]) translate([- 1, first + i * step, 10])
            cube([sideWall + 2, openingWidth, oneU - 18]);
    }
}

module rearPanel() {
    openings = 4;
    post = 6;
    openingWidth = (bayWidth - (openings + 1) * post) / openings;
    translate([0, frameDepth - sideWall, 0]) difference() {
        cube([halfWidth, sideWall, oneU]);
        for (bay = [0 : boardsPerHalf - 1], i = [0 : openings - 1])
            translate([sideWall + bay * bayPitch + post + i * (openingWidth + post), - 1, 8])
                cube([openingWidth, sideWall + 2, oneU - 16]);
    }
}

// holeX: center of the rack holes, from the left edge of the ear
module ear(holeX) {
    difference() {
        cube([earWidth, earThickness, oneU]);
        for (i = [- 1 : 1]) translate([holeX, - 1, oneU / 2 + i * earsBetweenHolesDistance]) hull()
            for (x = [- 2, 2]) translate([x, 0, 0]) rotate([- 90, 0, 0])
                cylinder(d = rackHoleDiameter, h = earThickness + 2, $fn = 40);
    }
}

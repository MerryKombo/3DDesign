// Lid of links for the 1U rack with six Orange Pi Zero ("1URack.scad"). It covers the six slots, not the fans or the
// power supply behind them. The rack stays as it is: small bars go through the windows in the walls of the slots, below
// their top edge, and the lid is screwed to them from above.
//
// The rack is almost as high as one unit, so the lid needs its thickness from the unit above.
//
// DRAFT, NOT PRINTED, NOT TESTED. All sizes of the rack come from "module-dimensions.scad" and "module.scad".
include <module-dimensions.scad>
include <BOSL2/std.scad> // the rack models read its special variables
use <1U.scad>
use <ears.scad>
use <../parts/link lid.scad>

part = "assembly"; // ["assembly", "apart", "left", "right", "bar", "none"]

lidSize = [numberOfUnits * moduleWidth, moduleLength];
lidThickness = 8;
b = 6.5; // middle of the border
front = b;
rear = lidSize.y - b;
function wall(n) = n * moduleWidth; // middle of the double wall between two slots
function nodeX(n) = min(max(wall(n), b), lidSize.x - b);

// Nodes 0 to 6 at the front, 7 to 13 at the rear, one at each wall
count = numberOfUnits + 1;
wallNodes = concat([for (n = [0:numberOfUnits]) [nodeX(n), front]], [for (n = [0:numberOfUnits]) [nodeX(n), rear]]);
border = concat([for (n = [0:numberOfUnits - 1], row = [0, count]) [row + n, row + n + 1]], [[0, count], [numberOfUnits, numberOfUnits + count]]);
clampedWalls = [1, 2, 3, 5];
function across(n) = n % 2 == 0 ? [n, n + 1 + count] : [n + count, n + 1]; // the link across slot n

// Windows in the walls, from hollowOut() in "module.scad": [from, to] along y, then in z. The part above is the beam
windowY = [12.5, 140];
windowZ = [19, 33.66];
beamWidth = 2 * wallThickness;

// Bars: a groove on top keeps them straight below the beam, a nut on each side
barSize = [32, 13, 8];
grooveDepth = 1.5;
groovePlay = 0.6;
// y of their middles. A slide goes in 8 mm higher than it lies at the end, because its track comes down over the first 20 mm
// (see "beziers-path.scad"). Further to the front, the bars would stop its battery
barAt = [47, 128];
screwFromWall = 10;
screwHole = 3.4;
nutWidth = 5.7;
nutPocket = 4;
barZ = windowZ[1] + grooveDepth - barSize.z;
caseScrews = [for (n = clampedWalls, y = barAt, side = [-1, 1]) [wall(n) + side * screwFromWall, y]];

// In the first and the last slot, the pad of the front screw and the link across the slot come so close that their
// rounded corners would leave a slit of 9 mm. A short link closes it: [slot, wall, side of the wall]
braces = [[0, 1, - 1], [numberOfUnits - 1, numberOfUnits - 1, 1]];
function atY(p, q, y) = p + (q - p) * (y - p.y) / (q.y - p.y);
braceNodes = [for (e = braces) each [[wall(e[1]) + e[2] * screwFromWall, barAt[0]],
    atY(wallNodes[across(e[0])[0]], wallNodes[across(e[0])[1]], barAt[0])]];
nodes = concat(wallNodes, braceNodes);
links = concat([for (n = clampedWalls) [n, n + count]], // along the walls
    [for (n = [0:numberOfUnits - 1]) across(n)],
    [for (i = [0:len(braces) - 1]) [len(wallNodes) + 2 * i, len(wallNodes) + 2 * i + 1]]);

rackLid = [
    ["size", lidSize], ["thickness", lidThickness], ["nodes", nodes], ["border", border], ["links", links],
    ["cutsX", [2.5 * moduleWidth]], ["screws", caseScrews], ["screwPad", 16]];

assert(barAt[0] - barSize.y / 2 >= windowY[0] + 1 && barAt[1] + barSize.y / 2 <= windowY[1] - 1, "A bar does not fit into the windows");
assert(barZ >= windowZ[0] + 1, "A bar is too high for the windows");
assert(screwFromWall - screwHole / 2 >= beamWidth / 2 + 1, "The screws touch the walls");
echo("Sizes of the parts", linkLidPartSize(rackLid, 0, 0), linkLidPartSize(rackLid, 1, 0));
// From the top of the lid to the lower side of the nuts, 2.4 mm high
echo("Shortest screw", moduleHeight + lidThickness - (barZ + nutPocket - 2.4));
echo(JOINTS = linkLidJoints(rackLid), SCREWS = caseScrews);
linkLidCheck(rackLid);

if (part == "assembly") { rack(); lid(); bars(); }
else if (part == "apart") { linkLid(rackLid, 20); for (i = [0:7]) translate([20 + i * 45, - 30, 0]) bar(); }
else if (part == "left") linkLidPrint(rackLid, 0, 0);
else if (part == "right") linkLidPrint(rackLid, 1, 0);
else if (part == "bar") bar();

module lid() translate([0, 0, moduleHeight]) linkLid(rackLid);
module bars() for (n = clampedWalls, y = barAt) color("#4C78A8") translate([wall(n), y, barZ]) bar();
module lidScrews() for (s = caseScrews) translate([s.x, s.y, moduleHeight + lidThickness - 25]) cylinder(d = 3, h = 25, $fn = 20);

module bar() {
    difference() {
        translate([- barSize.x / 2, - barSize.y / 2, 0]) cube(barSize);
        translate([- (beamWidth + groovePlay) / 2, - barSize.y, barSize.z - grooveDepth]) cube([beamWidth + groovePlay, 2 * barSize.y, barSize.z]);
        for (side = [-1, 1]) translate([side * screwFromWall, 0, 0]) {
            translate([0, 0, - 1]) cylinder(d = screwHole, h = barSize.z + 2, $fn = 30);
            translate([0, 0, - 1]) cylinder(d = nutWidth / cos(30), h = nutPocket + 1, $fn = 6);
        }
    }
}

// The slots with their boards, and the ears
module rack() {
    for (n = [0:numberOfUnits - 1]) translate([wall(n), 0, 0]) oneModuleJustForFun();
    ears();
}

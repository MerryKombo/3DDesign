// 2U case for the K3 bench: one Banana Pi BPI-SM10 (SpacemiT K3) on a DUTLink board, a Raspberry Pi 3B+, a
// Mean Well RD-65A and one mains inlet. Layout: variant "2U" of "k3 bench study.scad", with the power supply on the
// right: its mains terminals are then at the outer wall, and the 5 V and 12 V ones beside the boards.
//
// MAINS VOLTAGE. Do not use the printed parts without the metal plate: it lies under the power supply and the
// inlet, and it must be connected to the earth pin of the inlet. The cover closes the room of the live terminals.
// Read "k3 bench case/README.md" first, and have the wiring checked before the first use.
//
// NOTHING IS MEASURED on the real parts, and nothing was printed. Where the dimensions come from:
// - Power supply: drawing "Case No. 903" of the RD-65 datasheet (2024-11-22), tolerance 1 mm. It is a
//   view from above, as the photo shows: facing the terminals, AC/L is on the left. With the terminals to the rear,
//   AC/L is on the right seen from the front of the case. CHECK THIS on the label of the supply
// - The others: see "k3 bench study.scad"
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/pcbs.scad>
include <NopSCADlib/vitamins/iecs.scad>
include <../boards/bananapi bpi-sm10 dimensions.scad>
use <../boards/bananapi bpi-sm10 mockup.scad>
include <../parts/insert dimensions.scad>
use <NopSCADlib/vitamins/insert.scad>

// To print: "left", "right", "cover". To cut: "plate" (3D) or "plate drawing" (2D, for a DXF file). "none" draws nothing, for a file that includes this one
part = "assembly"; // ["assembly", "inside", "left", "right", "cover", "plate", "plate drawing"]

printerMaxSize = 300;
bodyWidth = 440;
halfWidth = bodyWidth / 2;
panelWidth = 482.6;
rackHolesDistance = 465.1;
rackUnit = 44.45;
caseHeight = 2 * rackUnit - 0.79;
depth = 250;
wall = 3;
floorThickness = 3;
panelThickness = 5;
earWidth = (panelWidth - bodyWidth) / 2;

// POWER SIDE: the power supply, its plate, cover and inlet are written from the right wall of the case: x = 0 is that
// wall and x grows to the left. powerSide() puts them in place. The boards are never mirrored
module powerSide() translate([bodyWidth, 0, 0]) mirror([1, 0, 0]) children();

// Metal, 2 mm: steel or aluminium without paint around the earth bolt
plate = [106.6, 226, 2];
// As wide as the cover, so that it closes the bottom of the room of the live terminals
plateAt = [3.4, 20, floorThickness];
plateTop = plateAt.z + plate.z;

psu = [98, 129, 38];
psuAt = [8, 30, plateTop];
psuRear = psuAt.y + psu.y;
// Two M3 threads in the bottom of the supply
psuScrews = [for (v = [31, 31 + 33]) [psuAt.x + v, psuRear - 4.5 - 73.5]];
// The terminals 1 to 3 (mains and earth) are between this line and the right wall of the case, 4 to 7 (5 V and 12 V)
// on the side of the boards
// Middle of the gap between the terminals 3 and 4, from the side of the supply beside terminal 1
terminalsGap = 38.5;
terminalsSplit = psuAt.x + terminalsGap;
// The screws of the terminals are within 17 mm of the rear edge of the supply
terminalsLength = 17;
// The metal lid of the supply ends here, from the same edge. Scaled from the side view of the drawing, no number there:
// to be measured. The wall between the terminals must pass beside it
lidEdge = 14.5;
// The size of the supply varies by 1 mm, so the cover leaves 2 mm around it. That is too much beside live terminals.
// With a measured supply 1 mm is left: the plays of its screws (0.2 mm), of the plate (0.2 mm) and of the cover (0.4 mm)
// add up to 0.8 mm
// BEFORE PRINTING: measure the supply, correct psu, psuScrews, terminalsGap, lidEdge and terminalBlockHeight,
// check the other sizes of the list "To measure" in the README, and set this to true
measured = false;
psuGap = measured ? 1 : 2;
psuSideGap = min(psuGap, 1.5);
// Top of the terminal block, from the bottom of the supply. NOT IN THE DATASHEET, to be measured: the wall between
// the terminals 3 and 4 goes down to it
terminalBlockHeight = 20;

inlet = IEC_320_C14_switched_fused_inlet;
inletAt = [psuAt.x + psu.x / 2, depth, floorThickness + (caseHeight - floorThickness) / 2];

// Clamps the ring terminals on the bare plate. Its head is against the plate, in a pocket of the floor that is closed
// to the outside: nobody can turn it from below
earthBolt = [26, 190];
// The two rear ones end in the room of the live terminals and can be touched from below: nylon
plateScrews = [[14, 24.5], [102, 24.5], [14, 238], [102, 238]];

coverWall = 2.4;
coverClearance = 0.4;
cover = [plateAt.x + plate.x - wall - coverClearance, depth - wall - 0.2 - (psuRear - terminalsLength - 6), 76 - plateTop];
coverAt = [wall + coverClearance, psuRear - terminalsLength - 6, plateTop];
coverTop = coverAt.z + cover.z;
partitionRear = 202;
coverRearScrews = [[12, 67], [101, 67]];
coverSideScrew = [150, 62];
coverBoss = 10;
// Plastic between the outside of the cover and its nuts. They slide into a slot from the side: the screw cannot push
// them out
coverClamp = 5;
nutSlot = 2.8;
// 5 V and 12 V cables leave the cover over the DUTLink, tied to the wall
cableHole = [170, 56, 24, 11];
// In front of this hole, so that nothing goes straight from it to the terminals: the cables pass below
baffle = [96, 46];

dutlink = [170, 170, 1.6];
dutlinkHoles = [[6.35, 10.16], [163.83, 33.02], [6.35, 165.1], [163.83, 165.1]];
dutlinkK3Hole = [42.18, 60.86];
dutlinkStandoff = 6;
dutlinkAt = [bodyWidth - (psuAt.x + psu.x + 8) - dutlink.x, 35, floorThickness + dutlinkStandoff];
stackSpacer = 25;
k3At = [dutlinkAt.x + dutlinkK3Hole.x - holesOffset.x, dutlinkAt.y + dutlinkK3Hole.y - holesOffset.y, dutlinkAt.z + dutlink.z + stackSpacer];

// Turned: USB and Ethernet to the front
piSize = [56, 85, 17.5];
piStandoff = 5;
// Its power, HDMI and audio sockets look at the left wall: room for the plugs, and as much beside the DUTLink
piPlugs = 38;
piAt = [dutlinkAt.x - piPlugs - piSize.x, 45, floorThickness + piStandoff];
piHoles = [for (x = [3.5, 52.5], y = [23.5, 81.5]) [piAt.x + x, piAt.y + y]];

m25 = 2.9;
m3 = 3.4;
m4 = 4.5;
m5 = 5.5;
// Across the flats, with play
m25Nut = 5.2;
m3Nut = 5.8;

// The halves are bolted at the seam, and the rod holds the top of the front panel
seamWall = 4;
seamFront = [0, 24];
seamRear = [212, depth];
seamBolts = [[14, 12, 24], [226, 12, 24], [240, 40, 40], [240, 70, 70]];
rod = [8, caseHeight - 8];
// The nuts are inside the walls: a rack leaves only 5 mm on each side
rodNut = [13, 6];

// The lid of "k3 bench lid.scad" lies between the walls, behind the blocks of the rod, and is as high as the front panel
lidThickness = 8;
lidBottom = caseHeight - lidThickness;
lidGap = 0.3;
lidFrom = [wall + lidGap, 16.4];
lidScrewAt = 8.3; // from the inside of a wall
bossWidth = 11;
bossDepth = 12.5;
lidScrewDepth = 9.5; // of the hole, from the top of a block
insertDepth = insert_length(ruthexM3x5_7) + ruthexExtraDepth;
// The rear right block stands beside the cover of the mains and follows it: the size of the supply is not measured yet
blockToCover = 1;
rearBlock = bodyWidth - coverAt.x - cover.x - blockToCover - bossWidth / 2;
// Where the wall is closed below the lid. [x, y, direction from the wall]. None at the rear right, the cover is there
lidScrews = concat(
    [for (y = [26, 130, 236]) [wall + lidScrewAt, y, - 90]],
    [for (y = [26, 116]) [bodyWidth - wall - lidScrewAt, y, 90]],
    [for (x = [112, rearBlock]) [x, depth - wall - lidScrewAt, 180]]);

assert(halfWidth + earWidth <= printerMaxSize && depth + panelThickness <= printerMaxSize, "A half does not fit on the printer");
assert(coverTop + 2 < caseHeight, "The cover is too high");
assert(inletAt.z + iec_width(inlet) / 2 < coverTop - coverWall, "The cover does not clear the inlet");
assert(partitionRear + coverWall + 8 < depth - iec_spade_depth(inlet) - 5, "The partition is too close to the inlet");
assert(coverAt.x + cover.x < bodyWidth - dutlinkAt.x - dutlink.x - 2, "The cover touches the DUTLink");
assert(coverTop + 3 < lidBottom, "The cover touches the lid");
assert(lidScrews[4].y + bossWidth / 2 + blockToCover <= coverAt.y, "A block for the lid is in the way of the cover");
assert(min(bossDepth - lidScrewAt, bossWidth / 2) - corrected_radius(insert_hole_radius(ruthexM3x5_7)) >= ruthexM3Wall, "Too little plastic around an insert of the lid");
assert(16 - lidThickness >= insert_length(ruthexM3x5_7) && 16 - lidThickness <= lidScrewDepth - 1, "An M3 x 16 screw does not fit the inserts of the lid");
assert(piAt.x >= wall + piPlugs, "No room for the plugs of the Raspberry Pi");
assert(measured || part == "assembly" || part == "inside" || part == "none", "DO NOT PRINT OR CUT ANY PART YET: measure the real parts first, see measured");
if (!measured) echo("Not measured: only pictures, no parts to print or cut");
echo("Lines on the metal plate, from its right and rear edges", terminalsSplit - plateAt.x, plateAt.y + plate.y - partitionRear + coverWall / 2);
echo("Printed half", halfWidth + earWidth, depth + panelThickness, caseHeight);
echo("Metal plate", plate, "cover", cover);

if (part == "left") leftHalf();
else if (part == "right") rightHalf();
else if (part == "cover") rotate([180, 0, 0]) terminalCover();
else if (part == "plate") linear_extrude(plate.z) plateDrawing();
else if (part == "plate drawing") plateDrawing();
else if (part != "none") assembly(showCover = part == "assembly");

module assembly(showCover = true) {
    color("WhiteSmoke") leftHalf();
    color("Gainsboro") rightHalf();
    color("#8A8F94") metalPlate();
    if (showCover) color("#D9822B") terminalCover();
    mockups();
}

module at(points) for (p = points) translate([p.x, p.y, 0]) children();

module caseBody() {
    difference() {
        union() {
            cube([bodyWidth, depth, floorThickness]);
            for (x = [0, bodyWidth - wall]) translate([x, 0, 0]) cube([wall, depth, caseHeight]);
            translate([- earWidth, - panelThickness, 0]) cube([panelWidth, panelThickness, caseHeight]);
            translate([0, depth - wall, 0]) cube([bodyWidth, wall, caseHeight]);
            // Seam: both halves get a wall, only where no board is above the floor
            translate([halfWidth - seamWall, seamFront[0], 0]) cube([2 * seamWall, seamFront[1], 30]);
            translate([halfWidth - seamWall, seamRear[0], 0]) cube([2 * seamWall, 25, 30]);
            translate([halfWidth - seamWall, depth - 20, 0]) cube([2 * seamWall, 20 - wall, lidBottom]);
            for (s = lidScrews) lidBoss(s);
            // Around the rod
            for (x = [0, bodyWidth - 12]) translate([x, 0, rod[1] - 8]) cube([12, 16, caseHeight - rod[1] + 8]);
            translate([halfWidth - 12, 0, rod[1] - 8]) cube([24, 16, caseHeight - rod[1] + 8]);
            at([for (h = dutlinkHoles) dutlinkAt + h]) cylinder(d = 10, h = floorThickness + dutlinkStandoff, $fn = 60);
            // Wide around the nut, narrow under the board
            at(piHoles) {
                cylinder(d = 10, h = floorThickness + 2.5, $fn = 60);
                translate([0, 0, floorThickness + 2.5]) cylinder(d1 = 10, d2 = 6.2, h = piStandoff - 2.5, $fn = 60);
            }
        }
        rackHoles();
        frontOpenings();
        powerSide() {
            powerAirOpenings();
            rearOpenings();
            plateHoles();
            coverHoles();
        }
        for (b = seamBolts, z = [b[1], b[2]]) translate([halfWidth, b[0], z]) rotate([0, 90, 0]) cylinder(d = m4, h = 40, center = true, $fn = 30);
        translate([- 1, rod[0], rod[1]]) rotate([0, 90, 0]) cylinder(d = m5, h = bodyWidth + 2, $fn = 40);
        for (x = [- 1, bodyWidth - rodNut[1]]) translate([x, rod[0], rod[1]]) rotate([0, 90, 0]) cylinder(d = rodNut[0], h = rodNut[1] + 1, $fn = 60);
        for (s = lidScrews) lidBossHoles(s);
        // Screws from the top, nuts under the floor. Deep enough for the whole nut on an M3 x 10 and on an M2.5 x 8
        at([for (h = dutlinkHoles) dutlinkAt + h]) screwAndNut(m3, m3Nut, 3.6);
        at(piHoles) screwAndNut(m25, m25Nut, 3.6);
        // Air under the boards
        for (x = [229 : 14 : 301], y = [58, 128]) translate([x, y, - 1]) cube([7, 55, floorThickness + 2]);
        for (x = [175 : 14 : 203], y = [80, 140]) translate([x, y, - 1]) cube([7, 45, floorThickness + 2]);
    }
}

// Under a screw of the lid, on the wall, with a slope below
module lidBossPlace(s) translate([s.x, s.y, 0]) rotate(s.z) translate([0, - lidScrewAt, 0]) children();
module lidBoss(s) lidBossPlace(s) hull() {
    translate([- bossWidth / 2, - 0.1, lidBottom - 9]) cube([bossWidth, bossDepth + 0.1, 9]);
    translate([- bossWidth / 2, - 0.1, lidBottom - 9 - bossDepth]) cube([bossWidth, 0.1, 9]);
}
// M3 x 16 from above, into a heat-set insert that is level with the top of the block. The hole goes on below it, for the
// end of the screw
module lidBossHoles(s) lidBossPlace(s) translate([0, lidScrewAt, lidBottom]) {
    translate([0, 0, - insertDepth]) poly_cylinder(r = insert_hole_radius(ruthexM3x5_7), h = insertDepth + 10);
    translate([0, 0, - lidScrewDepth]) cylinder(d = m3, h = lidScrewDepth, $fn = 30);
}

// For the lid
function caseMeasured() = measured;
function lidPlace() = [lidFrom.x, lidFrom.y, lidBottom];
function lidRoom() = [bodyWidth - 2 * lidFrom.x, depth - wall - lidGap - lidFrom.y, lidThickness];
function lidScrewPlaces() = [for (s = lidScrews) [s.x, s.y] - lidFrom];
// Middle of the fan: corner of the K3 plus the place of the fan in "bananapi bpi-sm10 mockup.scad"
function lidFan() = [k3At.x, k3At.y] + [48.4, 58.7] - lidFrom;
function lidAboveFan() = lidBottom - (k3At.z + size.z + height[0]);
function lidAboveCover() = lidBottom - coverTop;
// Corners of the cover of the mains
function lidMains() = [[bodyWidth - coverAt.x - cover.x, coverAt.y] - lidFrom, [bodyWidth - coverAt.x, coverAt.y + cover.y] - lidFrom];

module screwAndNut(hole, nut, nutHeight) {
    translate([0, 0, - 1]) cylinder(d = hole, h = 30, $fn = 40);
    translate([0, 0, - 0.01]) cylinder(d = nut / cos(30), h = nutHeight, $fn = 6);
}

module leftHalf() intersection() {
    caseBody();
    translate([- earWidth - 1, - 50, - 1]) cube([halfWidth + earWidth + 1, 400, 200]);
}

module rightHalf() intersection() {
    caseBody();
    translate([halfWidth, - 50, - 1]) cube([halfWidth + earWidth + 1, 400, 200]);
}

module rackHoles() {
    for (side = [- 1, 1], u = [0, 1], z = [6.35, 38.1]) hull() for (dx = [- 2, 2])
        translate([halfWidth + side * rackHolesDistance / 2 + dx, 1, u * rackUnit + z - 0.4]) rotate([90, 0, 0])
            cylinder(d = 6.5, h = panelThickness + 2, $fn = 40);
}

module frontOpenings() {
    // Ports of the K3, 77 mm behind the panel, and cables of the DUTLink
    translate([dutlinkAt.x + 6, - 10, 32]) cube([dutlink.x - 12, 30, 40]);
    for (x = [[dutlinkAt.x + 6, halfWidth - 10], [halfWidth + 10, dutlinkAt.x + dutlink.x - 6]])
        translate([x[0], - 10, 8]) cube([x[1] - x[0], 30, 40]);
    translate([piAt.x - 1, - 10, floorThickness + 2]) cube([piSize.x + 2, 11, 26]);
}

module powerAirOpenings() {
    for (i = [0 : 9]) translate([psuAt.x + 7 + i * 9, - 10, 10]) cube([4, 11, 62]);
}

module rearOpenings() {
    // The only opening of the rear wall into the room of the live terminals
    translate([inletAt.x - iec_body_h(inlet) / 2 - 0.2, depth - 10, inletAt.z - iec_body_w(inlet) / 2 - 0.2])
        cube([iec_body_h(inlet) + 0.4, 20, iec_body_w(inlet) + 0.4]);
    for (side = [- 1, 1]) translate([inletAt.x, depth + 1, inletAt.z + side * iec_pitch(inlet) / 2]) rotate([90, 0, 0])
        cylinder(d = m3, h = wall + 2, $fn = 30);
    // The first one ends beside the block for the lid
    for (x = [[bodyWidth - rearBlock + bossWidth / 2, halfWidth - 10], [halfWidth + 10, 322], [334, 428]])
        translate([x[0], depth - 10, 10]) cube([x[1] - x[0], 20, 62]);
}

module plateHoles() {
    // The heads of these screws touch the metal
    at(psuScrews) translate([0, 0, - 1]) cylinder(d = 8, h = floorThickness + 2, $fn = 40);
    at([earthBolt]) translate([0, 0, 0.6]) cylinder(d = 9, h = floorThickness, $fn = 40);
    at(plateScrews) countersunk(m3, 6.6);
}

module countersunk(hole, head) {
    translate([0, 0, - 1]) cylinder(d = hole, h = 20, $fn = 40);
    translate([0, 0, - 0.01]) cylinder(d1 = head, d2 = hole, h = (head - hole) / 2, $fn = 40);
}

module metalPlate() translate([bodyWidth - plateAt.x - plate.x, plateAt.y, plateAt.z]) linear_extrude(plate.z) plateDrawing();

// Seen from above
module plateDrawing() translate([plate.x, 0]) mirror([1, 0]) {
    difference() {
        square([plate.x, plate.y]);
        translate([- plateAt.x, - plateAt.y]) {
            for (p = concat(psuScrews, plateScrews)) translate(p) circle(d = m3, $fn = 40);
            translate(earthBolt) circle(d = m4, $fn = 40);
        }
    }
}

module coverHoles() {
    for (s = coverRearScrews) translate([s[0], depth + 1, s[1]]) rotate([90, 0, 0]) cylinder(d = m3, h = 30, $fn = 30);
    translate([- 1, coverSideScrew[0], coverSideScrew[1]]) rotate([0, 90, 0]) cylinder(d = m3, h = 22, $fn = 30);
}

// Open to the bottom (closed by the plate) and to the rear (closed by the case)
module terminalCover() powerSide() {
    coverShell();
    // The wall goes on between the terminals 3 and 4, over the terminal block
    translate([terminalsSplit - coverWall / 2, psuRear - lidEdge + psuGap, psuAt.z + terminalBlockHeight + psuGap])
        cube([coverWall, lidEdge + 1, psu.z - terminalBlockHeight + 5]);
}

module coverShell() {
    inner = [cover.x - 2 * coverWall, cover.y, cover.z - coverWall];
    difference() {
        union() {
            difference() {
                translate(coverAt) cube(cover);
                translate(coverAt + [coverWall, coverWall, - 1]) cube([inner.x, inner.y, inner.z + 1]);
            }
            intersection() {
                translate(coverAt) cube(cover);
                union() {
                    // Between the live terminals and the 5 V and 12 V ones, up to the wall beside the boards
                    translate([terminalsSplit - coverWall / 2, coverAt.y, coverAt.z]) cube([coverWall, partitionRear - coverAt.y, cover.z]);
                    translate([terminalsSplit - coverWall / 2, partitionRear - coverWall, coverAt.z]) cube([200, coverWall, cover.z]);
                    translate([baffle[0], psuRear - 2, baffle[1]]) cube([coverWall, partitionRear - psuRear, cover.z]);
                    for (s = coverRearScrews) translate([s[0] - coverBoss / 2 - 4, depth - wall - 0.2 - coverBoss, s[1] - coverBoss / 2])
                        cube([coverBoss + 8, coverBoss, 50]);
                    translate([coverAt.x, coverSideScrew[0] - coverBoss / 2, coverSideScrew[1] - coverBoss / 2]) cube([coverBoss, coverBoss, 50]);
                }
            }
        }
        // The power supply goes under the front
        translate(psuAt - [psuSideGap, 20, 1]) cube(psu + [2 * psuSideGap, 20 + psuGap, 1 + psuGap]);
        coverHoles();
        for (s = coverRearScrews) translate([s[0], depth - wall - 0.2 - coverClamp, s[1]]) rotate([90, 0, 0])
            rotate(s[0] < inletAt.x ? 0 : 180) nutFromTheSide();
        translate([coverAt.x + coverClamp, coverSideScrew[0], coverSideScrew[1]]) rotate([0, 90, 0]) rotate(90) nutFromTheSide();
        // Cables of the 5 V and 12 V, with two pairs of slots for cable ties
        translate([coverAt.x + cover.x - 5, cableHole[0], cableHole[1]]) cube([10, cableHole[2], cableHole[3]]);
        for (y = [cableHole[0] + 4, cableHole[0] + cableHole[2] - 7], z = [cableHole[1] - 6, cableHole[1] + cableHole[3] + 3])
            translate([coverAt.x + cover.x - 5, y, z]) cube([10, 3, 3]);
    }
}

module nutFromTheSide() {
    cylinder(d = m3Nut / cos(30), h = nutSlot, $fn = 6);
    translate([0, - m3Nut / 2, 0]) cube([20, m3Nut, nutSlot]);
}

module mockups() {
    color("#B8BCC2") powerSide() translate(psuAt) difference() {
        cube(psu);
        translate([- 1, psu.y - lidEdge, terminalBlockHeight]) cube([psu.x + 2, 30, 40]);
    }
    translate([bodyWidth - inletAt.x, inletAt.y, inletAt.z]) rotate([90, 0, 180]) rotate(90) iec(inlet);
    color("#2A5CAA") translate(dutlinkAt) cube(dutlink);
    translate(k3At) bananapi_bpi_sm10_mockup();
    translate(piAt + [piSize.x / 2, piSize.y / 2, 0]) rotate(- 90) pcb(RPI3);
    color("gold") for (h = feet) translate([k3At.x + holesOffset.x + h.x, k3At.y + holesOffset.y + h.y, dutlinkAt.z + dutlink.z])
        cylinder(d = 5, h = stackSpacer, $fn = 6);
    color("gold") powerSide() translate([earthBolt.x, earthBolt.y, plateTop]) cylinder(d = 4, h = 14, $fn = 20);
}

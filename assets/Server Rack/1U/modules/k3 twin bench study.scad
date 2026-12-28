// Design study, not made to be printed: a 2U bench for TWO Banana Pi BPI-SM10 (SpacemiT K3), each on its own DUTLink
// board, with one Raspberry Pi 3B+, one power supply, one mains inlet and current sensors read over wires.
// The bench for one board: "k3 bench study.scad" and "k3 bench case.scad".
//
// MAINS VOLTAGE: read "k3 twin bench study/README.md".
//
// Where the dimensions come from (NOTHING IS MEASURED on the real parts):
// - K3, DUTLink, Raspberry Pi, mains inlet: see "k3 bench study.scad"
// - Power supply: Mean Well RD-125A, drawing "Case No. 902A" of the datasheet (2025-12-19), 199 x 98 x 38 mm,
//   tolerance 1 mm. The photo shows AC/L on the left when you face the terminals
// - Current sensors: three Adafruit INA260 boards, 22.9 x 22.8 mm from the product page, with a guess of the room for wires
// - LACK table: 550 x 550 mm (IKEA). The legs, 50 mm wide with 450 mm between them, are the usual figures, to be measured
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/pcbs.scad>
include <NopSCADlib/vitamins/iecs.scad>
include <../boards/bananapi bpi-sm10 dimensions.scad>
use <../boards/bananapi bpi-sm10 mockup.scad>
// dutlinkMockup() and overlap()
use <k3 bench study.scad>

showRoom = false; // shows the room kept free for cables and wires
showTable = false; // shows the legs of the LACK table
drawBench = true; // false for a file that includes this one
showCover = true; // the cover of the terminals and of the inlet

// BEFORE PRINTING THE CASE OR ITS LID: check the list at the end of "k3 twin bench case/README.md" on the real parts. For the mains cover these are the size of
// the power supply (psu), its terminals (terminalsTop, terminalsGap, terminalsLength), the edge of its metal lid (lidEdge).
// Correct them here, then set this to true. It also makes the gaps of the cover smaller
measured = false;
// Look at the label of the real supply: are L and N beside the rear wall? Set this to true only after you saw it. If they
// are not, no size corrects it: the cover would leave L and N open, so the supply has to be placed in another way and the
// cover drawn again
mainsAtRear = undef;

bodyWidth = 440;
panelWidth = 482.6;
panelHeight = 2 * 44.45 - 0.79;
wall = 3;
// The lid ("k3 twin bench lid.scad") lies on the side and rear walls, behind the front panel. Below it, a band of the
// walls stays without openings: its screws need it, and it makes the walls stiffer
lidThickness = 8;
wallTop = panelHeight - lidThickness;
screwBand = 10;
openingsTop = wallTop - screwBand;
// A metal sheet lies under the whole printed floor: it is earthed, and it ties the four printed parts together
sheetThickness = 2;
floorThickness = sheetThickness + 3; // top of the printed floor
// Seams between the four printed parts: x at the front, x at the rear, y between front and rear
caseSeams = [198, 153, 222];
depth = 356; // 350 left no room for screws between the power supply and the rear wall

dutlink = [170, 170, 1.6];
dutlinkHoles = [[6.35, 10.16], [163.83, 33.02], [6.35, 165.1], [163.83, 165.1]];
dutlinkK3Hole = [42.18, 60.86];
dutlinkPartsHeight = 16;
dutlinkStandoff = 6;
stackSpacer = 25;
frontCables = 30;
rearCables = 35;
// Between the two boards (room for a seam of the printed case), and on the right of the second one: ways for cables from the front to the rear
middleWay = 40;
dutlinksAt = [for (i = [0, 1]) [wall + 5 + i * (dutlink.x + middleWay), frontCables + 5, floorThickness + dutlinkStandoff]];
k3sAt = [for (d = dutlinksAt) [d.x + dutlinkK3Hole.x - holesOffset.x, d.y + dutlinkK3Hole.y - holesOffset.y, d.z + dutlink.z + stackSpacer]];

// Lying across the rear, on the metal sheet, in a window of the printed floor. The terminals look to the left: AC/L is then beside the rear wall and
// the inlet, and the 5 V and 12 V beside the boards
psu = [199, 98, 38];
// Between the cover and the power supply, whose sizes vary by 1 mm and are not measured
psuGap = 2;
coverWall = 2.4;
psuAt = [bodyWidth - wall - 5 - psu.x, dutlinksAt[0].y + dutlink.y + rearCables + psuGap + coverWall, sheetThickness];
// Middle of the gap between the terminals 3 and 4, from the side of terminal 1. Scaled from the drawing
terminalsGap = 41.3;
mainsFrom = psuAt.y + psu.y - terminalsGap;
// The terminal block is inside the outline of the power supply, open at the top. Length scaled from the drawing, the
// heights are a guess
terminalsLength = 18;
// The metal lid starts here, above the end of the terminal block. Scaled from the side view of the drawing
lidEdge = 16;
terminalsFloor = 20;
terminalsTop = 22;

inlet = IEC_320_C14_switched_fused_inlet;
// Upright
inletSize = [iec_width(inlet), iec_flange_h(inlet)];
inletCutout = [iec_body_w(inlet), iec_body_h(inlet)];
inletDepth = iec_spade_depth(inlet) + 5;
// Room on the left of the terminals, closed by a cover: mains at the rear, 5 V and 12 V in front
coverWidth = 73;
coverAt = [psuAt.x - coverWidth, psuAt.y - psuGap - coverWall, psuAt.z];
coverHeight = 74;
// The cover goes on over the terminal block, up to here
coverEnd = psuAt.x + terminalsLength + 1 + coverWall;
// First air slot behind the power supply, away from the terminals
rearSlotsFrom = psuAt.x + 30;
inletAt = [coverAt.x + 28, depth, floorThickness + (panelHeight - floorThickness) / 2];

// USB and Ethernet to the rear. Its power, HDMI and audio sockets look to the right
piSize = [56, 85, 17.5];
piPlugs = 38;
piAt = [wall + 5, depth - wall - 1 - piSize.y, floorThickness + 5];
sensors = [30, 84, 15];
// Room for the rear seam and its bolts between them and the cover
sensorsAt = [coverAt.x - 27 - sensors.x, psuAt.y, floorThickness + 5];

// [name, corner, size] of each part, and of the room its cables need. The K3 fills its box from its lowest part
parts = concat(
    [for (i = [0, 1]) each [
        [str("DUTLink ", i + 1), dutlinksAt[i], [dutlink.x, dutlink.y, dutlink.z + dutlinkPartsHeight]],
        [str("cables in front of DUTLink ", i + 1), dutlinksAt[i] - [0, frontCables, 0], [dutlink.x, frontCables, 14]],
        [str("cables behind DUTLink ", i + 1), dutlinksAt[i] + [8, dutlink.y, 0], [dutlink.x - 8, rearCables, 14]],
        [str("K3 ", i + 1), k3sAt[i] - [0, portsOverhang, height[1]], [size.x, size.y + portsOverhang, height[1] + size.z + height[0]]],
        [str("wires behind K3 ", i + 1), k3sAt[i] + [0, size.y, 0], [size.x, 27, 12]]
    ]],
    [
        ["power supply", psuAt, psu],
        ["cables, room of the 5 V and 12 V terminals", coverAt, [coverWidth, mainsFrom - coverAt.y, coverHeight]],
        ["room of the mains terminals", [coverAt.x, mainsFrom, coverAt.z], [coverWidth, depth - wall - mainsFrom, coverHeight]],
        ["current sensors", sensorsAt, sensors],
        ["Raspberry Pi", piAt, piSize],
        ["cables beside the Raspberry Pi", piAt + [piSize.x, 0, 0], [piPlugs, piSize.y, piSize.z]]
    ]);

// The supply and the rooms under its cover, in the window of the printed floor
function onSheet(p) = p[1].x >= coverAt.x && p[1].y >= coverAt.y;
function inside(p) = p[1].x >= wall && p[1].x + p[2].x <= bodyWidth - wall && p[1].y >= 0
    && p[1].y + p[2].y <= depth - wall + 0.001 && p[1].z >= (onSheet(p) ? sheetThickness : floorThickness) && p[1].z + p[2].z <= wallTop;

for (i = [0:len(parts) - 1]) {
    p = parts[i];
    echo(str(p[0], ": ", p[1], " to ", p[1] + p[2], ", free below the lid ", wallTop - p[1].z - p[2].z));
    assert(inside(p), str(p[0], " is outside the bench"));
    for (j = [i + 1:1:len(parts) - 1]) assert(overlap(p, parts[j]) <= 0.001, str(p[0], " touches ", parts[j][0]));
}
// Air slots at the front right, 5 mm wide, as many as fit before the side wall
frontSlotsFrom = dutlinksAt[1].x + dutlink.x + 8;
frontSlotsAt = [for (x = [frontSlotsFrom:10:bodyWidth - wall - 10]) x];
assert(len(frontSlotsAt) > 0 && max(frontSlotsAt) + 5 <= bodyWidth - wall - 5, "A front air slot is too close to the side wall");
echo("Front air slots at", frontSlotsAt);

assert(depth - inletDepth > mainsFrom + 3, "The contacts of the inlet are not in the room of the mains");
assert(inletAt.x - inletSize.x / 2 > coverAt.x + 3 && inletAt.x + inletSize.x / 2 < psuAt.x - 20, "The inlet is not in front of the free room beside the terminals");
assert(coverEnd - coverWall >= psuAt.x + terminalsLength, "The cover does not reach over the terminals");
assert(rearSlotsFrom >= coverEnd + 5, "An air slot opens into the room of the mains");
echo("Free behind the inlet contacts", depth - inletDepth - mainsFrom, "way on the right of DUTLink 2", bodyWidth - wall - dutlinksAt[1].x - dutlink.x);

echo("Top of the inlet cutout and of the inlet", inletAt.z + inletCutout.y / 2, inletAt.z + inletSize.y / 2);
assert(inletAt.z + inletCutout.y / 2 <= openingsTop && inletAt.z + inletSize.y / 2 <= wallTop, "The inlet is too high");

// For the lid, which takes these measures from here
// For the lid: false until both are confirmed on the real parts
function benchConfirmed() = measured && mainsAtRear == true;
function benchBody() = [bodyWidth, depth];
function benchPanelHeight() = panelHeight;
function benchWall() = wall;
// For the bolt of the earth wires in the case
function benchMainsFrom() = mainsFrom;
function benchSeams() = caseSeams;
function benchLidThickness() = lidThickness;
// Corner, and size, of the closed cover of the mains
function benchCover() = [coverAt, [coverEnd - coverAt.x, depth - wall - coverAt.y, coverHeight]];
function benchK3s() = k3sAt;
function benchK3Top() = k3sAt[0].z + size.z + height[0];

if (drawBench) bench();

module bench() {
    enclosure();
    for (i = [0, 1]) {
        translate(dutlinksAt[i]) dutlinkMockup();
        translate(k3sAt[i]) bananapi_bpi_sm10_mockup();
        color("gold") for (h = feet) translate([k3sAt[i].x + holesOffset.x + h.x, k3sAt[i].y + holesOffset.y + h.y, dutlinksAt[i].z + dutlink.z])
            cylinder(d = 5, h = stackSpacer, $fn = 6);
        color("gold") for (h = dutlinkHoles) translate([dutlinksAt[i].x + h.x, dutlinksAt[i].y + h.y, floorThickness]) cylinder(d = 7, h = dutlinkStandoff, $fn = 6);
    }
    translate(psuAt) powerSupplyMockup();
    translate(inletAt) rotate([90, 0, 180]) iec(inlet);
    if (showCover) cover();
    translate(piAt + [piSize.x / 2, piSize.y / 2, 0]) rotate(90) pcb(RPI3);
    color("gold") for (x = [3.5, piSize.x - 3.5], y = [3.5, 61.5]) translate([piAt.x + x, piAt.y + y, floorThickness]) cylinder(d = 5, h = 5, $fn = 6);
    color("#7A3E9D") for (y = [0, 29, 58]) translate(sensorsAt + [2, y, 0]) cube([25, 25, 1.6]);
    if (showRoom) color("orange", 0.3) for (p = parts) if (p[0][0] == "c" && p[0][1] == "a") translate(p[1]) cube(p[2]);
    if (showTable) color("#5B4636", 0.5) for (x = [bodyWidth / 2 - 275, bodyWidth / 2 + 225], y = [0, 500]) translate([x, y, - 60]) cube([50, 50, 220]);
}

module enclosure() {
    // Earthed metal sheet, under everything
    color("#8A8F94") translate([1, 1, 0]) cube([bodyWidth - 2, depth - 2, sheetThickness]);
    color("#C9CED6") difference() {
        union() {
            translate([0, 0, sheetThickness]) cube([bodyWidth, depth, floorThickness - sheetThickness]);
            for (x = [0, bodyWidth - wall]) translate([x, 0, 0]) cube([wall, depth, wallTop]);
            translate([(bodyWidth - panelWidth) / 2, - 3, 0]) cube([panelWidth, 3, panelHeight]);
            translate([0, depth - wall, 0]) cube([bodyWidth, wall, wallTop]);
        }
        translate([coverAt.x - 1, coverAt.y - 1, 0]) cube([bodyWidth - wall - 4 - coverAt.x, depth - wall + 1 - coverAt.y, floorThickness + 1]);
        for (x = [- 12.55, bodyWidth + 12.55], u = [0, 1], z = [6.35, 38.1])
            translate([x, 0, u * 44.45 + z - 0.4]) rotate([90, 0, 0]) cylinder(d = 6.5, h = 20, center = true, $fn = 30);
        // Ports of the K3 and cables of the DUTLink
        for (d = dutlinksAt) translate([d.x + 5, - 10, floorThickness + 4]) cube([dutlink.x - 10, 20, openingsTop - floorThickness - 4]);
        // Air: front right, along the right wall beside the power supply, and behind it
        for (x = frontSlotsAt) translate([x, - 10, floorThickness + 5]) cube([5, 20, openingsTop - floorThickness - 5]);
        for (i = [0:8]) translate([bodyWidth - 10, psuAt.y + 6 + i * 10, floorThickness + 8]) cube([20, 5, openingsTop - floorThickness - 8]);
        for (i = [0:15]) translate([rearSlotsFrom + i * 10, depth - 10, floorThickness + 8]) cube([5, 20, openingsTop - floorThickness - 8]);
        translate([inletAt.x - inletCutout.x / 2, depth - 10, inletAt.z - inletCutout.y / 2]) cube([inletCutout.x, 20, inletCutout.y]);
        translate([piAt.x - 1, depth - 10, floorThickness + 4]) cube([piSize.x + 2, 20, 24]);
        translate([piAt.x + piSize.x + 8, depth - 10, floorThickness + 8]) cube([140 - piAt.x - piSize.x - 8, 20, openingsTop - floorThickness - 8]);
    }
}

module powerSupplyMockup() {
    color("#B8BCC2") difference() {
        cube(psu);
        translate([- 1, - 1, terminalsFloor]) cube([lidEdge + 1, psu.y + 2, 30]);
    }
    color("#333333") for (i = [0:14], j = [0:6]) translate([26 + i * 11.5, 10 + j * 13, psu.z]) cylinder(d = 5, h = 0.3, $fn = 20);
    // Terminals from the rear: L, N, earth, then 5 V and 12 V
    for (i = [0:6]) color(i < 2 ? "#D93025" : i == 2 ? "#3DA35D" : "#222222") translate([1, psu.y - 17.5 - i * 9.5 - 4, terminalsTop - 6]) cube([14, 8, 6]);
}

// Only its shape, over the mains side. The case has the real one, with its screws. The 5 V and 12 V side stays open.
// Closed by the metal sheet below, by the rear wall, and by the power supply on the right
module cover() color("#D9822B", 0.6) difference() {
    // Its front goes between the terminals 3 and 4
    translate([coverAt.x, mainsFrom - coverWall / 2, coverAt.z]) difference() {
        cube([coverEnd - coverAt.x, depth - wall - mainsFrom + coverWall / 2, coverHeight]);
        translate([coverWall, coverWall, - 1]) cube([coverEnd - coverAt.x - 2 * coverWall, depth, coverHeight - coverWall + 1]);
    }
    // The power supply: low at the terminals, full height from its lid on
    translate(psuAt - [psuGap, psuGap, 1]) cube([psu.x + 2 * psuGap, psu.y + 2 * psuGap, terminalsTop + psuGap + 1]);
    translate(psuAt + [lidEdge - psuGap, - psuGap, - 1]) cube([psu.x, psu.y + 2 * psuGap, psu.z + psuGap + 1]);
}

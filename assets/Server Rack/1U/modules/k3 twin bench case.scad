// 2U case for two K3 boards, in four printed parts on one metal sheet. Layout, sizes and seams come from
// "k3 twin bench study.scad", the lid is "k3 twin bench lid.scad".
//
// MAINS VOLTAGE. The metal sheet must be connected to the earth pin of the inlet, and the cover closes the room of the
// live terminals. Read "Mains voltage" in the README before you wire anything.
//
// NOTHING IS MEASURED on the real parts, and nothing was printed.
include <k3 twin bench study.scad>
include <../parts/insert dimensions.scad>
use <NopSCADlib/vitamins/insert.scad>
use <k3 twin bench lid.scad>
use <k3 twin bench seam test.scad>
drawBench = false;

// "sheet drawing" is 2D, for a DXF file
part = "assembly"; // ["assembly", "inside", "apart", "front left", "front right", "rear left", "rear right", "mains cover", "sheet", "sheet drawing", "none"]
// No part can be printed or cut before "measured" and "mainsAtRear" are set to true in the study

printerMaxSize = 300;
panelThickness = 5;
earWidth = (panelWidth - bodyWidth) / 2;
floorAt = sheetThickness;

m3 = 3.4;
m25 = 2.9;
m4 = 4.4;
m3Nut = 5.8;

// The front seam is the one of the test piece: ribs of 5 mm, gussets, keys, M4 bolts. Its floor needs no slope, because
// the metal sheet lies below
rib = 5;
ribHeight = 20;
frontSeamEnd = caseSeams[2] - 6;
frontBolts = [30, 80, 130, 180, 206];
frontKeys = [55, 155];
frontGussets = [41, 66, 91, 116, 141, 166, 192];
gusset = [14, 3, 16];
// Behind the front panel and at the rear wall the ribs go up to the lid, with two more bolts each
postDepth = 18;
postBolts = [38, 58];
// The heads of the bolts of the rear seam are sunk on the right, beside the cover
// Behind the way of the cables along the rear edge of the DUTLinks
rearRibFrom = coverAt.y + 1;
rearBolts = [250, 284, 318];
// Flanges at the side walls, between front and rear
sideFlange = 13;
sideBolts = [34, 58];

// Through the sheet from below, with a nut on the floor
sheetScrews = concat(
    [for (x = [22, 100, 165, 235, 310, 415]) [x, 9]],
    [for (x = [28, 100, 165, 235, 310, 380, 415]) [x, caseSeams[2] - 9]],
    [for (x = [28, 90, 135, 172, 250, 330, 415]) [x, caseSeams[2] + 9]]);
dutlinkScrews = [for (d = dutlinksAt, h = dutlinkHoles) [d.x + h.x, d.y + h.y]];
piScrews = [for (x = [3.5, 52.5], y = [3.5, 61.5]) [piAt.x + x, piAt.y + y]];
// Drawing of the RD-125A: four M3 threads in its bottom
psuScrews = [for (x = [62, 182], y = [9, 89]) [psuAt.x + x, psuAt.y + y]];

// Triangular openings through the sheet and the floor, as in the panels of aircraft. Only below the DUTLinks and the
// Raspberry Pi: the bottom stays closed below the current sensors, the power supply, its terminals and the inlet
openBottom = true;
meshSide = 50; // between the middles of two crossings
meshRib = 10;  // of the floor
meshRound = 3; // corners
sheetBack = 0.5; // the edge of the sheet lies behind the edge of the floor, away from wires
closedFrom = [coverAt.x - 15, coverAt.y - 15]; // nothing is open to the right of and behind this corner
// Only within the outline of a board, never below the ways of the cables: a loose wire must not meet the edge of the sheet
meshAreas = [
    [dutlinksAt[0] + [4, 0, 0], [caseSeams[0] - rib - gusset[0] - 3, dutlinksAt[0].y + dutlink.y]],
    [[caseSeams[0] + rib + gusset[0] + 3, dutlinksAt[1].y], [dutlinksAt[1].x + dutlink.x, dutlinksAt[1].y + dutlink.y]],
    [piAt + [4, 0, 0], [piAt.x + piSize.x, piAt.y + piSize.y - 8]]];
if (openBottom) echo("The open bottom does not stop flames or hot drips: above wood, put a metal plate below the case with an air gap, or set openBottom = false");
for (a = meshAreas) assert(a[1].x <= closedFrom.x || a[1].y <= closedFrom.y, "The bottom is open below the mains or the power supply");
// In the room of the mains, for the ring terminals of the earth wires. A stud pressed into the sheet, flush below: the
// sheet is the outside of the case, and a bolt with a head there could be loosened while the cover is closed.
// The hole is a guess, take it from the data sheet of the stud
earthStudHole = 4;
earthBolt = [inletAt.x + 29, depth - 28];
// Nylon P-clip that holds the mains wires, so that a loose one stays below the cover. On a pressed M3 stud, for the same
// reason as the earth: its nut must not come free beside live terminals. The hole is a guess too
clipStudHole = 3;
clipStud = [200, mainsFrom + 12];
// Behind the power supply, the floor goes on: without these screws the sheet would hang free there
stripFrom = [coverEnd + 1, psuAt.y + psu.y + 1];
stripScrews = [for (x = [268, 352, 428]) [x, depth - 7.7]];
// Adafruit INA260, from the board file of the maker: 22.86 mm square, 2.5 mm holes on the side of the terminals only,
// which look to the mains cover. The other side lies on a rest, free of the pins
ina = 22.86;
inaAt = [for (i = [0:2]) [sensorsAt.x + 2, sensorsAt.y + 1 + i * 29]];
sensorScrews = [for (p = inaAt, y = [2.54, 20.32]) [p.x + 20.32, p.y + y]];
sensorRests = [for (p = inaAt) [p.x + 8, p.y + ina / 2]];

// Read once: each call evaluates the whole file of the lid
// Cover of the mains side, open to the bottom (closed by the sheet) and to the rear (closed by the wall). It goes in from
// above. The size of the supply varies by 1 mm: with a measured one, 1 mm of gap is enough, 2 mm is much beside mains
coverGap = measured ? 1 : 2;
coverFront = mainsFrom - coverWall / 2;
coverClearance = 0.2;
coverSize = [coverEnd - coverAt.x, depth - wall - coverClearance - coverFront, coverHeight];
// Two feet in front, on the 5 V and 12 V side: screws from below, nuts from above
coverFoot = [13, 14.5, 5];
coverFeet = [for (x = [172, 222]) [x, coverFront - 8.5]];
// Nylon, nut too, through the rear wall: nothing earths it, and its slot is open to the live terminals
coverRearScrew = [222, 67];
coverBoss = [18, 12, 15];
coverClamp = 5;

lidScrews = benchLidScrews();
lidScrewAt = lidBorder(); // from the outside of a wall
bossWidth = 12;
bossDepth = 12.5;
lidScrewDepth = 9.5; // of the hole, from the top of a block
insertDepth = insert_length(ruthexM3x5_7) + ruthexExtraDepth;
window = [[coverAt.x - 1, coverAt.y - 1], [bodyWidth - wall - 4, depth - wall]];

// For the ports of the K3 and the cables of the DUTLinks, between the screws of the lid
frontWindows = [[14, 84], [96, 159], [224, 244], [256, 334], [346, 383]];
frontAirAt = [for (x = frontSlotsAt) if (min([for (s = lidScrews) if (s.y < 20) abs(s.x - x - 2.5)]) > 9) x];
rearWindows = [[72, 102], [118, 140]];
rearSlotsAt = [for (i = [0:15]) let (x = rearSlotsFrom + i * 10) if (min([for (s = lidScrews) if (s.y > depth - 20) abs(s.x - x - 2.5)]) > 9) x];
sideSlotsAt = [for (i = [0:8]) let (y = psuAt.y + 6 + i * 10) if (min([for (s = lidScrews) if (s.x > bodyWidth - 20) abs(s.y - y - 2.5)]) > 9) y];

partSizes = [
    [caseSeams[0] + earWidth, caseSeams[2] + panelThickness], [bodyWidth - caseSeams[0] + earWidth, caseSeams[2] + panelThickness],
    [caseSeams[1], depth - caseSeams[2]], [bodyWidth - caseSeams[1], depth - caseSeams[2]]];
echo("Sizes of the parts", partSizes, "height", panelHeight - floorAt);
echo("Air slots at the rear and at the side", rearSlotsAt, sideSlotsAt);
for (p = partSizes) assert(max(p) <= printerMaxSize - 8, "A part does not fit on the printer");
assert(caseSeams[0] - rib - gusset[0] >= dutlinksAt[0].x + dutlink.x && caseSeams[0] + rib + gusset[0] <= dutlinksAt[1].x, "The front seam touches a DUTLink");
assert(caseSeams[1] + rib < coverAt.x && caseSeams[1] - rib - 5 > sensorsAt.x + sensors.x, "The rear seam touches the cover or the sensors");
assert(caseSeams[1] - rib > rearWindows[1][1] + 3, "The rear seam is in an opening");
assert(caseSeams[2] - rib - 4 > dutlinksAt[0].y + dutlink.y && caseSeams[2] + rib + 4 < coverAt.y, "The seam between front and rear touches a part");
for (s = sheetScrews) {
    assert(s.x < window[0].x - 4 || s.y < window[0].y - 3.5, str("A screw of the sheet is in the window: ", s));
    assert(abs(s.x - (s.y < caseSeams[2] ? caseSeams[0] : caseSeams[1])) > rib + 4, str("A screw of the sheet is in a rib: ", s));
    assert(s.x > wall + sideFlange + 4 && s.x < bodyWidth - wall - sideFlange - 4 || abs(s.y - caseSeams[2]) > rib + 4, str("A screw of the sheet is in a flange: ", s));
}
assert(earthBolt.y - 7 > mainsFrom + coverWall && earthBolt.y + 7 < depth - wall, "The earth bolt is not in the room of the mains");
assert(clipStud.y - 6 > mainsFrom + coverWall / 2 && norm(clipStud - earthBolt) > 14, "No room for the clip of the mains wires");
echo("Lines on the sheet, front wall of the cover from the rear edge, left wall from the left edge", [depth - 1 - mainsFrom - coverWall / 2, depth - 1 - mainsFrom + coverWall / 2], [coverAt.x - 1, coverAt.x - 1 + coverWall]);
assert(earthBolt.x - 7 > inletAt.x + inletCutout.x / 2 && earthBolt.x + 7 < psuAt.x, "The earth bolt touches the inlet or the power supply");
for (f = coverFeet) assert(f.x - coverFoot.x / 2 > coverAt.x && f.x + coverFoot.x / 2 < psuAt.x - coverGap, "A foot of the cover touches the power supply or the seam");
assert(coverRearScrew[0] - 4 > inletAt.x + inletSize.x / 2 && coverRearScrew[0] + 4 < rearSlotsFrom, "The screw of the cover touches the inlet or an air slot");
assert(coverRearScrew[0] - coverBoss.x / 2 > inletAt.x + inletCutout.x / 2 + 3 && coverRearScrew[0] + coverBoss.x / 2 < coverEnd - coverWall, "The boss of the cover touches the inlet");
for (s = stripScrews) assert(s.y - 2.9 > psuAt.y + psu.y + 1 && s.y + 3.2 < depth - wall && s.x - 4 > stripFrom.x && s.x + 4 < bodyWidth - wall, str("No room for the nut of a screw behind the power supply: ", s));
assert(min(rearBolts) >= rearRibFrom + 7 && max(rearBolts) <= depth - postDepth - 5, "A bolt is at the end of the rear rib");
for (b = concat(frontBolts, frontKeys), g = frontGussets) assert(b < g ? g - b >= 9 : b - g - gusset[1] >= 8, str("A gusset is too close to a nut or a key: ", b, " ", g));
assert(min(bossDepth - lidScrewAt, bossWidth / 2) - corrected_radius(insert_hole_radius(ruthexM3x5_7)) >= ruthexM3Wall, "Too little plastic around an insert of the lid");
assert(16 - lidThickness >= insert_length(ruthexM3x5_7) && 16 - lidThickness <= lidScrewDepth - 1, "An M3 x 16 screw does not fit the inserts of the lid");
for (s = lidScrews, w = frontWindows) assert(s.y > 20 || s.x + bossWidth / 2 <= w[0] || s.x - bossWidth / 2 >= w[1], str("An opening is under a screw of the lid: ", s));
for (s = lidScrews, w = rearWindows) assert(s.y < depth - 20 || s.x + bossWidth / 2 <= w[0] || s.x - bossWidth / 2 >= w[1], str("An opening is under a screw of the lid: ", s));
onlyPicture = part == "assembly" || part == "inside" || part == "apart" || part == "none";
assert(onlyPicture || mainsAtRear == true, "DO NOT PRINT OR CUT ANY PART YET: look on which side of the real power supply L and N are, see mainsAtRear in k3 twin bench study.scad. On the wrong side, the mains cover leaves them open");
assert(onlyPicture || measured, "DO NOT PRINT OR CUT ANY PART YET: check the holes, the size of the power supply and its terminals on the real parts first, see measured in k3 twin bench study.scad");

if (part == "assembly" || part == "inside") {
    fourParts();
    color("#8A8F94") metalSheet();
    contents(part == "assembly");
    if (part == "assembly") lift() lid();
}
else if (part == "apart") { fourParts(30); color("#8A8F94") translate([0, 0, - 40]) metalSheet(); }
else if (part == "front left") casePart(0, 0);
else if (part == "front right") casePart(1, 0);
else if (part == "rear left") casePart(0, 1);
else if (part == "rear right") casePart(1, 1);
else if (part == "mains cover") rotate([180, 0, 0]) mainsCover();
else if (part == "sheet") metalSheet();
else if (part == "sheet drawing") sheetDrawing();

module fourParts(gap = 0) for (i = [0, 1], j = [0, 1])
    color((i + j) % 2 == 0 ? "WhiteSmoke" : "Gainsboro") translate([(i - 0.5) * gap, (j - 0.5) * gap, 0]) casePart(i, j);

module contents(showCover) {
    for (i = [0, 1]) {
        translate(dutlinksAt[i]) dutlinkMockup();
        translate(k3sAt[i]) bananapi_bpi_sm10_mockup();
        color("gold") for (h = feet) translate([k3sAt[i].x + holesOffset.x + h.x, k3sAt[i].y + holesOffset.y + h.y, dutlinksAt[i].z + dutlink.z])
            cylinder(d = 5, h = stackSpacer, $fn = 6);
    }
    translate(psuAt) powerSupplyMockup();
    translate(inletAt) rotate([90, 0, 180]) iec(inlet);
    translate(piAt + [piSize.x / 2, piSize.y / 2, 0]) rotate(90) pcb(RPI3);
    color("#7A3E9D") for (p = inaAt) translate([p.x, p.y, sensorsAt.z]) cube([ina, ina, 1.6]);
    if (showCover) color("#D9822B") mainsCover();
}

// i: left or right, j: front or rear
module casePart(i, j) {
    seam = caseSeams[j];
    difference() {
        intersection() {
            caseBody();
            translate([i == 0 ? - 50 : seam, j == 0 ? - 50 : caseSeams[2], - 1])
                cube([i == 0 ? seam + 50 : bodyWidth + 50 - seam, j == 0 ? caseSeams[2] + 50 : depth + 50 - caseSeams[2], 200]);
        }
        if (i == 1 && j == 0) keys(0.1, 0.4);
    }
    if (i == 0 && j == 0) keys(0, 0);
}

module keys(sidePlay, tipPlay) for (y = frontKeys) translate([caseSeams[0], y, floorThickness + 11]) keyShape(sidePlay, tipPlay);

module caseBody() {
    difference() {
        union() {
            difference() {
                shell();
                openings();
            }
            seams();
            for (s = lidScrews) boss(s);
            at(dutlinkScrews) cylinder(d = 10, h = floorThickness + dutlinkStandoff, $fn = 40);
            at(piScrews) cylinder(d = 6.2, h = piAt.z, $fn = 40);
            at(sensorScrews) cylinder(d = 5, h = sensorsAt.z, $fn = 40);
            at(sensorRests) cylinder(d = 4, h = sensorsAt.z, $fn = 40);
        }
        translate([- 100, - 100, - 1]) cube([700, 600, floorAt + 1]);
        if (openBottom) translate([0, 0, floorAt - 1]) linear_extrude(floorThickness - floorAt + 1.01) bottomOpenings();
        boltHoles();
        at(concat(sheetScrews, stripScrews, dutlinkScrews)) cylinder(d = m3, h = 30, $fn = 30);
        at(concat(piScrews, sensorScrews)) cylinder(d = m25, h = 30, $fn = 30);
        for (s = lidScrews) bossHoles(s);
        translate([coverRearScrew[0], depth + 1, coverRearScrew[1]]) rotate([90, 0, 0]) cylinder(d = m3, h = wall + 2, $fn = 30);
    }
}

module bottomOpenings() offset(r = meshRound) offset(r = - meshRound) difference() {
    intersection() {
        union() for (a = meshAreas) translate([a[0].x, a[0].y]) square([a[1].x - a[0].x, a[1].y - a[0].y]);
        meshTriangles();
    }
    // Room for the heads, the nuts and the feet of the boards
    for (p = concat(sheetScrews, stripScrews)) translate(p) circle(r = 8, $fn = 40);
    for (p = dutlinkScrews) translate(p) circle(r = 9, $fn = 40);
    for (p = concat(piScrews, sensorScrews)) translate(p) circle(r = 6.5, $fn = 40);
    for (p = sensorRests) translate(p) circle(r = 4, $fn = 40);
}
module meshTriangles() let (h = meshSide * sqrt(3) / 2, r = (h - 1.5 * meshRib) * 2 / 3)
    for (row = [0 : ceil(depth / h)], i = [0 : ceil(bodyWidth / meshSide) + 1], up = [0, 1])
        translate([(i + (row % 2) / 2 + up / 2 - 0.5) * meshSide, row * h + h * (1 + up) / 3]) rotate(up ? - 90 : 90) circle(r = r, $fn = 3);

module at(points) for (p = points) translate([p.x, p.y, 0]) children();

module shell() {
    cube([bodyWidth, depth, floorThickness]);
    for (x = [0, bodyWidth - wall]) translate([x, 0, 0]) cube([wall, depth, wallTop]);
    translate([0, depth - wall, 0]) cube([bodyWidth, wall, wallTop]);
    translate([- earWidth, - panelThickness, 0]) cube([panelWidth, panelThickness, panelHeight]);
}

module openings() {
    difference() {
        translate([window[0].x, window[0].y, 0]) cube([window[1].x - window[0].x, window[1].y - window[0].y, floorThickness + 0.01]);
        translate([stripFrom.x, stripFrom.y, - 1]) cube([bodyWidth, depth, floorThickness + 2]);
    }
    // Without the lowest hole: the case starts above the sheet, so less than 1 mm of plastic would be left below it
    for (side = [- 1, 1], z = [38.1, 50.8, 82.55]) hull() for (dx = [- 2, 2])
        translate([bodyWidth / 2 + side * 465.1 / 2 + dx, 1, z - 0.4]) rotate([90, 0, 0]) cylinder(d = 6.5, h = panelThickness + 2, $fn = 40);
    for (w = frontWindows) opening(w, - panelThickness, panelThickness, floorThickness + 4, 12);
    for (w = rearWindows) opening(w, depth - wall, wall, floorThickness + 8, 8);
    for (x = frontAirAt) opening([x, x + 5], - panelThickness, panelThickness, floorThickness + 5, 2);
    for (x = rearSlotsAt) opening([x, x + 5], depth - wall, wall, floorThickness + 8, 2);
    for (y = sideSlotsAt) translate([bodyWidth - wall, 0, 0]) mirror([1, - 1, 0]) opening([y, y + 5], 0, wall, floorThickness + 8, 2);
    translate([inletAt.x - inletCutout.x / 2 - 0.2, depth - 10, inletAt.z - inletCutout.y / 2 - 0.2]) cube([inletCutout.x + 0.4, 20, inletCutout.y + 0.4]);
    for (side = [- 1, 1]) translate([inletAt.x + side * iec_pitch(inlet) / 2, depth - 10, inletAt.z]) rotate([- 90, 0, 0]) cylinder(d = m3, h = 20, $fn = 30);
    translate([piAt.x - 1, depth - 10, floorThickness + 4]) cube([piSize.x + 2, 20, 24]);
}

// The upper corners slope at 45 degrees, so that less of the upper edge hangs in the air while it is printed
module opening(x, y, thickness, from, maxSlope) let (slope = min(maxSlope, (x[1] - x[0]) / 2 - 0.5)) translate([0, y + thickness + 1, 0]) rotate([90, 0, 0]) linear_extrude(thickness + 2)
    polygon([[x[0], from], [x[1], from], [x[1], openingsTop - slope], [x[1] - slope, openingsTop], [x[0] + slope, openingsTop], [x[0], openingsTop - slope]]);

module seams() {
    // Front
    translate([caseSeams[0] - rib, 0, 0]) cube([2 * rib, frontSeamEnd, floorThickness + ribHeight]);
    translate([caseSeams[0] - rib, 0, 0]) cube([2 * rib, postDepth, wallTop]);
    for (y = frontGussets, side = [- 1, 1]) translate([caseSeams[0] + side * (rib - 0.01), y + gusset[1], floorThickness - 0.01]) rotate([90, 0, 0])
        linear_extrude(gusset[1]) polygon([[0, 0], [side * gusset[0], 0], [0, gusset[2]]]);
    // Rear
    translate([caseSeams[1] - rib, rearRibFrom, 0]) cube([2 * rib, depth - rearRibFrom, floorThickness + ribHeight]);
    translate([caseSeams[1] - rib, depth - postDepth, 0]) cube([2 * rib, postDepth, wallTop]);
    // Between front and rear, at the side walls
    for (x = [0, bodyWidth - wall - sideFlange]) translate([x, caseSeams[2] - rib, 0]) cube([wall + sideFlange, 2 * rib, wallTop]);
}

module boltHoles() {
    for (b = concat([for (y = frontBolts) [y, floorThickness + 11]], [for (z = postBolts) [10, z]]))
        translate([caseSeams[0], b[0], b[1]]) rotate([0, 90, 0]) cylinder(d = m4, h = 40, center = true, $fn = 40);
    for (b = concat([for (y = rearBolts) [y, floorThickness + 11]], [for (z = postBolts) [depth - 11, z]])) translate([caseSeams[1], b[0], b[1]]) rotate([0, 90, 0]) {
        cylinder(d = m4, h = 30, center = true, $fn = 40);
        translate([0, 0, rib - 2.3]) cylinder(d1 = m4, d2 = m4 + 4.62, h = 2.31, $fn = 40);
    }
    for (x = [wall + 7.5, bodyWidth - wall - 7.5], z = sideBolts) translate([x, caseSeams[2], z]) rotate([90, 0, 0]) cylinder(d = m4, h = 30, center = true, $fn = 40);
}

// Direction from a wall to a screw of the lid
function inward(s) = s.y < 20 ? 0 : s.y > depth - 20 ? 180 : s.x < 20 ? - 90 : 90;
// Under a screw of the lid, on the wall, with a slope below
module bossPlace(s) translate([s.x, s.y, 0]) rotate(inward(s)) translate([0, - lidScrewAt, 0]) children();
module boss(s) intersection() {
    cube([bodyWidth, depth, wallTop]);
    bossPlace(s) hull() {
        translate([- bossWidth / 2, 0, wallTop - 9]) cube([bossWidth, bossDepth, 9]);
        translate([- bossWidth / 2, 0, wallTop - 9 - bossDepth]) cube([bossWidth, 0.1, 9]);
    }
}
// M3 x 16 from above, into a heat-set insert that is level with the top of the block. The hole goes on below it, for the
// end of the screw
module bossHoles(s) bossPlace(s) translate([0, lidScrewAt, wallTop]) {
    translate([0, 0, - insertDepth]) poly_cylinder(r = insert_hole_radius(ruthexM3x5_7), h = insertDepth + 10);
    translate([0, 0, - lidScrewDepth]) cylinder(d = m3, h = lidScrewDepth, $fn = 30);
}

module mainsCover() difference() {
    union() {
        translate([coverAt.x, coverFront, coverAt.z]) difference() {
            cube(coverSize);
            translate([coverWall, coverWall, - 1]) cube([coverSize.x - 2 * coverWall, coverSize.y, coverSize.z - coverWall + 1]);
        }
        translate([coverRearScrew[0] - coverBoss.x / 2, depth - wall - coverClearance - coverBoss.y, coverAt.z + coverHeight - coverBoss.z]) cube(coverBoss);
        // The narrow leg behind the power supply is thicker than the walls
        translate([coverEnd - 6, psuAt.y + psu.y, coverAt.z]) cube([6, depth - wall - coverClearance - psuAt.y - psu.y, coverHeight]);
        // Slopes above the feet, because the cover is printed upside down
        for (f = coverFeet) translate([f.x - coverFoot.x / 2, coverFront - coverFoot.y, coverAt.z]) hull() {
            cube([coverFoot.x, coverFoot.y + 1, coverFoot.z]);
            translate([0, coverFoot.y, 0]) cube([coverFoot.x, 1, coverFoot.z + coverFoot.y]);
        }
    }
    // The power supply: low at the terminals, full height from its metal lid on
    translate(psuAt - [coverGap, coverGap, 1]) cube([psu.x, psu.y + 2 * coverGap, terminalsTop + coverGap + 1]);
    translate(psuAt + [lidEdge - coverGap, - coverGap, - 1]) cube([psu.x, psu.y + 2 * coverGap, psu.z + coverGap + 1]);
    for (f = coverFeet) translate([f.x, f.y, 0]) {
        cylinder(d = m3, h = 20, $fn = 30);
        translate([0, 0, coverAt.z + coverFoot.z]) cylinder(d = 9, h = 40, $fn = 40);
    }
    translate([coverRearScrew[0], depth - wall, coverRearScrew[1]]) rotate([90, 0, 0]) {
        cylinder(d = m3, h = coverBoss.y - 1.5, $fn = 30);
        // A corner first, towards the inlet
        translate([0, 0, coverClamp + coverClearance]) rotate(180) {
            cylinder(d = m3Nut / cos(30), h = 2.8, $fn = 6);
            translate([0, - m3Nut / 2, 0]) cube([20, m3Nut, 2.8]);
        }
    }
}

module metalSheet() translate([0, 0, 0]) linear_extrude(sheetThickness) sheetDrawing();
module sheetDrawing() difference() {
    translate([1, 1]) square([bodyWidth - 2, depth - 2]);
    if (openBottom) offset(r = sheetBack) bottomOpenings();
    for (p = concat(sheetScrews, stripScrews, dutlinkScrews, psuScrews, coverFeet)) translate(p) circle(d = m3, $fn = 30);
    for (p = concat(piScrews, sensorScrews)) translate(p) circle(d = m25, $fn = 30);
    translate(earthBolt) circle(d = earthStudHole, $fn = 30);
    translate(clipStud) circle(d = clipStudHole, $fn = 30);
}

// Lid for the 2U case of two K3 boards ("k3 twin bench study.scad"), made of links: a ring around each fan and
// triangles everywhere else, like a space frame or the ribs of an aircraft part. It leaves most of the top open.
//
// Four parts. Where a link crosses a cut, both parts are half as thick and one M3 screw holds them together. Two parts
// are printed as they lie, the other two upside down, so none needs supports.
//
// The lid does not replace the closed cover over the mains terminals.
//
// DRAFT, NOT PRINTED, NOT TESTED. The case it is screwed to is not drawn yet, only its study, where nothing is measured.
use <k3 twin bench study.scad>

part = "assembly"; // ["assembly", "apart", "front left", "front right", "rear left", "rear right", "none"]

// From the study, so that both always agree
lidSize = benchBody();
lidThickness = benchLidThickness();
wallTop = benchPanelHeight() - lidThickness; // the lid lies on the side and rear walls, behind the front panel
cover = benchCover(); // closed cover of the mains: corner, size
coverTop = cover[0].z + cover[1].z;
linkWidth = 8;
borderWidth = 13;
// Middle of each fan: corner of the K3 in the study plus the place of the fan in "bananapi bpi-sm10 mockup.scad"
k3sAt = benchK3s();
fanOnK3 = [48.4, 58.7];
fans = [for (k = k3sAt) [k.x, k.y] + fanOnK3];
fanHole = 88;
rounding = 12;
// Seams planned for the case: at the front, at the rear, and across it on both sides. The room on both sides is the one
// of "k3 twin bench seam test.scad" for ribs and gussets, and 5 mm for the boss of a screw. Only the front seam has this
// shape. The other two are PROVISIONAL: the cover of the mains, the DUTLinks and an opening leave them less room, so
// their shape and place are still open. Once the case is drawn, take the seams from it and check the screws again
caseSeams = [198, 145, 222];
seamRoom = 19 + 5;
cut = [230, 260];
lap = 9; // on each side of a cut
lapPlay = 0.2; // between the ends of two parts
padDiameter = 17;
m3 = 3.4;
// Countersunk screws, M3 x 8 in the joints, with the nut in a pocket below: nothing sticks out of the lid
headDiameter = 6.6;
nutWidth = 5.7;
nutDepth = 2.6;
plate = 290; // largest side of a part, the printer has 300 mm

b = 8; // middle of the border, where the screws to the case go
right = lidSize.x - b;
rear = lidSize.y - b;
nodes = [
    [b, b], [95, b], [201, b], [305, b], [right, b],
    [b, 137], [201, 137], [right, 137],
    [b, 215], [95, 215], [201, 215], [305, 215], [right, 215],
    [b, rear], [52, rear], [125, rear], [201, rear], [352, rear], [right, rear]];
border = [[0, 1], [1, 2], [2, 3], [3, 4], [4, 7], [7, 12], [12, 18], [18, 17], [17, 16], [16, 15], [15, 14], [14, 13], [13, 8], [8, 5], [5, 0]];
links = [
    [2, 6], [6, 10], [8, 9], [9, 10], [10, 11], [11, 12],
    [8, 14], [14, 9], [9, 15], [15, 10], [10, 16], [16, 11], [11, 17], [17, 12]];
spokes = [[0, 1, 2, 5, 6, 8, 9, 10], [2, 3, 4, 6, 7, 10, 11, 12]];
// Screws to the case, in the band below the lid that the study keeps closed
screwsFront = [b, 90, 165, 250, 340, right];
screwsRear = [b, 52, 110, 268, 352, right];
screwsSide = [70, 137, 190, 295];
caseScrews = concat([for (x = screwsFront) [x, b]], [for (x = screwsRear) [x, rear]], [for (y = screwsSide, x = [b, right]) [x, y]]);

// [from, to] of every straight piece. The spokes end in the middle of the ring
ringRadius = fanHole / 2 + linkWidth / 2;
function onRing(f, n) = fans[f] + ringRadius * (nodes[n] - fans[f]) / norm(nodes[n] - fans[f]);
segments = concat(
    [for (e = concat(border, links)) [nodes[e[0]], nodes[e[1]]]],
    [for (f = [0, 1], n = spokes[f]) [onRing(f, n), nodes[n]]]);
function crossing(s, axis) = (s[0][axis] - cut[axis]) * (s[1][axis] - cut[axis]) < 0
    ? [s[0] + (s[1] - s[0]) * (cut[axis] - s[0][axis]) / (s[1][axis] - s[0][axis])] : [];
joints = [for (axis = [0, 1], s = segments) each crossing(s, axis)];

echo("Free below the lid, above the cover and the fans", wallTop - coverTop, wallTop - benchK3Top());
assert(wallTop - coverTop >= 2, "The lid is too thick for the cover of the mains");
assert(lidThickness / 2 - nutDepth >= 1.2 && lidThickness / 2 >= headDiameter / 2 - m3 / 2 + 1.5, "A joint is too thin for the nut or for the head");
echo(SCREWS = caseScrews);
echo(NODES = nodes);
echo(EDGES = concat(border, links));
echo(SPOKES = spokes);
echo(JOINTS = joints);
screws = concat(joints, caseScrews);
for (i = [0:len(screws) - 1], j = [i + 1:1:len(screws) - 1])
    assert(norm(screws[i] - screws[j]) >= 11, str("Two screws are too close: ", screws[i], screws[j]));
for (f = fans, axis = [0, 1]) assert(abs(f[axis] - cut[axis]) > fanHole / 2 + linkWidth + lap, str("A ring is cut: ", f));
for (j = joints, f = fans) assert(norm(j - f) >= fanHole / 2 + 7, str("A screw is in a ring: ", j));
for (j = joints) assert(min([for (axis = [0, 1]) max(abs(j[axis] - cut[axis]), 0)]) < 0.001
    && max([for (axis = [0, 1]) abs(j[axis] - cut[axis])]) > lap + padDiameter / 2, str("A joint is on both cuts: ", j));
for (s = caseScrews) {
    for (axis = [0, 1]) assert(abs(s[axis] - cut[axis]) > lap + 4, str("A screw to the case is in a joint: ", s));
    assert(s.y > b && s.y < rear || abs(s.x - caseSeams[s.y == b ? 0 : 1]) >= seamRoom, str("A screw to the case is on a seam: ", s));
    assert(abs(s.y - caseSeams[2]) >= seamRoom, str("A screw to the case is on a seam: ", s));
    assert(s.x < cover[0].x - 5 || s.x > cover[0].x + cover[1].x + 5 || s.y < cover[0].y - 5, str("A screw to the case is above the cover of the mains: ", s));
}
partSizes = [cut + [lap, lap], lidSize - cut + [lap, lap]];
echo("Largest sides of the parts", partSizes);
assert(max(partSizes[0].x, partSizes[0].y, partSizes[1].x, partSizes[1].y) <= plate, "A part is too large for the printer");

if (part == "assembly") { bench(); lift() lid(); }
else if (part == "apart") lid(20);
else if (part == "front left") lidPart(0, 0);
else if (part == "front right") upsideDown() lidPart(1, 0);
else if (part == "rear left") upsideDown() lidPart(0, 1);
else if (part == "rear right") lidPart(1, 1);

module lift() translate([0, 0, wallTop]) children();
module upsideDown() translate([0, lidSize.y, lidThickness]) rotate([180, 0, 0]) children();

module lid(gap = 0) for (i = [0, 1], j = [0, 1])
    color((i + j) % 2 == 0 ? "#D9822B" : "#E8B04A") translate([i * gap, j * gap, 0]) lidPart(i, j);

// i: left or right, j: front or rear. The lower half of a joint belongs to front left and rear right
module lidPart(i, j) {
    low = (i + j) % 2 == 0;
    half = lidThickness / 2;
    difference() {
        union() {
            linear_extrude(lidThickness) intersection() { outline(); area(i, j, - lap - lapPlay); }
            translate([0, 0, low ? 0 : half]) linear_extrude(half) intersection() { outline(); area(i, j, lap); }
        }
        for (s = screws) translate([s.x, s.y, 0]) {
            translate([0, 0, - 1]) cylinder(d = m3, h = lidThickness + 2, $fn = 30);
            sink = (headDiameter - m3) / 2;
            translate([0, 0, lidThickness - sink]) cylinder(d1 = m3, d2 = headDiameter + 0.02, h = sink + 0.01, $fn = 40);
        }
        for (s = joints) translate([s.x, s.y, - 1]) cylinder(d = nutWidth / cos(30), h = nutDepth + 1, $fn = 6);
    }
}

// The quarter of a part, larger by this much at the cuts
module area(i, j, more) {
    from = [i == 0 ? - 1 : cut.x - more, j == 0 ? - 1 : cut.y - more];
    to = [i == 0 ? cut.x + more : lidSize.x + 1, j == 0 ? cut.y + more : lidSize.y + 1];
    translate(from) square(to - from);
}

module outline() intersection() {
    square(lidSize);
    difference() {
        offset(r = - rounding, $fn = 60) offset(r = rounding, $fn = 60) {
            difference() {
                square(lidSize);
                translate([borderWidth, borderWidth]) square(lidSize - 2 * [borderWidth, borderWidth]);
            }
            for (s = segments) hull() for (p = s) translate(p) circle(d = linkWidth, $fn = 24);
            for (p = joints) translate(p) circle(d = padDiameter, $fn = 48);
            for (f = fans) translate(f) circle(d = fanHole + 2 * linkWidth, $fn = 90);
        }
        for (f = fans) translate(f) circle(d = fanHole, $fn = 90);
    }
}

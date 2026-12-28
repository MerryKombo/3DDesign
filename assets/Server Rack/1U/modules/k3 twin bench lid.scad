// Lid for the 2U case of two K3 boards ("k3 twin bench study.scad"), made of links: a ring around each fan and
// triangles everywhere else, like a space frame or the ribs of an aircraft part. It leaves most of the top open.
//
// Four parts. Where a link crosses a cut, both parts are half as thick and one M3 screw holds them together. Two parts
// are printed as they lie, the other two upside down, so none needs supports.
//
// The lid does not replace the closed cover over the mains terminals.
//
// DRAFT, NOT PRINTED, NOT TESTED. The case it is screwed to is not drawn yet, and the places of the fans come from the
// study, where nothing is measured.
use <k3 twin bench study.scad>

part = "assembly"; // ["assembly", "apart", "front left", "front right", "rear left", "rear right", "none"]

lidSize = [440, 350]; // body of the case in the study
lidThickness = 8;
caseHeight = 2 * 44.45 - 0.79; // the lid lies inside this height
linkWidth = 8;
borderWidth = 13;
// Middle of each fan: corner of the K3 in the study plus the place of the fan in "bananapi bpi-sm10 mockup.scad"
k3sAt = [[46.18, 78.86], [256.18, 78.86]];
fanOnK3 = [48.4, 58.7];
fans = [for (k = k3sAt) k + fanOnK3];
fanHole = 88;
rounding = 12;
// The seams of the case are at about x = 198 in front, x = 145 at the rear, and y = 222
cut = [230, 260];
lap = 9; // on each side of a cut
lapPlay = 0.2; // between the ends of two parts
padDiameter = 17;
m3 = 3.4;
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
// Not at node 2, above a seam of the case, and not at node 16, above the cover of the mains
caseScrews = [0, 1, 3, 4, 5, 7, 8, 12, 13, 14, 15, 17, 18];

// [from, to] of every straight piece. The spokes end in the middle of the ring
ringRadius = fanHole / 2 + linkWidth / 2;
function onRing(f, n) = fans[f] + ringRadius * (nodes[n] - fans[f]) / norm(nodes[n] - fans[f]);
segments = concat(
    [for (e = concat(border, links)) [nodes[e[0]], nodes[e[1]]]],
    [for (f = [0, 1], n = spokes[f]) [onRing(f, n), nodes[n]]]);
function crossing(s, axis) = (s[0][axis] - cut[axis]) * (s[1][axis] - cut[axis]) < 0
    ? [s[0] + (s[1] - s[0]) * (cut[axis] - s[0][axis]) / (s[1][axis] - s[0][axis])] : [];
joints = [for (axis = [0, 1], s = segments) each crossing(s, axis)];

// The highest things below the lid in the study: the cover of the mains, then the fans of the K3
coverTop = 76;
fanTop = 65.5;
echo("Free below the lid, above the cover and the fans", caseHeight - lidThickness - coverTop, caseHeight - lidThickness - fanTop);
assert(caseHeight - lidThickness - coverTop >= 2, "The lid is too thick for the cover of the mains");
echo(NODES = nodes);
echo(EDGES = concat(border, links));
echo(SPOKES = spokes);
echo(JOINTS = joints);
screws = concat(joints, [for (i = caseScrews) nodes[i]]);
for (i = [0:len(screws) - 1], j = [i + 1:1:len(screws) - 1])
    assert(norm(screws[i] - screws[j]) >= 11, str("Two screws are too close: ", screws[i], screws[j]));
for (j = joints, f = fans) assert(norm(j - f) >= fanHole / 2 + 7, str("A screw is in a ring: ", j));
for (j = joints) assert(min([for (axis = [0, 1]) max(abs(j[axis] - cut[axis]), 0)]) < 0.001
    && max([for (axis = [0, 1]) abs(j[axis] - cut[axis])]) > lap + padDiameter / 2, str("A joint is on both cuts: ", j));
for (i = caseScrews, axis = [0, 1]) assert(abs(nodes[i][axis] - cut[axis]) > lap + 4, str("A screw to the case is in a joint: ", nodes[i]));
partSizes = [cut + [lap, lap], lidSize - cut + [lap, lap]];
echo("Largest sides of the parts", partSizes);
assert(max(partSizes[0].x, partSizes[0].y, partSizes[1].x, partSizes[1].y) <= plate, "A part is too large for the printer");

if (part == "assembly") { bench(); lift() lid(); }
else if (part == "apart") lid(20);
else if (part == "front left") lidPart(0, 0);
else if (part == "front right") upsideDown() lidPart(1, 0);
else if (part == "rear left") upsideDown() lidPart(0, 1);
else if (part == "rear right") lidPart(1, 1);

module lift() translate([0, 0, caseHeight - lidThickness]) children();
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
        for (s = screws) translate([s.x, s.y, - 1]) cylinder(d = m3, h = lidThickness + 2, $fn = 30);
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

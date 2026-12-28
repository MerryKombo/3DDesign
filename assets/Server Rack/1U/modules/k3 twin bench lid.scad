// Lid for the 2U case of two K3 boards ("k3 twin bench study.scad"), made of links: a ring around each fan and
// triangles everywhere else, like a space frame or the ribs of an aircraft part. It leaves most of the top open.
//
// Four parts, held together by the screws of their joints. The shapes come from "parts/link lid.scad", this file only
// says where the links, fans, cuts and screws are.
//
// The lid does not replace the closed cover over the mains terminals.
//
// DRAFT, NOT PRINTED, NOT TESTED. Nothing of the case below ("k3 twin bench case.scad") is measured.
use <../parts/link lid.scad>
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
// shape, the others are narrower
caseSeams = benchSeams();
seamRoom = 19 + 5;
cut = [230, 260];
m3 = 3.4;
headDiameter = 6.6;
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
// Ten. Calculated for all choices of 8 to 20: at its weakest point the lid bends 2 % more with ten than with twenty, and 8 % more with eight
screwsFront = [b, 90, 250, right];
screwsRear = [b, 110, 268, right];
screwsSide = [190];
caseScrews = concat([for (x = screwsFront) [x, b]], [for (x = screwsRear) [x, rear]], [for (y = screwsSide, x = [b, right]) [x, y]]);

twinLid = [
    ["size", lidSize], ["thickness", lidThickness], ["linkWidth", linkWidth], ["borderWidth", borderWidth], ["rounding", rounding],
    ["nodes", nodes], ["border", border], ["links", links], ["rings", [for (i = [0, 1]) [fans[i], fanHole, spokes[i]]]],
    ["cutsX", [cut.x]], ["cutsY", [cut.y]], ["screws", caseScrews], ["plate", plate],
    ["screwHole", m3], ["headDiameter", headDiameter], ["nutDepth", nutDepth],
    ["keepFree", [
        ["on the front seam", [caseSeams[0] - seamRoom, 0], [caseSeams[0] + seamRoom, 2 * b]],
        ["on the rear seam", [caseSeams[1] - seamRoom, rear - b], [caseSeams[1] + seamRoom, lidSize.y]],
        ["on the seam between front and rear", [0, caseSeams[2] - seamRoom], [lidSize.x, caseSeams[2] + seamRoom]],
        ["above the cover of the mains", [cover[0].x - 5, cover[0].y - 5], [cover[0].x + cover[1].x + 5, lidSize.y]]]]];

// The rings, the screws and the size come from the study
assert(benchConfirmed() || part == "assembly" || part == "apart" || part == "none", "DO NOT PRINT THE LID YET: check the real parts first, see measured and mainsAtRear in k3 twin bench study.scad");
echo("Free below the lid, above the cover and the fans", wallTop - coverTop, wallTop - benchK3Top());
assert(wallTop - coverTop >= 2, "The lid is too thick for the cover of the mains");
echo(SCREWS = caseScrews);
echo(NODES = nodes);
echo(EDGES = concat(border, links));
echo(SPOKES = spokes);
echo(JOINTS = linkLidJoints(twinLid));
echo("Sizes of the parts", [for (i = [0, 1], j = [0, 1]) linkLidPartSize(twinLid, i, j)]);
linkLidCheck(twinLid);

if (part == "assembly") { bench(); lift() lid(); }
else if (part == "apart") lid(20);
else if (part == "front left") linkLidPrint(twinLid, 0, 0);
else if (part == "front right") linkLidPrint(twinLid, 1, 0);
else if (part == "rear left") linkLidPrint(twinLid, 0, 1);
else if (part == "rear right") linkLidPrint(twinLid, 1, 1);

// For the case
function benchLidScrews() = caseScrews;
function lidBorder() = b;

module lift() translate([0, 0, wallTop]) children();
module lid(gap = 0) linkLid(twinLid, gap);

// Lid for the 2U case of one K3 board ("k3 bench case.scad"), made of links: a ring around the fan of the K3 and mostly
// triangles everywhere else. It lies between the walls of the case and is as high as its front panel.
//
// Two parts. Their cut is not above the seam of the case, so the lid also ties the two halves of the case together.
//
// The lid does not replace the closed cover over the mains terminals.
//
// DRAFT, NOT PRINTED, NOT TESTED. Nothing of the case below is measured.
use <../parts/link lid.scad>
use <k3 bench case.scad>

part = "assembly"; // ["assembly", "apart", "left", "right", "none"]

lidSize = [lidRoom().x, lidRoom().y];
b = 8; // middle of the border, where the screws to the case go
right = lidSize.x - b;
rear = lidSize.y - b;
caseScrews = lidScrewPlaces();
fan = lidFan();
fanHole = 88;
// Links end where the screws are, where they can
leftScrew = caseScrews[1];
rightScrew = caseScrews[4];
rearScrews = [caseScrews[5].x, caseScrews[6].x];
nodes = [
    [b, b], [110, b], [fan.x, b], [345, b], [right, b],
    [b, rear], [rearScrews[0], rear], [fan.x, rear], [rearScrews[1], rear], [right, rear],
    [b, leftScrew.y], [right, rightScrew.y], [95, leftScrew.y], [345, 110]];
border = [[0, 1], [1, 2], [2, 3], [3, 4], [4, 11], [11, 9], [9, 8], [8, 7], [7, 6], [6, 5], [5, 10], [10, 0]];
links = [[12, 0], [12, 1], [12, 10], [12, 5], [12, 6], [13, 3], [13, 4], [13, 11], [13, 9], [13, 8]];
spokes = [1, 2, 3, 13, 8, 7, 6, 12];
mains = lidMains();

benchLid = [
    ["size", lidSize], ["thickness", lidRoom().z], ["nodes", nodes], ["border", border], ["links", links],
    ["rings", [[fan, fanHole, spokes]]], ["cutsX", [160]], ["screws", caseScrews],
    ["keepFree", [["above the cover of the mains", mains[0], mains[1]]]]];

echo("Free below the lid, above the cover and the fan", lidAboveCover(), lidAboveFan());
echo("Sizes of the parts", linkLidPartSize(benchLid, 0, 0), linkLidPartSize(benchLid, 1, 0));
echo(SCREWS = caseScrews);
echo(NODES = nodes);
echo(EDGES = concat(border, links));
echo(SPOKES = [spokes]);
echo(JOINTS = linkLidJoints(benchLid));
linkLidCheck(benchLid);
// The ring, the screws and the size come from the case
assert(caseMeasured() || (part != "left" && part != "right"), "DO NOT PRINT THE LID YET: measure the real parts first, see measured in k3 bench case.scad");

if (part == "assembly") { assembly(); translate(lidPlace()) lid(); }
else if (part == "apart") lid(20);
else if (part == "left") linkLidPrint(benchLid, 0, 0);
else if (part == "right") linkLidPrint(benchLid, 1, 0);

module lid(gap = 0) linkLid(benchLid, gap);

// Test block for M3 heat-set inserts in the posts that hold the lids of the K3 cases: four posts with four sizes of holes.
// Melt an insert into each post, screw the two small pieces on, and see which hole holds best.
//
// NOT PRINTED, NOT TESTED.
part = "print"; // ["print", "assembly", "section", "block", "lid", "pull", "none"]

// The insert: ruthex RX-M3x5.7, sizes from the data sheet of the RX series of 2022-08-15 (d1, L, W min., d3).
// NOT MEASURED on the real inserts
insertDiameter = 4.6;
insertLength = 5.7;
insertWall = 1.6;     // least plastic around the hole
insertHole = 4.0;     // recommended by the maker
holeDepth = insertLength + 1; // least depth of the hole

holes = [3.9, 4.0, 4.1, 4.2];

// The posts, from lidBoss() and lidBossHoles() in "k3 bench case.scad"
post = [11, 12.5, 9]; // width, depth from the wall, height
screwAt = 8.3;        // from the inside of the wall
screwDepth = 9.5;     // of the hole for the screw, from the top
m3 = 3.4;
lidThickness = 8;     // and the screws are M3 x 16

// Chosen here
base = 3;
wall = 3;
gap = 5;              // between the posts, so that each one gets hot alone
label = 7;            // strip in front of the posts, with the size of the hole
headDiameter = 6.6;   // countersunk, as in "../parts/link lid.scad"
piece = 14;
recess = [7, 1.5];    // diameter, depth. Below the piece "pull" the insert can move up

pitch = post.x + gap;
size = [len(holes) * pitch + gap, wall + post.y + label, base + post.z];
screwLength = 16;
$fn = 60;

echo(SIZE = size, "Least plastic around a hole", min(post.x / 2, post.y - screwAt) - max(holes) / 2);
assert(min(post.x / 2, post.y - screwAt) - max(holes) / 2 >= insertWall, "Too little plastic around the insert");
assert(max(holes) < insertDiameter - 0.2, "The insert has nothing to melt into");
assert(screwLength - lidThickness >= insertLength, "The screw does not reach through the insert");
assert(screwLength - lidThickness <= screwDepth - 1, "The screw touches the bottom of its hole");
assert(screwDepth <= size.z - 1.5, "The hole goes through the base");
assert(recess[0] > insertDiameter + 1 && recess[0] <= post.x - 3, "The recess does not fit the insert or the post");

if (part == "print") { block(); pieces(); }
else if (part == "assembly") { block(); on(0) lid(); on(2) pull(); }
else if (part == "section") difference() {
    union() { block(); on(0) lid(); on(2) pull(); }
    translate([- 1, - 50, - 1]) cube([200, 50 + screwY, 50]);
}
else if (part == "block") block();
else if (part == "lid") lid();
else if (part == "pull") pull();

function postX(i) = gap + post.x / 2 + i * pitch;
screwY = label + post.y - screwAt; // the wall is at the rear
module on(i) translate([postX(i), screwY, size.z]) children();
module pieces() {
    translate([postX(0), - piece / 2 - 5, 0]) lid();
    // Upside down, so that the recess needs no support
    translate([postX(2), - piece / 2 - 5, lidThickness]) rotate([180, 0, 0]) pull();
}

module block() difference() {
    union() {
        cube([size.x, size.y, base]);
        translate([0, size.y - wall, 0]) cube([size.x, wall, size.z]);
        for (i = [0:len(holes) - 1]) translate([postX(i) - post.x / 2, label, 0]) cube([post.x, post.y + 0.1, size.z]);
    }
    for (i = [0:len(holes) - 1]) translate([postX(i), screwY, size.z]) {
        translate([0, 0, - holeDepth]) cylinder(d = holes[i], h = holeDepth + 1);
        translate([0, 0, - screwDepth]) cylinder(d = m3, h = screwDepth);
    }
    for (i = [0:len(holes) - 1]) translate([postX(i), label / 2, base - 0.6])
        linear_extrude(1) text(holes[i] == round(holes[i]) ? str(holes[i], ".0") : str(holes[i]), size = 4.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// A piece of lid, as in the case
module lid() difference() {
    translate([- piece / 2, - piece / 2, 0]) cube([piece, piece, lidThickness]);
    translate([0, 0, - 1]) cylinder(d = m3, h = lidThickness + 2);
    translate([0, 0, lidThickness - (headDiameter - m3) / 2]) cylinder(d1 = m3, d2 = headDiameter + 0.02, h = (headDiameter - m3) / 2 + 0.01);
}
module pull() difference() {
    lid();
    translate([0, 0, - 0.01]) cylinder(d = recess[0], h = recess[1]);
}

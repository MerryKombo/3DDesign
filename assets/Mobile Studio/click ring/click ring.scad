// A ring for the plate of a lazy Susan that clicks every 10 degrees, to take photos at equal angles. See README.md
//
// The ring lies on the edge of the plate and turns with it. The clicker stands on the table beside it:
// its nose, at the end of a flat spring, falls into the notches of the ring.
//
// Center of the plate at the origin, table at z = 0, clicker on the +y side.

// "assembly", or a part to print: "ring" (or one piece of it), "clicker", "stand", "fit test"
part = "assembly";
// Set to true when the sizes of the lazy Susan below are the ones of yours
measured = false;
partsToPrint = ["ring", "clicker", "stand", "fit test"];

/* [Lazy Susan] */
// Not measured, a guess
plateDiameter = 250;
// Top of the plate above the table. Not measured, a guess
plateHeight = 40;

/* [Printer] */
// Usable side of a square bed. The ring is cut in equal pieces when it is larger
bed = 220;

/* [Clicks] */
// One turn
clicks = 36;
notchDepth = 2.2;       // V of 90 degrees
noseRadius = 2;
// How far the spring is still bent when the nose is in a notch
preload = 1;
springLength = 40;
// Thicker is a harder click
springThickness = 2;

/* [Ring] */
play = 0.3;             // around the plate
lipWidth = 14;          // on the plate
lipThickness = 2.4;
skirtHeight = 10;       // below the top of the plate
skirtThickness = 5;
engraving = 0.6;
tongue = [6, 7];        // length, width
jointPlay = 0.1;        // on each side, between two pieces

/* [Clicker and stand] */
clickerHeight = 8;
noseLength = 4;         // from the tip to the spring
gap = 4;                // behind the spring
bodyDepth = 18;
adjustment = 4;         // the clicker moves this much to the plate and away from it
m4Hole = 4.5;
m4NutWidth = 7.3;       // across flats
m4NutHeight = 3.4;
deckThickness = 6;
footThickness = 5;
footDepth = 60;
standWall = 5;
nutRoom = 6;            // under the stand, to put the nuts in

$fn = 64;
e = 0.01;

innerRadius = plateDiameter / 2 + play;
outerRadius = innerRadius + skirtThickness;
step = 360 / clicks;
notchBottom = outerRadius - notchDepth;
// A round nose does not reach the bottom of the V
noseTip = notchBottom + noseRadius * (sqrt(2) - 1);
clickDepth = outerRadius - noseTip;
springBend = preload + clickDepth + play;

bodyStart = noseLength + springThickness + gap;
deckStart = bodyStart + 1;
screwY = bodyStart + bodyDepth / 2;
screwX = [- springLength, 0];
deckTop = plateHeight - clickerHeight;
bodyX = [- springLength - 9, 9];
wallY = screwY + 9;

// Equal pieces, each with a whole number of clicks
pieces = [for (n = [1, 2, 3, 4, 6]) if (clicks % n == 0 && pieceSize(n) <= bed) n];
function pieceSize(n) = n == 1 ? 2 * outerRadius : n == 2 ? 2 * outerRadius + tongue.x : 2 * outerRadius * sin(180 / n) + tongue.x;

assert(clicks % 1 == 0 && clicks >= 4, "clicks must be a whole number, at least 4");
assert(len(pieces) > 0, "The ring does not fit on the bed, not even in six pieces");
assert(2 * PI * outerRadius / clicks > 2 * notchDepth + 4, "The notches are too close to each other");
assert(springBend < gap, "The spring touches the body before the nose is out of the notch");
assert(1.5 * springThickness * springBend / pow(springLength, 2) < 0.01, "The spring bends too much: make it longer or thinner");
assert(skirtThickness - notchDepth >= 2, "The ring is too thin behind the notches");
assert(deckTop - deckThickness - footThickness >= nutRoom, "The plate is too low for this stand");
assert(measured || len([for (p = partsToPrint) if (p == part) p]) == 0, "Measure your lazy Susan first, put its sizes in this file and set measured = true");

echo(str("Pieces of the ring: ", pieces[0], ". Spring bent by ", springBend, " mm at most"));

if (part == "ring") rotate([180, 0, 0]) translate([0, 0, - lipThickness]) ringPiece(pieces[0]);
else if (part == "clicker") clicker();
else if (part == "stand") rotate([0, - 90, 0]) translate([- bodyX[0], 0, 0]) stand();
else if (part == "fit test") rotate([180, 0, 0]) translate([0, 0, - lipThickness]) sector(4 * step) ring();
else if (part == "assembly") assembly();
else assert(part == "none", str("There is no part called ", part));

module assembly() {
    color("BurlyWood") plate();
    color("SteelBlue") translate([0, 0, plateHeight]) ring();
    translate([0, noseTip, 0]) {
        color("Orange") translate([0, 0, deckTop]) clicker();
        color("DimGray") stand();
    }
}

module plate() {
    translate([0, 0, plateHeight - 15]) cylinder(d = plateDiameter, h = 15, $fn = 180);
    cylinder(d = plateDiameter * 0.6, h = plateHeight - 14);
}

// z = 0 is the top of the plate
module ring() {
    difference() {
        translate([0, 0, - skirtHeight]) cylinder(r = outerRadius, h = skirtHeight + lipThickness, $fn = 360);
        translate([0, 0, - skirtHeight - e]) cylinder(r = innerRadius, h = skirtHeight + e, $fn = 360);
        translate([0, 0, - e]) cylinder(r = innerRadius - lipWidth, h = lipThickness + 2 * e, $fn = 360);
        for (i = [0 : clicks - 1]) rotate([0, 0, i * step]) {
            translate([0, notchBottom, - skirtHeight - e])
                linear_extrude(skirtHeight + lipThickness + 2 * e)
                    polygon([[0, 0], [notchDepth + 1, notchDepth + 1], [- notchDepth - 1, notchDepth + 1]]);
            // Seen from outside, each notch has its line, and every third one its angle
            translate([0, 0, lipThickness - engraving]) linear_extrude(engraving + e) {
                translate([- 0.5, innerRadius - 3]) square([1, 5]);
                if (i % 3 == 0) translate([0, innerRadius - 4])
                    text(str(round(i * step)), size = 5.5, halign = "center", valign = "top", font = "Liberation Sans:style=Bold");
            }
        }
    }
}

// Cut in the middle between two notches, so that the nose does not find the joint in a notch
module ringPiece(n) {
    if (n == 1) ring();
    else {
        a = 360 / n;
        difference() {
            sector(a) ring();
            rotate([0, 0, - a / 2]) translate([0, 0, - 1]) linear_extrude(lipThickness + 2) offset(delta = jointPlay) tongueShape();
        }
        rotate([0, 0, a / 2]) linear_extrude(lipThickness) tongueShape();
    }
}

// Wider at its end. It begins inside the piece and points to the next one
module tongueShape() {
    translate([0, innerRadius - lipWidth / 2]) mirror([1, 0])
        polygon([[- 1, - tongue.y / 2 + 1.5], [0, - tongue.y / 2 + 1.5], [tongue.x, - tongue.y / 2],
                 [tongue.x, tongue.y / 2], [0, tongue.y / 2 - 1.5], [- 1, tongue.y / 2 - 1.5]]);
}

// What is inside an angle around +y, on a notch when the angle is an odd number of steps
module sector(angle) {
    shift = (angle / step) % 2 == 0 ? step / 2 : 0;
    r = 3 * outerRadius;
    inset = angle < 360 ? jointPlay / 2 : 0;
    rotate([0, 0, shift]) intersection() {
        rotate([0, 0, - shift]) children();
        translate([0, 0, - 50]) linear_extrude(100) offset(delta = - inset)
            polygon(concat([[0, 0]], [for (i = [0 : 8]) let (t = - angle / 2 + angle * i / 8) r * [sin(t), cos(t)]]));
    }
}

// Tip of the nose at the origin, spring to -x, printed as it is
module clicker() {
    difference() {
        linear_extrude(clickerHeight) {
            hull() {
                translate([0, noseRadius]) circle(noseRadius);
                translate([- noseRadius, noseLength]) square([2 * noseRadius, 1]);
            }
            translate([- springLength, noseLength]) square([springLength + noseRadius, springThickness]);
            // Rounded where it bends most
            difference() {
                translate([- springLength - e, noseLength + springThickness - e]) square(2);
                translate([- springLength + 2, noseLength + springThickness + 2]) circle(2);
            }
            translate([bodyX[0], noseLength]) square([- springLength - bodyX[0], bodyStart + bodyDepth - noseLength]);
            translate([bodyX[0], bodyStart]) square([bodyX[1] - bodyX[0], bodyDepth]);
        }
        for (x = screwX) hull() for (y = [- adjustment, adjustment])
            translate([x, screwY + y, - e]) cylinder(d = m4Hole, h = clickerHeight + 2 * e);
    }
}

// Printed on its side
module stand() {
    difference() {
        translate([bodyX[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(bodyX[1] - bodyX[0]) {
            translate([deckStart, 0]) square([footDepth, footThickness]);
            translate([wallY, 0]) square([standWall, deckTop]);
            translate([deckStart, deckTop - deckThickness]) square([wallY + standWall - deckStart, deckThickness]);
            translate([wallY + standWall - e, footThickness - e]) polygon([[0, 0], [8, 0], [0, 8]]);
        }
        for (x = screwX) translate([x, screwY, deckTop - deckThickness]) {
            translate([0, 0, - e]) cylinder(d = m4Hole, h = deckThickness + 2 * e);
            translate([0, 0, - e]) cylinder(d = m4NutWidth / cos(30), h = m4NutHeight, $fn = 6);
        }
    }
}

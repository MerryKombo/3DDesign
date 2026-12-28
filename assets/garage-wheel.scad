// Wheel of a garage door, with a bearing printed inside it.
// The dimensions come from the first version of this file; where they were measured is not known.
// NOT TESTED IN PRINT. The upper flange hangs over the groove, so the groove needs support.
use <printed-roller-bearing.scad>

wheelExternalDiameter = 68;
internalFlangeHeight = 11;
wheelInternalDiameter = wheelExternalDiameter - internalFlangeHeight;
bearingDiameter = 32.35;
bearingDepth = 12;
bearingOffset = 2;
bearingInnerDiameter = 8;
flangeThickness = 1;
// The two flanges reach half their thickness into the core
totalWidth = bearingDepth + bearingOffset + flangeThickness;
// M5 socket head screws, with some play
screwHole = 5.5;
screwHead = [9.5, 5];
// In the middle of the core: closer to the centre, the heads would cut into the bearing
screwCircle = (wheelInternalDiameter + bearingDiameter) / 2;

wholePart();
// To check the outer diameter and the seat of the bearing first
// sizeTest();

module wholePart() {
    difference() {
        mainWheel();
        screws();
    }
    // A little larger than its seat, so that wheel and outer ring become one body
    printedRollerBearing(bearingInnerDiameter, bearingDiameter + 0.2, bearingDepth);
}

module screws() {
    for (a = [0:90:270]) rotate(a) translate([screwCircle / 2, 0, 0]) {
        translate([0, 0, - 1]) cylinder(d = screwHole, h = totalWidth + 2, $fn = 40);
        translate([0, 0, totalWidth - screwHead[1]]) cylinder(d = screwHead[0], h = screwHead[1] + 1, $fn = 40);
    }
}

module sizeTest() {
    flange();
}

module mainWheel() {
    flange();
    translate([0, 0, totalWidth - flangeThickness]) flange();
    ring(wheelInternalDiameter, totalWidth);
}

module flange() {
    ring(wheelExternalDiameter, flangeThickness);
}

module ring(diameter, height) {
    linear_extrude(height = height, convexity = 10) difference() {
        circle(d = diameter, $fn = 100);
        circle(d = bearingDiameter, $fn = 100);
    }
}

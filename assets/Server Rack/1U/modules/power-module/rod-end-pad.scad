include <../module-dimensions.scad>
include <power-supply-dimensions.scad>

// The end of the threaded rods at the left rear corner of the power supply module, an ear for the rear. It holds the
// nuts of the two rods that go from left to right, and it is the stop of the rod that goes from front to rear.
// It is as wide as the ears of the front, so the rack does not get wider.
// Positions: from the holes in power-supply.scad. Not measured on a printed part, not tested in print.

// On its inner face, to print it without support
rotate([0, 90, 0]) rodEndPad();

rodEndPadLength = 30;
// Behind the module: without it, only 0.3 mm of plastic would be left beside the nuts
rodEndPadOverhang = 3;
// Plastic behind the end of the rod, inside the module
rodEndPadStop = 4;

// In the coordinates of powerSupplyModule()
module rodEndPad() {
    nutDepth = m5FinishedJamNut * m5NutScalingRatio;
    padWidth = thicknessOfEars + nutDepth;
    // The same axes as moduleThreadedRod() and perpendicularRodAlcove()
    rodFromSide = rodSurroundingDiameter / 2 + surroundingDiameter / 2;
    frontToRearRodHeight = threadedRodDiameter * 2 + 2 * surroundingDiameter;

    color("red") difference() {
        translate([- padWidth, psuModuleLength - rodEndPadLength, 0]) cube([padWidth, rodEndPadLength + rodEndPadOverhang, moduleHeight]);
        for (top = [false, true])
            translate([0, psuModuleLength - rodFromSide, top ? moduleHeight - rodFromSide : rodFromSide]) {
                rotate([0, 90, 0]) cylinder(d = threadedRodDiameterHole, h = 3 * padWidth, center = true, $fn = 100);
                // Two walls hold the nut. Its corner reaches the edge of the pad, so this side is open
                translate([- padWidth - 1, 0, 0]) hull() for (z = [0, top ? rodFromSide : - rodFromSide]) translate([0, 0, z])
                    rotate([0, 90, 0]) cylinder(d = m5NutWidthAcrossFlats * m5NutScalingRatio / cos(30), h = nutDepth + 1, $fn = 6);
            }
        // The rod is half in the wall of the module, half in the pad
        translate([0, psuModuleLength - rodEndPadStop, frontToRearRodHeight]) rotate([90, 0, 0])
            cylinder(d = threadedRodDiameterHole, h = rodEndPadLength, $fn = 100);
    }
}

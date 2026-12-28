// Test piece for the seams of the 2U case for two K3 boards ("k3 twin bench study.scad"): print both parts, bolt them
// together, and look at the play and the strength before anything bigger is printed.
//
// The floors meet on a 45 degree slope, so no part needs supports. Two tapered keys put the ribs in line, two M4 bolts
// hold them, and the hole in the middle is for the M5 threaded rod that crosses the seam.
//
// NOT PRINTED, NOT TESTED. Sizes chosen here, not taken from a real part.
part = "both"; // ["both", "assembly", "a", "b", "none"]
// Play on the slope of the floor. The ribs themselves touch
play = 0.25;
// Play on the sides of the keys, small because they put the two parts in line, and in front of their tips
keyPlay = 0.1;
keyTipPlay = 0.4;

floorThickness = 3;
testLength = 80;
floorWidth = 40;
rib = [5, 20]; // thickness, height above the floor
gusset = [14, 3, 16]; // along the floor, thickness, height
gussetsAt = [0, 26, 51, 77];
m4 = 4.4;
m5 = 5.5;
boltsAt = [12, 68];
rodAt = 40;
keysAt = [24, 56];
key = [8, 2]; // width of the base, height. The sides slope at 45 degrees
holesHeight = floorThickness + 11;

assert(key[1] + keyTipPlay < rib[0] - 2, "The rib is too thin behind the key");
// Room for a spanner
for (b = concat(boltsAt, [rodAt]), g = gussetsAt) assert(b < g ? g - b >= 9 : b - g - gusset[1] >= 9, "A gusset is too close to a nut");
echo("Width of the seam above the floor", 2 * (rib[0] + gusset[0]));
for (k = keysAt, b = concat(boltsAt, [rodAt])) assert(abs(k - b) >= key[0] / 2 + 5.5, "A key is under a washer");

if (part == "assembly") { partA(); color("#D9822B") partB(); }
else if (part == "both") { partA(); translate([12, 0, 0]) partB(); }
else if (part == "a") partA();
else if (part == "b") partB();

module partA() difference() {
    union() {
        // Longer at the bottom
        extrudeAlong([[- floorWidth, 0], [floorThickness, 0], [0, floorThickness], [- floorWidth, floorThickness]]);
        translate([- rib[0], 0, 0]) cube([rib[0], testLength, floorThickness + rib[1]]);
        gussets();
        for (y = keysAt) translate([0, y, holesHeight]) keyShape(0, 0);
    }
    holes();
}

module partB() difference() {
    union() {
        extrudeAlong([[floorThickness + play, 0], [floorWidth, 0], [floorWidth, floorThickness], [play, floorThickness]]);
        translate([0, 0, floorThickness]) cube([rib[0], testLength, rib[1]]);
        mirror([1, 0, 0]) gussets();
    }
    // The slope goes on through the corner of the rib, which would rest on the other floor without any play
    translate([0, - 1, 0]) scale([1, 1 + 2 / testLength, 1]) extrudeAlong([[- 1, - 1], [floorThickness + play + 1, - 1], [- 1, floorThickness + play + 1]]);
    for (y = keysAt) translate([0, y, holesHeight]) keyShape(keyPlay, keyTipPlay);
    holes();
}

module extrudeAlong(profile) translate([0, testLength, 0]) rotate([90, 0, 0]) linear_extrude(testLength) polygon(profile);

module gussets() for (y = gussetsAt) translate([- rib[0] + 0.01, y + gusset[1], floorThickness - 0.01]) rotate([90, 0, 0])
    linear_extrude(gusset[1]) polygon([[0, 0], [- gusset[0], 0], [0, gusset[2]]]);

// A pyramid without its tip, along x. Every side moves out by the first play, the tip by the second one
module keyShape(sidePlay, tipPlay) {
    base = key[0] + 2 * sidePlay * sqrt(2);
    depth = key[1] + tipPlay;
    translate([- 0.01, 0, 0]) rotate([0, 90, 0]) rotate(45)
        cylinder(d1 = base * sqrt(2), d2 = (base - 2 * depth) * sqrt(2), h = depth, $fn = 4);
}

module holes() {
    for (y = boltsAt) translate([0, y, holesHeight]) rotate([0, 90, 0]) cylinder(d = m4, h = 30, center = true, $fn = 40);
    translate([0, rodAt, holesHeight]) rotate([0, 90, 0]) cylinder(d = m5, h = 30, center = true, $fn = 40);
}

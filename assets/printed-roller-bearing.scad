// Roller bearing printed in one go, without support: an inner ring, an outer ring and barrel-shaped rollers.
// The belly of the rollers keeps the parts together, and all its slopes are at 45 degrees.
// Drawn for this project. NOT TESTED IN PRINT: the gap depends on the printer, so print it alone first.

printedRollerBearing(innerDiameter = 8, outerDiameter = 32.35, height = 12);

// gap: free space on each side of a roller. wall: thinnest part of the two rings. belly: how far the rollers bulge
module printedRollerBearing(innerDiameter, outerDiameter, height, gap = 0.3, wall = 1.6, belly = 1.5) {
    rollerRadius = ((outerDiameter - innerDiameter) / 2 - 2 * wall - 2 * gap) / 2;
    pitchRadius = innerDiameter / 2 + wall + gap + rollerRadius;
    rollers = floor(180 / asin((rollerRadius + gap / 2) / pitchRadius));
    assert(rollerRadius > belly + 1, "The rollers are too thin: make the bearing larger or the belly smaller");
    assert(height > 2 * belly + 2, "The bearing is too low for the belly of its rollers");
    assert(rollers >= 3, "There is no room for three rollers");
    echo(rollers = rollers, rollerDiameter = 2 * rollerRadius,
        gapBetweenRollers = 2 * (pitchRadius * sin(180 / rollers) - rollerRadius));

    // The rings stay at one gap from the rollers
    difference() {
        cylinder(d = outerDiameter, h = height, $fn = 100);
        ringCut();
    }
    difference() {
        rotate_extrude($fn = 100) polygon(concat([[0, 0]], side(- 1), [[0, height]]));
        translate([0, 0, - 1]) cylinder(d = innerDiameter, h = height + 2, $fn = 64);
    }
    for (i = [0:rollers - 1]) rotate(i * 360 / rollers) translate([pitchRadius, 0, 0])
        rotate_extrude($fn = 64) polygon(concat([[0, 0]], rollerProfile(), [[0, height]]));

    // [radius, z] of a roller. Its first layers are smaller, so that they do not stick to the rings
    function rollerProfile() = [
        [rollerRadius - belly - 0.3, 0], [rollerRadius - belly, 0.3],
        [rollerRadius - belly, height / 2 - belly - 0.5], [rollerRadius, height / 2 - 0.5],
        [rollerRadius, height / 2 + 0.5], [rollerRadius - belly, height / 2 + belly + 0.5],
        [rollerRadius - belly, height]];
    function side(direction) = [for (p = rollerProfile())
        [pitchRadius + direction * ((p.y == 0 ? rollerRadius - belly : p.x) + gap), p.y]];

    module ringCut() {
        rotate_extrude($fn = 100) polygon(concat([[0, - 1], [side(1)[0].x, - 1]], side(1),
            [[side(1)[6].x, height + 1], [0, height + 1]]));
    }
}

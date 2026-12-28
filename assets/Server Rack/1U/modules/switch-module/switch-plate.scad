// A stiff plate under the feet of a switch: beams from wall to wall under the feet, joined by rails. The space between
// them stays open for the air. Not tested in print.

// Only an example, with the holes of the gigabit switch
switchPlate(feet = [[0, 0], [100.2, 0], [0, 45.3], [100.2, 45.3]], wallPoints = [[0, - 10.9], [0, 56.2]]);

// feet: the holes of the board. wallPoints: points in the middle of the two walls, only their y counts.
// The beams are as high as the base of the feet, so the solder side of the board keeps its room
module switchPlate(feet, wallPoints, width = 9, thickness = 3) {
    walls = [for (p = wallPoints) p.y];
    xs = [for (f = feet) f.x];
    ys = [for (f = feet) f.y];
    // From wall to wall, under each foot
    for (x = xs) translate([x - width / 2, min(walls), 0]) cube([width, max(walls) - min(walls), thickness]);
    // From the first foot to the last one
    for (y = ys) translate([min(xs), y - width / 2, 0]) cube([max(xs) - min(xs), width, thickness]);
}

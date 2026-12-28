// Brackets that hold a board by its holes. Every value comes from the caller: nothing here belongs to one board.
// footSize: diameter of the feet at the top. holeSize: diameter of the holes. size: the board, [x, y, z].
use <../utils/intersection.scad>

// Example, drawn when this file is opened: the Orange Pi Zero. "use" does not draw it
exampleFeet = [[0, 0, 0], [42.11, 0, 0], [0, 40.11, 0], [42.11, 40.11, 0]];
exampleSize = [48, 46, 2];
bracket_bracket(exampleFeet, 3, 9, 3, 7, 3, 2);
translate(- exampleSize) vertical_bracket(exampleFeet, 3, 9, 3, 7, 3, 2, true, exampleSize);

module vertical_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, center, size, footSize = 5) {
    assert(is_list(size), "vertical_bracket needs the size of the board");
    // Not in the centre: at the height where the diagonals cross
    y = center ? 0 : IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]).y - bracketTop(feet, baseSize, size).y;
    top = bracketTop(feet, baseSize, size) + [0, y, 0];
    bottom = bracketBottom(feet, baseSize, size) + [0, y, 0];
    rotate(a = [- 90, - 90, 0]) difference() {
        union() {
            bracket_feet(feet, holeSize, baseSize, baseHeight, totalHeight, footSize);
            bracket_link(feet, linkThickness, linkHeight, holeSize);
            link_everyone(feet, linkThickness, linkHeight, holeSize);
            // No link from top to bottom: it would lie on the axis of these two feet
            link_everyone([top, feet[1], feet[3]], linkThickness, linkHeight, holeSize);
            link_everyone([bottom, feet[0], feet[2]], linkThickness, linkHeight, holeSize);
            topAndBottom_reinforcement(top, bottom, holeSize, baseSize, baseHeight, totalHeight, footSize);
        }
        // Their holes lie in the plane of the links, which would block them
        translate([top.x + footOffset, top.y, totalHeight - baseHeight]) rotate([0, - 90, 0])
            translate([0, 0, - 0.5]) cylinder(d = holeSize, h = totalHeight + 1, $fn = 100);
        translate([bottom.x - footOffset, bottom.y, totalHeight - baseHeight]) rotate([0, 90, 0])
            translate([0, 0, - 0.5]) cylinder(d = holeSize, h = totalHeight + 1, $fn = 100);
    }
}

// The same bracket, standing with the middle of its lowest foot on the origin, for instance on a hot shoe
module standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize = 5) {
    bottom = bracketBottom(feet, baseSize, size);
    translate([- bottom.y, baseHeight - totalHeight, footOffset - bottom.x])
        vertical_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true, size, footSize);
}

// How far the board goes past the holes, on both sides
function overHang(feet, size) = max(0, (size.x - getMaxPoint(feet).x + getMinPoint(feet).x) / 2);
// Places of the lowest and the highest foot. Both are further out than the board by the width of a foot: they are higher
// than the plane the board lies on
function bracketBottom(feet, baseSize, size) =
    [getMinPoint(feet).x - overHang(feet, size) - baseSize, (getMinPoint(feet).y + getMaxPoint(feet).y) / 2, 0];
function bracketTop(feet, baseSize, size) =
    [getMaxPoint(feet).x + overHang(feet, size) + baseSize, (getMinPoint(feet).y + getMaxPoint(feet).y) / 2, 0];
// These two feet go out by this much more
footOffset = 2;

module topAndBottom_reinforcement(topPoint, bottomPoint, holeSize, baseSize, baseHeight, totalHeight, footSize = 5) {
    translate([footOffset, 0, 0]) translate([topPoint[0], topPoint[1], totalHeight - baseHeight]) rotate([0, 180, 0]) rotate([90,
        0, 90]) bracket_foot([0, 0, 0], holeSize, baseSize, baseHeight,
    totalHeight, footSize);
    translate([- footOffset, 0, 0]) translate([bottomPoint[0], bottomPoint[1], totalHeight - baseHeight]) rotate([90, 0, 90])
        bracket_foot([0, 0, 0],
        holeSize, baseSize, baseHeight, totalHeight, footSize);
}

module bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, footSize = 5) {
    union() {
        bracket_feet(feet, holeSize, baseSize, baseHeight, totalHeight, footSize);
        bracket_link(feet, linkThickness, linkHeight, holeSize);
    }
}

module bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight, footSize = 5) {
    difference() {
        union() {
            hull() {
                cylinder(r = baseSize / 2, h = baseHeight, $fn = 100);
                translate([0, 0, (totalHeight - baseHeight) / 2]) cylinder(r = footSize / 2, h = baseHeight, $fn = 100);
            }
            color("red")
                translate([0, 0, 0])
                    cylinder(r = footSize / 2, h = totalHeight, $fn = 100);
        }
        color("red") translate([0, 0, - 0.5]) cylinder(r = holeSize / 2, h = totalHeight + 1, $fn = 100);
    }
}

module empty_bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight) {
    color("red") translate([0, 0, - 0.5]) cylinder(r = holeSize / 2, h = totalHeight + 1, $fn = 100);
}

module bracket_feet(points, holeSize, baseSize, baseHeight, totalHeight, footSize = 5) {
    for (point = points) {
        translate(point) bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight, footSize);
    }
}

module empty_bracket_feet(points, holeSize, baseSize, baseHeight, totalHeight) {
    for (point = points) {
        translate(point) empty_bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight);
    }
}

// find the maximum value in a vector
function maxInVector(v, m = - 999999999999, i = 0, maxX = true, maxY = false) =
    (i == len(v))
    ?     m
    :     (m > (maxX? v[i].x:maxY?v[i].y:v[i].x))
    ?    maxInVector(v, m, i + 1, maxX, maxY)
    :    maxInVector(v, maxX? v[i].x:maxY?v[i].y:v[i].x, i + 1, maxX, maxY);

// find the minimum value in a vector
function minInVector(v, m = 999999999999, i = 0, minX = true, minY = false) =
    (i == len(v))
    ?     m
    :     (m < (minX? v[i].x:minY?v[i].y:v[i].x))
    ?    minInVector(v, m, i + 1, minX, minY)
    :    minInVector(v, minX? v[i].x:minY?v[i].y:v[i].x, i + 1, minX, minY);

// input : list of points
// output : sorted by x vector of points
function quicksortVectorByX(vec) = !(len(vec) > 0) ? [] : let(
    pivot = vec[floor(len(vec) / 2)],
    lesser = [for (y = vec) if (y.x < pivot.x) y],
    equal = [for (y = vec) if (y.x == pivot.x) y],
    greater = [for (y = vec) if (y.x > pivot.x) y]
) concat(
quicksortVectorByX(lesser), equal, quicksortVectorByX(greater)
);

// input : list of points
// output : sorted by x vector of points
function quicksortVectorByY(vec) = !(len(vec) > 0) ? [] : let(
    pivot = vec[floor(len(vec) / 2)],
    lesser = [for (y = vec) if (y.y < pivot.y) y],
    equal = [for (y = vec) if (y.y == pivot.y) y],
    greater = [for (y = vec) if (y.y > pivot.y) y]
) concat(
quicksortVectorByY(lesser), equal, quicksortVectorByY(greater)
);

// The two diagonals between the four feet, in any order
module bracket_link(points, thickness, height, holeSize = 3) {
    byY = quicksortVectorByY(points);
    bottom = quicksortVectorByX([byY[0], byY[1]]);
    top = quicksortVectorByX([byY[2], byY[3]]);
    mesh_link([bottom[0], top[1]], thickness, height, holeSize);
    mesh_link([bottom[1], top[0]], thickness, height, holeSize);
}

// A round link from one point to the other. It leaves the holes at both ends free
module mesh_link(points, thickness, height, holeSize = 3) {
    way = points[1] - points[0];
    translate([points[0].x, points[0].y, height * 2]) rotate([0, 90, atan2(way.y, way.x)])
        translate([0, 0, holeSize / 2]) cylinder(d = thickness, h = norm([way.x, way.y]) - holeSize, $fn = 100);
}

// A link between any two of the points
module link_everyone(points, thickness, height, holeSize = 3) {
    for (pair = superCombinations(points, 2)) mesh_link(pair, thickness, height, holeSize);
}

// lengthToEars: from the outer holes to the screws in the plank, earsHoleDiameter: for these screws
module earsForScrewingIntoAPlank(points, thickness, height, baseSize, baseHeight, totalHeight, holeSize = 3, lengthToEars = 20, earsHoleDiameter = 4, footSize = 5) {
    maxYPoint = maxInVector(points, maxX = false, maxY = true);
    minYPoint = minInVector(points, minX = false, minY = true);
    maxXPoint = maxInVector(points, maxX = true, maxY = false);
    minXPoint = minInVector(points, minX = true, minY = false);
    leftScrewPoint = [minXPoint - lengthToEars, (maxYPoint + minYPoint) / 2, 0];
    rightScrewPoint = [maxXPoint + lengthToEars, (maxYPoint + minYPoint) / 2, 0];
    pointsWithEars = concat(points, [leftScrewPoint], [rightScrewPoint]);
    echo("Points with ears ", pointsWithEars);
    difference() {
        union() {
            link_everyone(pointsWithEars, thickness, height, holeSize);
            translate(leftScrewPoint) bracket_foot(leftScrewPoint, earsHoleDiameter, baseSize, baseHeight, totalHeight, footSize);
            translate(rightScrewPoint) bracket_foot(rightScrewPoint, earsHoleDiameter, baseSize, baseHeight, totalHeight, footSize);
        }
        translate(rightScrewPoint) cylinder(d = earsHoleDiameter, h = lengthToEars, $fn = 100);
        translate(leftScrewPoint) cylinder(d = earsHoleDiameter, h = lengthToEars, $fn = 100);
    }
}

// Function: combinations()
// Usage:
//   list = combinations(l, [n]);
//   for (p = combinations(l, [n])) ...
// Topics: List Handling, Iteration
// See Also: idx(), enumerate(), pair(), triplet(), permutations()
// Description:
//   Returns an ordered list of every unique permutation of `n` items out of the given list `l`.
//   For the list `[1,2,3,4]`, with `n=2`, this will return `[[1,2], [1,3], [1,4], [2,3], [2,4], [3,4]]`.
//   For the list `[1,2,3,4]`, with `n=3`, this will return `[[1,2,3], [1,2,4], [1,3,4], [2,3,4]]`.
// Arguments:
//   l = The list to provide permutations for.
//   n = The number of items in each permutation. Default: 2
// Example:
//   pairs = combinations([3,4,5,6]);  // Returns: [[3,4],[3,5],[3,6],[4,5],[4,6],[5,6]]
//   triplets = combinations([3,4,5,6],n=3);  // Returns: [[3,4,5],[3,4,6],[3,5,6],[4,5,6]]
// Example(2D):
//   for (p=combinations(regular_ngon(n=7,d=100))) stroke(p);
function superCombinations(l, n = 2, _s = 0) =
assert(is_num(n) && n >= 1 && n <= len(l), "Invalid number `n`.")
    n == 1
    ? [for (i = [_s:1:len(l) - 1]) [l[i]]]
    : [for (i = [_s:1:len(l) - n], p = superCombinations(l, n = n - 1, _s = i + 1)) concat([l[i]], p)];

function getMinPoint(points) = [min([for (p = points) p.x]), min([for (p = points) p.y])];

function getMaxPoint(points) = [max([for (p = points) p.x]), max([for (p = points) p.y])];

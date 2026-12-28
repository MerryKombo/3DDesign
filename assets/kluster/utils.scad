// Shared parameters, with those of base-fan.scad and fan-parameters.scad. The files included here must not include this one:
// OpenSCAD cannot open a file that is already being included.
include <base-fan.scad>;

usbCableDiameter = 3.5;

// cube([pcbsize_x, pcbsize_y, sbc_topmax_component_z + pcbsize_z]);
ensureBoardsFit(fan_diameter, pcbsize_y);
echo("holes: ", holes);
// translate([pcbsize_y, 0, 0])
// rotate([0, -90, 90])
// k_sbc();
numberOfBoards = 8;
earSize = 10;

// Function to calculate the distance between fan holes diagonally.
// This function uses the Pythagorean theorem to calculate the diagonal distance.
// The theorem states that in a right-angled triangle, the square of the length of the hypotenuse (the side opposite the right angle)
// is equal to the sum of the squares of the lengths of the other two sides.
// In this case, both sides of the triangle are equal to `distanceBetweenFanHoles`, so the formula simplifies to `c = sqrt(2) * a`.
// Returns: The diagonal distance between the fan holes.
function getDistanceBetweenFanHoles() = sqrt(2) * distanceBetweenFanHoles;

function getHoleSize() = holes[0][2];
function getHole(holeNumber = 0) = holes[holeNumber];
function getFanHeight() = 25;
function getDiagonalDistance() = sqrt(2) * distanceBetweenFanHoles;
function getFinThickness() = 5;
function getPedestalHeightForCenterSupport() = 20;

module ensureBoardsFit(fan_diameter, board_width) {
    two_boards_width = 2 * board_width;

    if (two_boards_width <= fan_diameter) {
        echo("Two boards can fit face to face on top of the fan.");
    } else {
        echo("Two boards cannot fit face to face on top of the fan.");
    }
}

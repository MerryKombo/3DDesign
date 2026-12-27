// Shared parameters. The files included here must not include this one: OpenSCAD cannot open a file that is already being included.
include <raspberry-pi-3-b-plus.scad>;
include <base-fan.scad>;

fan_diameter = 140;

usbCableDiameter = 3.5;

// cube([pcbsize_x, pcbsize_y, sbc_topmax_component_z + pcbsize_z]);
ensureBoardsFit(fan_diameter, pcbsize_y);
echo("holes: ", holes);
// translate([pcbsize_y, 0, 0])
// rotate([0, -90, 90])
// k_sbc();
baseHeight = 5;
numberOfBoards = 8;
earSize = 10;

// Function to calculate the distance between fan holes diagonally.
// This function uses the Pythagorean theorem to calculate the diagonal distance.
// The theorem states that in a right-angled triangle, the square of the length of the hypotenuse (the side opposite the right angle)
// is equal to the sum of the squares of the lengths of the other two sides.
// In this case, both sides of the triangle are equal to `distanceBetweenFanHoles`, so the formula simplifies to `c = sqrt(2) * a`.
// Returns: The diagonal distance between the fan holes.
function getDistanceBetweenFanHoles() = sqrt(2) * distanceBetweenFanHoles;

// Function to calculate the size of the torus.
// This function multiplies the fan diameter by 1.1 to get the size of the torus.
// Returns: The size of the torus.
// todo, use the distance between fan holes instead of the fan diameter...
// for the time being, lots of things seem to be linked to hardcoded fan diameter... so it does not work
function getTorusSize() = fan_diameter + getTorusInnerRadius() * 2;// * 1.1; // getDistanceBetweenFanHoles();
function getTorusInnerRadius() = baseHeight;
function getFanDiameter() = fan_diameter;
function getBoardSize() = [pcbsize_x, pcbsize_y, pcbsize_z];
function getHoleSize() = holes[0][2];
function getHole(holeNumber = 0) = holes[holeNumber];
function getFanHeight() = 25;
function getDiagonalDistance() = sqrt(2) * distanceBetweenFanHoles;
function getFinThickness() = 5;
function getPedestalHeightForCenterSupport() = 20;

// Function to calculate the angle for the base of the torus.
// This function calculates the angle based on the ear translation and the outer radius of the torus.
// The angle is calculated using the atan function, which returns the arctangent of the quotient of its arguments.
// Returns: The calculated angle.
function calculateAngle(outerRadius) = atan(((getTorusSize() - getFanDiameter()) / 2 - (getBoardSize().z)) / (
    outerRadius / 2));

module ensureBoardsFit(fan_diameter, board_width) {
    two_boards_width = 2 * board_width;

    if (two_boards_width <= fan_diameter) {
        echo("Two boards can fit face to face on top of the fan.");
    } else {
        echo("Two boards cannot fit face to face on top of the fan.");
    }
}

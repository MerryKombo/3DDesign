// What base-fan.scad and utils.scad both need. This file must include neither of them.
include <raspberry-pi-3-b-plus.scad>

fan_diameter = 140;
baseHeight = 5;

// Function to calculate the size of the torus.
// This function multiplies the fan diameter by 1.1 to get the size of the torus.
// Returns: The size of the torus.
// todo, use the distance between fan holes instead of the fan diameter...
// for the time being, lots of things seem to be linked to hardcoded fan diameter... so it does not work
function getTorusSize() = fan_diameter + getTorusInnerRadius() * 2;// * 1.1; // getDistanceBetweenFanHoles();
function getTorusInnerRadius() = baseHeight;
function getFanDiameter() = fan_diameter;
function getBoardSize() = [pcbsize_x, pcbsize_y, pcbsize_z];

// Function to calculate the angle for the base of the torus.
// This function calculates the angle based on the ear translation and the outer radius of the torus.
// The angle is calculated using the atan function, which returns the arctangent of the quotient of its arguments.
// Returns: The calculated angle.
function calculateAngle(outerRadius) = atan(((getTorusSize() - getFanDiameter()) / 2 - (getBoardSize().z)) / (
    outerRadius / 2));

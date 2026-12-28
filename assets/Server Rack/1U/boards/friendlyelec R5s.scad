include <friendlyelec R5s dimensions.scad>
use <../parts/feet.scad>
use <../parts/generic bracket.scad>
use <../parts/generic drilling templates.scad>
use <../parts/dimensions verifier.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>
use <../utils/intersection.scad>
include <friendlyelec R5s label.scad>
include <../parts/board.scad>
/*
friendlyelec_r5s_feet();
translate(size) friendlyelec_r5s_bracket();
translate(size) translate(size) friendlyelec_r5s_drilling_template();
translate(size) translate(size) translate(size) friendlyelec_r5s_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) friendlyelec_r5s_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    friendlyelec_r5s_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) friendlyelec_r5s_vertical_bracket();*/

// board(size, feet, holeSize, label = "NanoPi R5S");
friendlyelec_r5s_bracket();
// translate([27.5,57.5,0]) import("NanoPi_R5S_Case.stl", convexity=3);
// friendlyelec_r5s_dimensions_verifier();

module friendlyelec_r5s_feet() {
    feet_feet(feet, holeSize, baseSize, baseHeight, totalHeight, footSize);
}

module friendlyelec_r5s_bracket() {
    union() {
        bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, footSize);
        tanOppositeAngle = (feet[1].x - feet[0].x) / (feet[3].y - feet[1].y);
        echo("Tan is", tanOppositeAngle);
        oppositeAngle = 90 - atan(tanOppositeAngle);
        echo("Angle is", oppositeAngle);
        diagonal = sqrt(feet[3].x^2+feet[3].y^2);
        labelLength = (diagonal / 2) - baseSize / 2 - linkThickness / 2;
        rotate([0, 0, oppositeAngle]) translate([baseSize / 4, - baseSize, baseHeight - plateHeight])
        translate([baseSize/2- linkThickness / 2,0,0]) 
            drawLabel(label, baseSize, labelLength, plateHeight, linkHeight / 2, feet);

    }
}

module friendlyelec_r5s_drilling_template() {
    drillTemplate(feet, holeSize, drillTemplateThickness, drillTemplateGuideHeight);
}

module friendlyelec_r5s_dimensions_verifier() {
    verifier_checkDimensions(feet, holeSize, verifierPlateThickness);
}

module friendlyelec_r5s_hotShoe_adapters() {
    friendlyelec_r5s_hotShoe_adapter_main();
    translate([- size.x * 2, 0, 0]) friendlyelec_r5s_hotShoe_adapter_reverted();
    translate([- size.x * 3, 0, 0]) friendlyelec_r5s_hotShoe_adapter_vertical();
    translate([- size.x * 4, 0, 0]) friendlyelec_r5s_hotShoe_adapter_vertical_90_degrees();
}

module friendlyelec_r5s_hotShoe_adapter_reverted() {
    friendlyelec_r5s_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    rotate(a = [0, 0, 180]) translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
        friendlyelec_r5s_bracket();
}

module friendlyelec_r5s_hotShoe_adapter_main() {
    friendlyelec_r5s_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint) friendlyelec_r5s_bracket();
}

module friendlyelec_r5s_hotShoe_adapter_vertical() {
    friendlyelec_r5s_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module friendlyelec_r5s_hotShoe_adapter_vertical_90_degrees() {
    friendlyelec_r5s_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5]) rotate([0, 0, 90])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module friendlyelec_r5s_vertical_bracket() {
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    //    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    //baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true, size, footSize);
}

module friendlyelec_r5s_hotShoe_adapter_base() {
    hotshoe_adapter(1);
    color("silver") hotshoe_adapter(hotShoeHeightClearance, true);
}

module friendlyelec_r5s_screw_on_plank() {
    union() {
        friendlyelec_r5s_bracket();
        earsForScrewingIntoAPlank(feet, linkThickness, linkHeight, baseSize, baseHeight, totalHeight, holeSize,
        lengthFromBoardHarnessToEars, earsHoleDiameter, footSize);
    }
}
include <friendlyelec nanopi duo2 dimensions.scad>
use <../parts/feet.scad>
use <../parts/generic bracket.scad>
use <../parts/generic drilling templates.scad>
use <../parts/dimensions verifier.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>
use <../utils/intersection.scad>
include <friendlyelec nanopi duo2 label.scad>

/*
friendlyelec_nanopi_duo2_feet();
translate(size) friendlyelec_nanopi_duo2_bracket();
translate(size) translate(size) friendlyelec_nanopi_duo2_drilling_template();
translate(size) translate(size) translate(size) friendlyelec_nanopi_duo2_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) friendlyelec_nanopi_duo2_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    friendlyelec_nanopi_duo2_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) friendlyelec_nanopi_duo2_vertical_bracket();*/

friendlyelec_nanopi_duo2_bracket();
// friendlyelec_nanopi_duo2_dimensions_verifier();

//import (file = "Dimensions_NanoPi_Duo2_V1.0_1807_PCB.scad", layer = "fan_top");

module friendlyelec_nanopi_duo2_feet() {
    feet_feet(feet, holeSize, baseSize, baseHeight, totalHeight, footSize);
}

module friendlyelec_nanopi_duo2_bracket() {
    union() {
        bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, footSize);
        tanOppositeAngle = (feet[1].x - feet[0].x) / (feet[3].y - feet[1].y);
        echo("Tan is", tanOppositeAngle);
        oppositeAngle = 90 - atan(tanOppositeAngle);
        echo("Angle is", oppositeAngle);
        
        diagonal = sqrt(feet[3].x^2+feet[3].y^2);
        labelLength = (diagonal / 2) - baseSize / 2 - linkThickness / 2;
        rotate([0, 0, oppositeAngle]) translate([baseSize * .9, - 2.3 * linkThickness, baseHeight - plateHeight])
            scale(0.9)
        translate([baseSize/3,0,0])
            drawLabel(label, linkThickness, labelLength, plateHeight, linkHeight / 2, feet);
                //drawLabel(label, linkThickness, plateHeight, linkHeight / 2, feet);

    }
}

module friendlyelec_nanopi_duo2_drilling_template() {
    drillTemplate(feet, holeSize, drillTemplateThickness, drillTemplateGuideHeight);
}

module friendlyelec_nanopi_duo2_dimensions_verifier() {
    verifier_checkDimensions(feet, holeSize, verifierPlateThickness);
}

module friendlyelec_nanopi_duo2_hotShoe_adapters() {
    friendlyelec_nanopi_duo2_hotShoe_adapter_main();
    translate([- size.x * 2, 0, 0]) friendlyelec_nanopi_duo2_hotShoe_adapter_reverted();
    translate([- size.x * 3, 0, 0]) friendlyelec_nanopi_duo2_hotShoe_adapter_vertical();
    translate([- size.x * 4, 0, 0]) friendlyelec_nanopi_duo2_hotShoe_adapter_vertical_90_degrees();
}

module friendlyelec_nanopi_duo2_hotShoe_adapter_reverted() {
    friendlyelec_nanopi_duo2_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    rotate(a = [0, 0, 180]) translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
        friendlyelec_nanopi_duo2_bracket();
}

module friendlyelec_nanopi_duo2_hotShoe_adapter_main() {
    friendlyelec_nanopi_duo2_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint) friendlyelec_nanopi_duo2_bracket();
}

module friendlyelec_nanopi_duo2_hotShoe_adapter_vertical() {
    friendlyelec_nanopi_duo2_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module friendlyelec_nanopi_duo2_hotShoe_adapter_vertical_90_degrees() {
    friendlyelec_nanopi_duo2_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5]) rotate([0, 0, 90])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module friendlyelec_nanopi_duo2_vertical_bracket() {
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    //    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    //baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true, size, footSize);
}

module friendlyelec_nanopi_duo2_hotShoe_adapter_base() {
    hotshoe_adapter(1);
    color("silver") hotshoe_adapter(hotShoeHeightClearance, true);
}

module friendlyelec_nanopi_duo2_screw_on_plank() {
    union() {
        friendlyelec_nanopi_duo2_bracket();
        earsForScrewingIntoAPlank(feet, linkThickness, linkHeight, baseSize, baseHeight, totalHeight, holeSize,
        lengthFromBoardHarnessToEars, earsHoleDiameter, footSize);
    }
}
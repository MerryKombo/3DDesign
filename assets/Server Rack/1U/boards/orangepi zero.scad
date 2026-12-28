include <orangepi zero dimensions.scad>
use <../parts/feet.scad>
use <../parts/generic bracket.scad>
use <../parts/generic drilling templates.scad>
use <../parts/dimensions verifier.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>
use <../utils/intersection.scad>
include <orangepi zero label.scad>

/*
orangepi_zero_feet();
translate(size) orangepi_zero_bracket();
translate(size) translate(size) orangepi_zero_drilling_template();
translate(size) translate(size) translate(size) orangepi_zero_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) orangepi_zero_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    orangepi_zero_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) orangepi_zero_vertical_bracket();*/

orangepi_zero_bracket();

module orangepi_zero_feet() {
    feet_feet(feet, holeSize, baseSize, baseHeight, totalHeight) ;
}

module orangepi_zero_bracket() {
    union() {
    bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
    tanOppositeAngle=(feet[1].x-feet[0].x)/(feet[3].y-feet[1].y);
    echo("Tan is", tanOppositeAngle);
    oppositeAngle=90 - atan(tanOppositeAngle);
    echo("Angle is", oppositeAngle);
    // Next to the first half of a link, between the foot and the centre. It reaches the middle of the link:
    // the link is round, and at this height a label beside it would not touch it
    labelHeight = 6;
    diagonal = norm(feet[3]);
    labelLength = diagonal / 2 - baseSize / 2 - linkThickness / 2;
    rotate([0, 0, oppositeAngle]) translate([baseSize / 2, - labelHeight, baseHeight - plateHeight])
        drawLabel(label, labelHeight, labelLength, plateHeight, linkHeight, feet);

    }
}

module orangepi_zero_drilling_template() {
    drillTemplate(feet, holeSize, drillTemplateThickness, drillTemplateGuideHeight);
}

module orangepi_zero_dimensions_verifier() {
    verifier_checkDimensions(feet, holeSize, verifierPlateThickness);
}

module orangepi_zero_hotShoe_adapters() {
    orangepi_zero_hotShoe_adapter_main();
    translate([- size.x * 2, 0, 0]) orangepi_zero_hotShoe_adapter_reverted();
    translate([- size.x * 3, 0, 0]) orangepi_zero_hotShoe_adapter_vertical();
    translate([- size.x * 4, 0, 0]) orangepi_zero_hotShoe_adapter_vertical_90_degrees();
}

module orangepi_zero_hotShoe_adapter_reverted() {
    orangepi_zero_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    rotate(a = [0, 0, 180]) translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
        orangepi_zero_bracket();
}

module orangepi_zero_hotShoe_adapter_main() {
    orangepi_zero_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint) orangepi_zero_bracket();
}

module orangepi_zero_hotShoe_adapter_vertical() {
    orangepi_zero_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);

    xMiddle = max(feet[0][0], feet[1][0], feet[2][0], feet[3][0]) / 2;
    // How much of the board will go past the X holes?
    xOverHang = abs(size.x - (xMiddle * 2));

    translate([1, 15, hotShoeHeightClearance * 2]) orangepi_zero_vertical_bracket();
}

module orangepi_zero_hotShoe_adapter_vertical_90_degrees() {
    orangepi_zero_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);

    xMiddle = max(feet[0][0], feet[1][0], feet[2][0], feet[3][0]) / 2;
    // How much of the board will go past the X holes?
    xOverHang = abs(size.x - (xMiddle * 2));

    translate([- 15, 2, hotShoeHeightClearance * 2]) rotate([0, 0, 90])orangepi_zero_vertical_bracket();
}

module orangepi_zero_vertical_bracket() {
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    //    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    //baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true);
}

module orangepi_zero_hotShoe_adapter_base() {
    hotshoe_adapter(1);
    color("silver") hotshoe_adapter(hotShoeHeightClearance, true);
}

module orangepi_zero_screw_on_plank() {
    union() {
        orangepi_zero_bracket();
        earsForScrewingIntoAPlank(feet, linkThickness, linkHeight, baseSize, baseHeight, totalHeight);
    }
}
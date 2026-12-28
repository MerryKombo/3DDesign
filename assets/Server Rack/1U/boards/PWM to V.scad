include <PWM to V dimensions.scad>
use <../parts/feet.scad>
use <../parts/generic bracket.scad>
use <../parts/generic drilling templates.scad>
use <../parts/dimensions verifier.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>
use <../utils/intersection.scad>
include <PWM to V label.scad>
 
PWM_to_V_feet();
translate(size) PWM_to_V_bracket();
translate(size) translate(size) PWM_to_V_drilling_template();
translate(size) translate(size) translate(size) PWM_to_V_dimensions_verifier();

translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) PWM_to_V_hotShoe_adapters();
translate([- size.x, size.y, size.z]) PWM_to_V_vertical_bracket();

module PWM_to_V_feet() {
    feet_feet(feet,holeSize, baseSize, baseHeight, totalHeight, footSize);
}

module PWM_to_V_bracket() {
    bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, footSize);
    // Next to the first half of a link, between the foot and the centre. It reaches the middle of the link:
    // the link is round, and at this height a label beside it would not touch it
    diagonal = norm(feet[3]);
    labelHeight = 6;
    labelLength = diagonal / 2 - baseSize / 2 - linkThickness / 2;
    rotate([0, 0, atan2(feet[3].y, feet[3].x)]) translate([baseSize / 2, - labelHeight, baseHeight - plateHeight])
        drawLabel(label, labelHeight, labelLength, plateHeight, linkHeight, feet);
}
    
module PWM_to_V_drilling_template() {
   drillTemplate(feet, holeSize, drillTemplateThickness, drillTemplateGuideHeight);
}

module PWM_to_V_dimensions_verifier() {
    verifier_checkDimensions(feet, holeSize, verifierPlateThickness);
}


module PWM_to_V_hotShoe_adapters() {
    PWM_to_V_hotShoe_adapter_main();
    translate([- size.x * 2, 0, 0]) PWM_to_V_hotShoe_adapter_reverted();
    translate([- size.x * 3, 0, 0]) PWM_to_V_hotShoe_adapter_vertical();
    translate([- size.x * 4, 0, 0]) PWM_to_V_hotShoe_adapter_vertical_90_degrees();
}

module PWM_to_V_hotShoe_adapter_reverted() {
    PWM_to_V_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    rotate(a = [0, 0, 180]) translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
        PWM_to_V_bracket();
}

module PWM_to_V_hotShoe_adapter_main() {
    PWM_to_V_hotShoe_adapter_base();
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint) PWM_to_V_bracket();
}

module PWM_to_V_hotShoe_adapter_vertical() {
    PWM_to_V_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module PWM_to_V_hotShoe_adapter_vertical_90_degrees() {
    PWM_to_V_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5]) rotate([0, 0, 90])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module PWM_to_V_vertical_bracket() {
    middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
    //    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    //baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
    baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true, size, footSize);
}

module PWM_to_V_hotShoe_adapter_base() {
    hotshoe_adapter(1);
    color("silver") hotshoe_adapter(hotShoeHeightClearance, true);
}
include <8-ports-fast-ethernet-switch-dimensions.scad>
use <../parts/feet.scad>
use <../parts/generic bracket.scad>
// To draw the rod_module() of this file, include <BOSL2/std.scad> as well
use <../parts/rod mount.scad>
use <../parts/generic drilling templates.scad>
use <../parts/dimensions verifier.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>
use <../utils/intersection.scad>
include <../../../Mobile Studio/15mm rod mount/rod mount.scad>


/*eight_ports_fast_ethernet_switch_feet_feet();
*//*translate(size) eight_ports_fast_ethernet_switch_feet_bracket();
/*translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_drilling_template();
translate(size) translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_hotShoe_adapters();
translate([- size.x, size.y, size.z]) eight_ports_fast_ethernet_switch_feet_vertical_bracket();
translate([- size.x, - size.y, - size.z]) eight_ports_fast_ethernet_switch_feet_rod_module();
*/

module eight_ports_fast_ethernet_switch_feet_feet() {
    feet_feet(feet, holeSize, baseSize, baseHeight, totalHeight, footSize);
}

module eight_ports_fast_ethernet_switch_feet_bracket() {
    bracket_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, footSize);
    echo("Feet is ", feet);
}

module eight_ports_fast_ethernet_switch_feet_drilling_template() {
    drillTemplate(feet, holeSize, drillTemplateThickness, drillTemplateGuideHeight);
}

module eight_ports_fast_ethernet_switch_feet_dimensions_verifier() {
    verifier_checkDimensions(feet, holeSize, verifierPlateThickness);
}


module eight_ports_fast_ethernet_switch_feet_hotShoe_adapters() {
    union() {
        eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_main();
        translate([- size.x * 2, 0, 0]) eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_reverted();
        translate([- size.x * 3, 0, 0]) eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical();
        translate([- size.x * 4, 0, 0]) eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical_90_degrees();
    }
}

module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_reverted() {
    union() {
        eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base();
        middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
        rotate(a = [0, 0, 180]) translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
            eight_ports_fast_ethernet_switch_feet_bracket();
    }
}

module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_main() {
    union() {
        eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base();
        middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
        translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)
            eight_ports_fast_ethernet_switch_feet_bracket();
    }
}

module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical() {
    eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical_90_degrees() {
    eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base();
    // Half a millimetre into the shoe: one part
    translate([0, 0, hotShoeHeightClearance - 0.5]) rotate([0, 0, 90])
        standing_bracket(feet, holeSize, baseSize, baseHeight, totalHeight, linkThickness, linkHeight, size, footSize);
}

module eight_ports_fast_ethernet_switch_feet_vertical_bracket() {
    union() {
        middlePoint = IntersectionOfLines(feet[0], feet[3], feet[2], feet[1]);
        //    translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint)vertical_bracket(feet, holeSize,
        //baseSize, baseHeight, totalHeight, linkThickness, linkHeight);
        translate([0, 0, hotShoeHeightClearance - baseHeight]) translate(- middlePoint) vertical_bracket(feet, holeSize,
        baseSize, baseHeight, totalHeight, linkThickness, linkHeight, true, size, footSize);
    }
}

module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base() {
    union() {
        hotshoe_adapter(1);
        color("silver") hotshoe_adapter(hotShoeHeightClearance, true);
    }
}

module eight_ports_fast_ethernet_switch_feet_rod_module() {
    union() {
        translate([0, 0, bar_z]) rotate([0, 0, 90]) difference() {
            rod_module();
            cube(size = [bar_x, rod_spread - (rod_d + linkThickness), bar_x / 2], center = true);
        }
        minPoint = getMinPoint(feet);
        maxPoint = getMaxPoint(feet);
        echo("Feet is ", feet);
        echo("Max Point is ", maxPoint);
        echo("Min Point is ", minPoint);
        xMaxDistance = maxPoint.x - minPoint.x;
        yMaxDistance = maxPoint.y - minPoint.y;
        echo("Y max distance is ", yMaxDistance);
        echo("X max distance is ", xMaxDistance);
        translate([(- bar_y + xMaxDistance) / 2 - 17, - (bar_x + yMaxDistance) / 2 + 7, bar_z + totalHeight + baseHeight
            ])eight_ports_fast_ethernet_switch_feet_bracket();
    }
}

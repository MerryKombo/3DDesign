// legs.scad brings the modules of BOSL2 with it
include <BOSL2/std.scad>
include <fake top board dimensions.scad>
include <../Server Rack/1U/boards/round tft display 1.scad>
use <../Server Rack/1U/parts/board variants.scad>
include <fake top board label.scad>
use <legs.scad>


/*
fake_top_board_feet();
translate(size) fake_top_board_bracket();
translate(size) translate(size) fake_top_board_drilling_template();
translate(size) translate(size) translate(size) fake_top_board_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) fake_top_board_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    fake_top_board_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) fake_top_board_vertical_bracket();*/

insertBlockHeight = 10;
realHoleSize = 2;
insertRadius = insertRadius(realHoleSize);

union() {
    echo("Feet are", feet);
    feetTranslation = [feet[0][0], feet[0][1], 0];
    echo("Feet translation is", feetTranslation);
    newFeet = feet - [feetTranslation, feetTranslation, feetTranslation, feetTranslation];
    echo("New feet are", newFeet);
    xtranslation = (fakeTopBoard_feet[3][0] - newFeet[3][0]) / 2;
    ytranslation = (fakeTopBoard_feet[3][1] - newFeet[3][1]) / 2;
    echo("X translation is", xtranslation);
    echo("Y translation is", ytranslation);
    difference() {
        fake_top_board_bracket();
        translate([xtranslation, ytranslation, 0])
            for (point = newFeet) {
                // translate(point) bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight);
                // translate(point) insertBlock(realHoleSize, height = insertBlockHeight);
                color("black")
                    translate(point) cylinder(h = insertBlockHeight + .1, d = insertRadius * 2, $fn = 100);
            }
    }
    translate([xtranslation, ytranslation, 0])
        for (point = newFeet) {
            // translate(point) bracket_foot(point, holeSize, baseSize, baseHeight, totalHeight);
            difference() {
                translate(point) insertBlock(realHoleSize, height = insertBlockHeight);
                color("black")
                    translate([0, 0, - .1])translate(point) cylinder(h = insertBlockHeight + .1, d = realHoleSize, $fn =
                    100
                    );
            }
        }
}

//fake_top_board_dimensions_verifier();

function fake_top_board_board() = [
    ["feet", fakeTopBoard_feet], ["size", fakeTopBoard_size], ["holeSize", fakeTopBoard_holeSize],
    ["baseSize", fakeTopBoard_baseSize], ["footSize", fakeTopBoard_footSize], ["baseHeight", fakeTopBoard_baseHeight],
    ["totalHeight", fakeTopBoard_totalHeight], ["linkThickness", fakeTopBoard_linkThickness], ["linkHeight", fakeTopBoard_linkHeight],
    ["verifierPlateThickness", fakeTopBoard_verifierPlateThickness], ["drillTemplateThickness", fakeTopBoard_drillTemplateThickness], ["drillTemplateGuideHeight", fakeTopBoard_drillTemplateGuideHeight],
    ["hotShoeHeightClearance", fakeTopBoard_hotShoeHeightClearance], ["lengthFromBoardHarnessToEars", fakeTopBoard_lengthFromBoardHarnessToEars], ["earsHoleDiameter", fakeTopBoard_earsHoleDiameter]];

module fake_top_board_feet() board_feet(fake_top_board_board());
module fake_top_board_bracket() board_bracket(fake_top_board_board());
module fake_top_board_drilling_template() board_drilling_template(fake_top_board_board());
module fake_top_board_dimensions_verifier() board_dimensions_verifier(fake_top_board_board());
module fake_top_board_hotShoe_adapters() board_hotShoe_adapters(fake_top_board_board());
module fake_top_board_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(fake_top_board_board());
module fake_top_board_hotShoe_adapter_main() board_hotShoe_adapter_main(fake_top_board_board());
module fake_top_board_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(fake_top_board_board());
module fake_top_board_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(fake_top_board_board());
module fake_top_board_vertical_bracket() board_vertical_bracket(fake_top_board_board());
module fake_top_board_hotShoe_adapter_base() board_hotShoe_adapter_base(fake_top_board_board());
module fake_top_board_screw_on_plank() board_screw_on_plank(fake_top_board_board());

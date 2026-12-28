include <friendlyelec R5s dimensions.scad>
include <friendlyelec R5s label.scad>
include <../parts/board.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>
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

function friendlyelec_r5s_board() = boardFromVariables([["labelHeight", baseSize], ["labelPlace", [baseSize * 3 / 4 - linkThickness / 2, - baseSize]], ["labelTextHeight", linkHeight / 2]]);

module friendlyelec_r5s_feet() board_feet(friendlyelec_r5s_board());
module friendlyelec_r5s_bracket() board_bracket(friendlyelec_r5s_board());
module friendlyelec_r5s_drilling_template() board_drilling_template(friendlyelec_r5s_board());
module friendlyelec_r5s_dimensions_verifier() board_dimensions_verifier(friendlyelec_r5s_board());
module friendlyelec_r5s_vertical_bracket() board_vertical_bracket(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapters() board_hotShoe_adapters(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapter_base() board_hotShoe_adapter_base(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapter_main() board_hotShoe_adapter_main(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(friendlyelec_r5s_board());
module friendlyelec_r5s_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(friendlyelec_r5s_board());
module friendlyelec_r5s_screw_on_plank() board_screw_on_plank(friendlyelec_r5s_board());

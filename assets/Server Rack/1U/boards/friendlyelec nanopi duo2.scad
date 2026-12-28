include <friendlyelec nanopi duo2 dimensions.scad>
include <friendlyelec nanopi duo2 label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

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

// Not as far below the link as the other labels: the link would hide this small text
function friendlyelec_nanopi_duo2_board() = boardFromVariables([["labelHeight", linkThickness], ["labelPlace", [baseSize / 2, - 3.4]], ["labelTextHeight", linkHeight / 2], ["labelScale", 0.9]]);

module friendlyelec_nanopi_duo2_feet() board_feet(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_bracket() board_bracket(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_drilling_template() board_drilling_template(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_dimensions_verifier() board_dimensions_verifier(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_vertical_bracket() board_vertical_bracket(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapters() board_hotShoe_adapters(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapter_base() board_hotShoe_adapter_base(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapter_main() board_hotShoe_adapter_main(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(friendlyelec_nanopi_duo2_board());
module friendlyelec_nanopi_duo2_screw_on_plank() board_screw_on_plank(friendlyelec_nanopi_duo2_board());

include <round tft display 1 dimensions.scad>
include <round tft display 1 label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

/*
round_tft_display_1_feet();
translate(size) round_tft_display_1_bracket();
translate(size) translate(size) round_tft_display_1_drilling_template();
translate(size) translate(size) translate(size) round_tft_display_1_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) round_tft_display_1_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    round_tft_display_1_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) round_tft_display_1_vertical_bracket();*/

// round_tft_display_1_bracket();
// round_tft_display_1_dimensions_verifier();

// This label starts below the link: its place is given in the direction of the board, and turned into that of the link
round_tft_display_1_linkAngle = atan2(feet[3].y - feet[0].y, feet[3].x - feet[0].x);
round_tft_display_1_labelShift = linkThickness + baseSize / 3 * 0.8;
function round_tft_display_1_board() = boardFromVariables([["labelHeight", baseSize / 3], ["labelTextHeight", linkHeight / 2],
    ["labelPlace", round_tft_display_1_labelShift * [cos(round_tft_display_1_linkAngle), - sin(round_tft_display_1_linkAngle)]],
    ["labelLength", norm(feet[3]) / 2 - baseSize / 2 - linkThickness * 1.5]]);

module round_tft_display_1_feet() board_feet(round_tft_display_1_board());
module round_tft_display_1_bracket() board_bracket(round_tft_display_1_board());
module round_tft_display_1_drilling_template() board_drilling_template(round_tft_display_1_board());
module round_tft_display_1_dimensions_verifier() board_dimensions_verifier(round_tft_display_1_board());
module round_tft_display_1_vertical_bracket() board_vertical_bracket(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapters() board_hotShoe_adapters(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapter_base() board_hotShoe_adapter_base(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapter_main() board_hotShoe_adapter_main(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(round_tft_display_1_board());
module round_tft_display_1_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(round_tft_display_1_board());
module round_tft_display_1_screw_on_plank() board_screw_on_plank(round_tft_display_1_board());

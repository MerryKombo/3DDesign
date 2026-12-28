include <mangopi mq-pro dimensions.scad>
include <mangopi mq-pro label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

/*
mangopi_mqpro_feet();
translate(size) */ mangopi_mqpro_bracket();
/*translate(size) translate(size) mangopi_mqpro_drilling_template();
translate(size) translate(size) translate(size) mangopi_mqpro_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) mangopi_mqpro_hotShoe_adapters();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    mangopi_mqpro_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) mangopi_mqpro_vertical_bracket();*/

function mangopi_mqpro_board() = boardFromVariables([["labelHeight", baseSize * 0.6], ["labelPlace", [baseSize / 2, - baseSize * 0.65]], ["labelTextHeight", linkHeight / 3]]);

module mangopi_mqpro_feet() board_feet(mangopi_mqpro_board());
module mangopi_mqpro_bracket() board_bracket(mangopi_mqpro_board());
module mangopi_mqpro_drilling_template() board_drilling_template(mangopi_mqpro_board());
module mangopi_mqpro_dimensions_verifier() board_dimensions_verifier(mangopi_mqpro_board());
module mangopi_mqpro_vertical_bracket() board_vertical_bracket(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapters() board_hotShoe_adapters(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapter_base() board_hotShoe_adapter_base(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapter_main() board_hotShoe_adapter_main(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(mangopi_mqpro_board());
module mangopi_mqpro_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(mangopi_mqpro_board());
module mangopi_mqpro_screw_on_plank() board_screw_on_plank(mangopi_mqpro_board());

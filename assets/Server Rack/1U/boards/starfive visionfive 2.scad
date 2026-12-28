include <starfive visionfive 2 dimensions.scad>
include <starfive visionfive 2 label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

/*
starfive_visionfive_2_feet();
translate(size) starfive_visionfive_2_bracket();
translate(size) translate(size) starfive_visionfive_2_drilling_template();
translate(size) translate(size) translate(size) starfive_visionfive_2_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) starfive_visionfive_2_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    starfive_visionfive_2_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) starfive_visionfive_2_vertical_bracket();*/

starfive_visionfive_2_bracket();

function starfive_visionfive_2_board() = boardFromVariables([["labelHeight", baseSize], ["labelPlace", [baseSize / 2, - baseSize]]]);

module starfive_visionfive_2_feet() board_feet(starfive_visionfive_2_board());
module starfive_visionfive_2_bracket() board_bracket(starfive_visionfive_2_board());
module starfive_visionfive_2_drilling_template() board_drilling_template(starfive_visionfive_2_board());
module starfive_visionfive_2_dimensions_verifier() board_dimensions_verifier(starfive_visionfive_2_board());
module starfive_visionfive_2_vertical_bracket() board_vertical_bracket(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapters() board_hotShoe_adapters(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapter_base() board_hotShoe_adapter_base(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapter_main() board_hotShoe_adapter_main(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(starfive_visionfive_2_board());
module starfive_visionfive_2_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(starfive_visionfive_2_board());
module starfive_visionfive_2_screw_on_plank() board_screw_on_plank(starfive_visionfive_2_board());

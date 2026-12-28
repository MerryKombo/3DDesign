include <orangepi one dimensions.scad>
include <orangepi one label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

/*
orangepi_one_feet();
translate(size) orangepi_one_bracket();
translate(size) translate(size) orangepi_one_drilling_template();
translate(size) translate(size) translate(size) orangepi_one_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) orangepi_one_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    orangepi_one_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) orangepi_one_vertical_bracket();*/

orangepi_one_bracket();

function orangepi_one_board() = boardFromVariables([["labelHeight", baseSize], ["labelPlace", [baseSize / 2, - baseSize]]]);

module orangepi_one_feet() board_feet(orangepi_one_board());
module orangepi_one_bracket() board_bracket(orangepi_one_board());
module orangepi_one_drilling_template() board_drilling_template(orangepi_one_board());
module orangepi_one_dimensions_verifier() board_dimensions_verifier(orangepi_one_board());
module orangepi_one_vertical_bracket() board_vertical_bracket(orangepi_one_board());
module orangepi_one_hotShoe_adapters() board_hotShoe_adapters(orangepi_one_board());
module orangepi_one_hotShoe_adapter_base() board_hotShoe_adapter_base(orangepi_one_board());
module orangepi_one_hotShoe_adapter_main() board_hotShoe_adapter_main(orangepi_one_board());
module orangepi_one_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(orangepi_one_board());
module orangepi_one_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(orangepi_one_board());
module orangepi_one_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(orangepi_one_board());
module orangepi_one_screw_on_plank() board_screw_on_plank(orangepi_one_board());

include <orangepi zero dimensions.scad>
include <orangepi zero label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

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

function orangepi_zero_board() = boardFromVariables();

module orangepi_zero_feet() board_feet(orangepi_zero_board());
module orangepi_zero_bracket() board_bracket(orangepi_zero_board());
module orangepi_zero_drilling_template() board_drilling_template(orangepi_zero_board());
module orangepi_zero_dimensions_verifier() board_dimensions_verifier(orangepi_zero_board());
module orangepi_zero_vertical_bracket() board_vertical_bracket(orangepi_zero_board());
module orangepi_zero_hotShoe_adapters() board_hotShoe_adapters(orangepi_zero_board());
module orangepi_zero_hotShoe_adapter_base() board_hotShoe_adapter_base(orangepi_zero_board());
module orangepi_zero_hotShoe_adapter_main() board_hotShoe_adapter_main(orangepi_zero_board());
module orangepi_zero_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(orangepi_zero_board());
module orangepi_zero_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(orangepi_zero_board());
module orangepi_zero_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(orangepi_zero_board());
module orangepi_zero_screw_on_plank() board_screw_on_plank(orangepi_zero_board());

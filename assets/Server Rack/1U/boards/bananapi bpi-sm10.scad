include <bananapi bpi-sm10 dimensions.scad>
include <bananapi bpi-sm10 label.scad>
use <bananapi bpi-sm10 mockup.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>
/*
bananapi_bpi_sm10_feet();
translate(size) bananapi_bpi_sm10_bracket();
translate(size) translate(size) bananapi_bpi_sm10_drilling_template();
translate(size) translate(size) translate(size) bananapi_bpi_sm10_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) bananapi_bpi_sm10_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    bananapi_bpi_sm10_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) bananapi_bpi_sm10_vertical_bracket();*/

bananapi_bpi_sm10_bracket();
// bananapi_bpi_sm10_dimensions_verifier();
// bananapi_bpi_sm10_mockup();

function bananapi_bpi_sm10_board() = boardFromVariables([["labelHeight", baseSize], ["labelPlace", [baseSize * 3 / 4 - linkThickness / 2, - baseSize]], ["labelTextHeight", linkHeight / 2]]);

module bananapi_bpi_sm10_feet() board_feet(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_bracket() board_bracket(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_drilling_template() board_drilling_template(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_dimensions_verifier() board_dimensions_verifier(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_vertical_bracket() board_vertical_bracket(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapters() board_hotShoe_adapters(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapter_base() board_hotShoe_adapter_base(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapter_main() board_hotShoe_adapter_main(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(bananapi_bpi_sm10_board());
module bananapi_bpi_sm10_screw_on_plank() board_screw_on_plank(bananapi_bpi_sm10_board());

include <khadas vim3L dimensions.scad>
include <khadas vim3L label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>
// khadas_vim3L_rod_module() needs <BOSL2/std.scad> in the file that draws it

/*khadas_vim3L_feet();
translate(size)*/ khadas_vim3L_bracket();
/*translate(size) translate(size) khadas_vim3L_drilling_template();
translate(size) translate(size) translate(size) khadas_vim3L_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) khadas_vim3L_hotShoe_adapters();
translate([- size.x, size.y, size.z]) khadas_vim3L_vertical_bracket();
translate([- size.x, - size.y, - size.z]) khadas_vim3L_rod_module();
*/

function khadas_vim3L_board() = boardFromVariables([["labelHeight", baseSize], ["labelPlace", [baseSize / 2, - baseSize]]]);

module khadas_vim3L_feet() board_feet(khadas_vim3L_board());
module khadas_vim3L_bracket() board_bracket(khadas_vim3L_board());
module khadas_vim3L_drilling_template() board_drilling_template(khadas_vim3L_board());
module khadas_vim3L_dimensions_verifier() board_dimensions_verifier(khadas_vim3L_board());
module khadas_vim3L_vertical_bracket() board_vertical_bracket(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapters() board_hotShoe_adapters(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapter_base() board_hotShoe_adapter_base(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapter_main() board_hotShoe_adapter_main(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(khadas_vim3L_board());
module khadas_vim3L_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(khadas_vim3L_board());
module khadas_vim3L_rod_module() board_rod_module(khadas_vim3L_board());

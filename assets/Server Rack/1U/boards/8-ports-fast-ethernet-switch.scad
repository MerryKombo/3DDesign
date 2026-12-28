include <8-ports-fast-ethernet-switch-dimensions.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>
// eight_ports_fast_ethernet_switch_feet_rod_module() needs <BOSL2/std.scad> in the file that draws it


/*eight_ports_fast_ethernet_switch_feet_feet();
*//*translate(size) eight_ports_fast_ethernet_switch_feet_bracket();
/*translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_drilling_template();
translate(size) translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) eight_ports_fast_ethernet_switch_feet_hotShoe_adapters();
translate([- size.x, size.y, size.z]) eight_ports_fast_ethernet_switch_feet_vertical_bracket();
translate([- size.x, - size.y, - size.z]) eight_ports_fast_ethernet_switch_feet_rod_module();
*/

function eight_ports_fast_ethernet_switch_feet_board() = boardFromVariables();

module eight_ports_fast_ethernet_switch_feet_feet() board_feet(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_bracket() board_bracket(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_drilling_template() board_drilling_template(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_dimensions_verifier() board_dimensions_verifier(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_vertical_bracket() board_vertical_bracket(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapters() board_hotShoe_adapters(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_base() board_hotShoe_adapter_base(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_main() board_hotShoe_adapter_main(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(eight_ports_fast_ethernet_switch_feet_board());
module eight_ports_fast_ethernet_switch_feet_rod_module() board_rod_module(eight_ports_fast_ethernet_switch_feet_board());

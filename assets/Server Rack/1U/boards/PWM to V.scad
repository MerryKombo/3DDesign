include <PWM to V dimensions.scad>
include <PWM to V label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>
 
PWM_to_V_feet();
translate(size) PWM_to_V_bracket();
translate(size) translate(size) PWM_to_V_drilling_template();
translate(size) translate(size) translate(size) PWM_to_V_dimensions_verifier();

translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) PWM_to_V_hotShoe_adapters();
translate([- size.x, size.y, size.z]) PWM_to_V_vertical_bracket();

function PWM_to_V_board() = boardFromVariables();

module PWM_to_V_feet() board_feet(PWM_to_V_board());
module PWM_to_V_bracket() board_bracket(PWM_to_V_board());
module PWM_to_V_drilling_template() board_drilling_template(PWM_to_V_board());
module PWM_to_V_dimensions_verifier() board_dimensions_verifier(PWM_to_V_board());
module PWM_to_V_vertical_bracket() board_vertical_bracket(PWM_to_V_board());
module PWM_to_V_hotShoe_adapters() board_hotShoe_adapters(PWM_to_V_board());
module PWM_to_V_hotShoe_adapter_base() board_hotShoe_adapter_base(PWM_to_V_board());
module PWM_to_V_hotShoe_adapter_main() board_hotShoe_adapter_main(PWM_to_V_board());
module PWM_to_V_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(PWM_to_V_board());
module PWM_to_V_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(PWM_to_V_board());
module PWM_to_V_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(PWM_to_V_board());

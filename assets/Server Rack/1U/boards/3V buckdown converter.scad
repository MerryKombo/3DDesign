include <3V buckdown converter dimensions.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

3V_buckdown_converter_feet();
translate(size) 3V_buckdown_converter_bracket();
translate(size) translate(size) 3V_buckdown_converter_drilling_template();
translate(size) translate(size) translate(size) 3V_buckdown_converter_dimensions_verifier();

translate([ - size.x * 4, size.y * 4, size.z]) translate(size) translate(size) translate(size) 3V_buckdown_converter_hotShoe_adapters();

translate([ - size.x * 5, size.y * 5, size.z]) 3V_buckdown_converter_vertical_bracket();

function board_3V_buckdown_converter() = boardFromVariables();

module 3V_buckdown_converter_feet() board_feet(board_3V_buckdown_converter());
module 3V_buckdown_converter_bracket() board_bracket(board_3V_buckdown_converter());
module 3V_buckdown_converter_drilling_template() board_drilling_template(board_3V_buckdown_converter());
module 3V_buckdown_converter_dimensions_verifier() board_dimensions_verifier(board_3V_buckdown_converter());
module 3V_buckdown_converter_vertical_bracket() board_vertical_bracket(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapters() board_hotShoe_adapters(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapter_base() board_hotShoe_adapter_base(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapter_main() board_hotShoe_adapter_main(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(board_3V_buckdown_converter());
module 3V_buckdown_converter_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(board_3V_buckdown_converter());

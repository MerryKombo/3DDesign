include <battery charger dimensions.scad>
include <battery charger label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

battery_charger_feet();
translate(size) battery_charger_bracket();
translate(size) translate(size) battery_charger_drilling_template();
translate(size) translate(size) translate(size) battery_charger_dimensions_verifier();

translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) battery_charger_hotShoe_adapters()
;
translate([- size.x, size.y, size.z]) battery_charger_vertical_bracket();

function battery_charger_board() = boardFromVariables();

module battery_charger_feet() board_feet(battery_charger_board());
module battery_charger_bracket() board_bracket(battery_charger_board());
module battery_charger_drilling_template() board_drilling_template(battery_charger_board());
module battery_charger_dimensions_verifier() board_dimensions_verifier(battery_charger_board());
module battery_charger_vertical_bracket() board_vertical_bracket(battery_charger_board());
module battery_charger_hotShoe_adapters() board_hotShoe_adapters(battery_charger_board());
module battery_charger_hotShoe_adapter_base() board_hotShoe_adapter_base(battery_charger_board());
module battery_charger_hotShoe_adapter_main() board_hotShoe_adapter_main(battery_charger_board());
module battery_charger_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(battery_charger_board());
module battery_charger_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(battery_charger_board());
module battery_charger_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(battery_charger_board());

include <128x64-oled-screen-dimensions.scad>
include <128x64-oled-screen-label.scad>
include <../parts/board from variables.scad>
use <../parts/board variants.scad>

/*
128x64_oled_screen_feet();
translate(size) 128x64_oled_screen_bracket();
translate(size) translate(size) 128x64_oled_screen_drilling_template();
translate(size) translate(size) translate(size) 128x64_oled_screen_dimensions_verifier();
translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) 128x64_oled_screen_hotShoe_adapters();*/
/*translate([- size.x, size.y, size.z]) translate(size) translate(size) translate(size) translate(size)
    128x64_oled_screen_screw_on_plank();*/
/*translate([- size.x, size.y, size.z]) 128x64_oled_screen_vertical_bracket();*/

// 128x64_oled_screen_bracket();

function board_128x64_oled_screen() = boardFromVariables([["label", ""]]);

module 128x64_oled_screen_feet() board_feet(board_128x64_oled_screen());
module 128x64_oled_screen_bracket() board_bracket(board_128x64_oled_screen());
module 128x64_oled_screen_drilling_template() board_drilling_template(board_128x64_oled_screen());
module 128x64_oled_screen_dimensions_verifier() board_dimensions_verifier(board_128x64_oled_screen());
module 128x64_oled_screen_vertical_bracket() board_vertical_bracket(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapters() board_hotShoe_adapters(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapter_base() board_hotShoe_adapter_base(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapter_main() board_hotShoe_adapter_main(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapter_reverted() board_hotShoe_adapter_reverted(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapter_vertical() board_hotShoe_adapter_vertical(board_128x64_oled_screen());
module 128x64_oled_screen_hotShoe_adapter_vertical_90_degrees() board_hotShoe_adapter_vertical_90_degrees(board_128x64_oled_screen());
module 128x64_oled_screen_screw_on_plank() board_screw_on_plank(board_128x64_oled_screen());

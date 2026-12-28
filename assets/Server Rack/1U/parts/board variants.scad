// All parts for one board, made from its data: feet, bracket, drilling template, plates for the hot shoe of a camera...
// A new board is a list of names and values, nothing else:
//
//     use <../parts/board variants.scad>
//     board = [["feet", [[0, 0, 0], [42.11, 0, 0], [0, 40.11, 0], [42.11, 40.11, 0]]], ["size", [48, 46, 2]], ["label", "My board"]];
//     board_bracket(board);
//
// Values, in mm. feet and size are always needed, the others have the defaults below:
//   feet    middles of the four holes: front left, front right, rear left, rear right
//   size    [x, y, z] of the board
//   lengthFromBoardHarnessToEars, earsHoleDiameter    needed for board_screw_on_plank(): from the outer holes to the screws, and their holes
//   label   text beside a link of the bracket. No text, no label
//   labelPlace, labelLength    place along and beside the link from the first hole to the last one, and length
// "board from variables.scad" makes the list from the variables of a dimension file.
use <board rods.scad>
use <dimensions verifier.scad>
use <feet.scad>
use <generic bracket.scad>
use <generic drilling templates.scad>
use <label.scad>
use <../utils/intersection.scad>
use <../../../Mobile Studio/hot shoe/files/hotshoe_adapter_v2.scad>

defaults = [
    ["holeSize", 3], ["baseSize", 9], ["footSize", 5], ["baseHeight", 3], ["totalHeight", 7],
    ["linkThickness", 3], ["linkHeight", 2],
    ["verifierPlateThickness", 0.4], ["drillTemplateThickness", 1], ["drillTemplateGuideHeight", 20],
    ["hotShoeHeightClearance", 5],
    ["lengthFromBoardHarnessToEars", undef], ["earsHoleDiameter", undef],     // needed for a board on a plank
    ["label", ""], ["plateHeight", 0.4], ["labelHeight", 6], ["labelTextHeight", undef], ["labelScale", 1],
    ["labelPlace", undef], ["labelLength", undef]];     // undef: worked out from the other values

// Example, drawn when this file is opened. "use" does not draw it
example = [["feet", [[0, 0, 0], [42.11, 0, 0], [0, 40.11, 0], [42.11, 40.11, 0]]], ["size", [48, 46, 2]], ["label", "My board"]];
board_bracket(example);

names = concat(["feet", "size"], [for (d = defaults) d[0]]);
function find(list, key) = [for (e = list) if (e[0] == key) e[1]];
function boardValue(board, key) = let (own = find(board, key)) len(own) > 0 ? own[0] : find(defaults, key)[0];

// Stops with an error if a value is missing or has a wrong name
module boardCheck(board) {
    for (e = board) assert(len(find([for (n = names) [n, 1]], e[0])) == 1, str("Unknown value of a board: ", e[0]));
    assert(is_list(boardValue(board, "feet")) && len(boardValue(board, "feet")) == 4, "A board needs four feet");
    assert(is_list(boardValue(board, "size")) && len(boardValue(board, "size")) == 3, "A board needs its size, [x, y, z]");
}

module board_feet(board) {
    boardCheck(board);
    function v(key) = boardValue(board, key);
    feet_feet(v("feet"), v("holeSize"), v("baseSize"), v("baseHeight"), v("totalHeight"), v("footSize"));
}

module board_bracket(board) {
    boardCheck(board);
    function v(key) = boardValue(board, key);
    bracket_bracket(v("feet"), v("holeSize"), v("baseSize"), v("baseHeight"), v("totalHeight"), v("linkThickness"), v("linkHeight"), v("footSize"));
    if (v("label") != "") board_label(board);
}

// Next to the first half of a link, between the foot and the centre. By default it reaches the middle of the link:
// the link is round, and at this height a label beside it would not touch it
module board_label(board) {
    function v(key) = boardValue(board, key);
    function or(value, other) = is_undef(value) ? other : value;
    feet = v("feet");
    link = feet[3] - feet[0];
    place = or(v("labelPlace"), [v("baseSize") / 2, - v("labelHeight")]);
    length = or(v("labelLength"), norm([link.x, link.y]) / 2 - v("baseSize") / 2 - v("linkThickness") / 2);
    translate([feet[0].x, feet[0].y, 0]) rotate([0, 0, atan2(link.y, link.x)])
        translate([place.x, place.y, v("baseHeight") - v("plateHeight")]) scale(v("labelScale"))
            drawLabel(v("label"), v("labelHeight"), length, v("plateHeight"), or(v("labelTextHeight"), v("linkHeight")), feet);
}

module board_drilling_template(board) {
    boardCheck(board);
    drillTemplate(boardValue(board, "feet"), boardValue(board, "holeSize"), boardValue(board, "drillTemplateThickness"), boardValue(board, "drillTemplateGuideHeight"));
}

module board_dimensions_verifier(board) {
    boardCheck(board);
    verifier_checkDimensions(boardValue(board, "feet"), boardValue(board, "holeSize"), boardValue(board, "verifierPlateThickness"));
}

// The bracket with the point where its links cross on the origin
module centred(board) {
    feet = boardValue(board, "feet");
    translate([0, 0, boardValue(board, "hotShoeHeightClearance") - boardValue(board, "baseHeight")])
        translate(- IntersectionOfLines(feet[0], feet[3], feet[2], feet[1])) children();
}

module board_vertical_bracket(board) {
    boardCheck(board);
    function v(key) = boardValue(board, key);
    centred(board) vertical_bracket(v("feet"), v("holeSize"), v("baseSize"), v("baseHeight"), v("totalHeight"), v("linkThickness"), v("linkHeight"), true, v("size"), v("footSize"));
}

// All four side by side, to look at them
module board_hotShoe_adapters(board) {
    // Not closer than the shoes are wide, they are wider than the smallest board
    x = max(boardValue(board, "size").x, 30);
    board_hotShoe_adapter_main(board);
    translate([- x * 2, 0, 0]) board_hotShoe_adapter_reverted(board);
    translate([- x * 3, 0, 0]) board_hotShoe_adapter_vertical(board);
    translate([- x * 4, 0, 0]) board_hotShoe_adapter_vertical_90_degrees(board);
}

module board_hotShoe_adapter_base(board) {
    hotshoe_adapter(1);
    color("silver") hotshoe_adapter(boardValue(board, "hotShoeHeightClearance"), true);
}

module board_hotShoe_adapter_main(board) {
    board_hotShoe_adapter_base(board);
    centred(board) board_bracket(board);
}

module board_hotShoe_adapter_reverted(board) {
    board_hotShoe_adapter_base(board);
    rotate([0, 0, 180]) centred(board) board_bracket(board);
}

module board_hotShoe_adapter_vertical(board, angle = 0) {
    boardCheck(board);
    function v(key) = boardValue(board, key);
    board_hotShoe_adapter_base(board);
    // Half a millimetre into the shoe: one part
    translate([0, 0, v("hotShoeHeightClearance") - 0.5]) rotate([0, 0, angle])
        standing_bracket(v("feet"), v("holeSize"), v("baseSize"), v("baseHeight"), v("totalHeight"), v("linkThickness"), v("linkHeight"), v("size"), v("footSize"));
}

module board_hotShoe_adapter_vertical_90_degrees(board) {
    board_hotShoe_adapter_vertical(board, 90);
}

module board_screw_on_plank(board) {
    function v(key) = boardValue(board, key);
    for (key = ["lengthFromBoardHarnessToEars", "earsHoleDiameter"]) assert(!is_undef(v(key)), str("A board on a plank needs ", key));
    board_bracket(board);
    earsForScrewingIntoAPlank(v("feet"), v("linkThickness"), v("linkHeight"), v("baseSize"), v("baseHeight"), v("totalHeight"), v("holeSize"),
        v("lengthFromBoardHarnessToEars"), v("earsHoleDiameter"), v("footSize"));
}

// On two 15 mm rods. The file that draws it has to include <BOSL2/std.scad>, see "rod mount.scad"
module board_rod_module(board) {
    feet = boardValue(board, "feet");
    on_rods(getMaxPoint(feet) - getMinPoint(feet), boardValue(board, "linkThickness"), boardValue(board, "totalHeight") + boardValue(board, "baseHeight"))
        board_bracket(board);
}

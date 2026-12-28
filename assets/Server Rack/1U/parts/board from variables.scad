// For the files in boards/: include this one after the dimension file and the label file.
// boardFromVariables() makes the list for "board variants.scad" from their variables, so that no value is written twice.
// A variable that is missing or misspelled in the dimension file stops the render: a default would give a wrong part.
// more: values that are not in these files, or that have to replace theirs
function boardFromVariables(more = []) = concat(more, [for (e = [
    ["feet", is_undef(feet) ? undef : feet], ["size", is_undef(size) ? undef : size],
    ["holeSize", is_undef(holeSize) ? undef : holeSize], ["baseSize", is_undef(baseSize) ? undef : baseSize],
    ["footSize", is_undef(footSize) ? undef : footSize],
    ["baseHeight", is_undef(baseHeight) ? undef : baseHeight], ["totalHeight", is_undef(totalHeight) ? undef : totalHeight],
    ["linkThickness", is_undef(linkThickness) ? undef : linkThickness], ["linkHeight", is_undef(linkHeight) ? undef : linkHeight],
    ["verifierPlateThickness", is_undef(verifierPlateThickness) ? undef : verifierPlateThickness],
    ["drillTemplateThickness", is_undef(drillTemplateThickness) ? undef : drillTemplateThickness],
    ["drillTemplateGuideHeight", is_undef(drillTemplateGuideHeight) ? undef : drillTemplateGuideHeight],
    ["hotShoeHeightClearance", is_undef(hotShoeHeightClearance) ? undef : hotShoeHeightClearance]
]) assert(!is_undef(e[1]), str("The dimension file has no ", e[0])) e],
    // Only for a board on a plank: board_screw_on_plank() stops without them. Not checked here: the rack has an
    // earsHoleDiameter of its own, which reaches the boards of the switch modules
    [for (e = [["lengthFromBoardHarnessToEars", is_undef(lengthFromBoardHarnessToEars) ? undef : lengthFromBoardHarnessToEars],
        ["earsHoleDiameter", is_undef(earsHoleDiameter) ? undef : earsHoleDiameter]]) if (!is_undef(e[1])) e],
    // Not every board has a label. One of these without the other is a misspelled name
    bothOrNone("label", is_undef(label) ? undef : label, "plateHeight", is_undef(plateHeight) ? undef : plateHeight));
function bothOrNone(name1, value1, name2, value2) =
    assert(is_undef(value1) == is_undef(value2), str("The files of the board have no ", is_undef(value1) ? name1 : name2, ", only ", is_undef(value1) ? name2 : name1))
    is_undef(value1) ? [] : [[name1, value1], [name2, value2]];

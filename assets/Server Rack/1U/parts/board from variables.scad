// For the files in boards/: include this one after the dimension file and the label file.
// boardFromVariables() makes the list for "board variants.scad" from their variables, so that no value is written twice.
// more: values that are not in these files, or that have to replace theirs
function boardFromVariables(more = []) = concat(more, [for (e = [
    ["feet", feet], ["size", size],
    ["holeSize", holeSize], ["baseSize", baseSize], ["footSize", footSize], ["baseHeight", baseHeight], ["totalHeight", totalHeight],
    ["linkThickness", linkThickness], ["linkHeight", linkHeight],
    ["verifierPlateThickness", verifierPlateThickness],
    ["drillTemplateThickness", drillTemplateThickness], ["drillTemplateGuideHeight", drillTemplateGuideHeight],
    ["hotShoeHeightClearance", hotShoeHeightClearance],
    // Not every board has these
    ["lengthFromBoardHarnessToEars", is_undef(lengthFromBoardHarnessToEars) ? undef : lengthFromBoardHarnessToEars],
    ["earsHoleDiameter", is_undef(earsHoleDiameter) ? undef : earsHoleDiameter],
    ["label", is_undef(label) ? undef : label], ["plateHeight", is_undef(plateHeight) ? undef : plateHeight]
]) if (!is_undef(e[1])) e]);

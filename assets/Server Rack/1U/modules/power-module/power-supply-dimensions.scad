include <NopSCADlib/lib.scad>
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/iecs.scad>
include <NopSCADlib/vitamins/iec.scad>
include <../module-dimensions.scad>

include <NopSCADlib/vitamins/blowers.scad>

powerSupplyRatio = 1.1;

iecBodyType = 1;
iecBodyWidth = iec_body_w(iecs[iecBodyType]);
iecBodyHeight = iec_body_h(iecs[iecBodyType]);
iecBodyLength = 25;

S_96_12 =
    ["S_96_12", "S_96_12", // part name
    159, 98, 38, // length, width, height,
    M3_pan_screw, M3_clearance_radius, // screw type and clearance
    false, // true if ATX style
    11, // terminals bay depth
    4.5, // heatsink bay depth
        [// terminals
        7, // count
        11, // y offset
        mw_terminals],
    false, // same field as in the NopSCADlib power supplies
    // faces
        [
            [// f_bottom, bottom
                [// holes
                    [82.5, - 40], [82.5, 40], [- 37.5, - 40], [- 37.5, 40]],
            1.5, // thickness
                []], // cutouts
            [[], 0.5, [], true], // grill
            [[], 0.5, [[[- 49, - 19], [- 49, - 11.5], [- 40, - 11.5], [- 40, 5], [47.5, 5], [47.5, - 19]]]],
        // f_top, top
            [[], 1.5, [[[- 49, - 19], [- 49, - 6], [37.5, - 6], [37.5, - 12.5], [49, - 12.5], [49, - 19]]]],
        // f_left, front (terminals) after rotation
            [[[- 77.5, 1], [79.5, 9.5], [79.5, - 9.5]], 1.5, []], // f_right, back after rotation
            [[], 0.5, [], true],
        ],
        []
    ];

// PD_150_12 and S_300_12 come from NopSCADlib/vitamins/psus.scad
powerSupplyBase = PD_150_12; // S_96_12;//

powerSupplyWidth = powerSupplyBase[3];
powerSupplyHeight = powerSupplyBase[4];;
powerSupplyLength = powerSupplyBase[2];
powerSupplyModuleBlower = PE4020;

powerSupplyModuleLength = powerSupplyLength + iecBodyLength;

psuLength = psu_length(powerSupplyBase);
psuModuleWidth = ceil((powerSupplyWidth + blower_width(powerSupplyModuleBlower)) / (moduleWidth - 2 * wallThickness));
powerSupplyModuleFanSize = blower_length(powerSupplyModuleBlower);
echo("powerSupplyModuleFanSize is ", powerSupplyModuleFanSize);
// Let's try to make this module as long as a multiple of the basic module
psuModuleRatioBase = ((powerSupplyWidth + powerSupplyModuleFanSize) * powerSupplyRatio) / (moduleLength - 2 * (
rodSurroundingDiameter + surroundingDiameter));

// Ok, everything can fit, but will that be practical? Let's give a little bit of space
psuNeedRoomRatio = 1.1;

echo("The psu module floor is ", floor(psuModuleRatioBase));
echo("The psu module ratio is ", ceil(psuModuleRatioBase));
psuTempModuleRatio = (ceil(psuModuleRatioBase) + floor(psuModuleRatioBase)) / 2;
psuModuleRatio = psuTempModuleRatio * moduleLength * psuNeedRoomRatio > psuTempModuleRatio? ceil(psuModuleRatioBase):
psuTempModuleRatio;

echo("The psu module ratio is ", psuModuleRatio);

psuModuleLength = psuModuleRatio * moduleLength - dovetailHeight;
if (psuModuleLength > printerMaxSize) {
echo("ERROR ! PSU module length is bigger than printerMaxSize!!!");
}
echo("PSU module length will be ", psuModuleLength, " (", psuModuleRatio, ")");
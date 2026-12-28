include <NopSCADlib/lib.scad>
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/iecs.scad>
include <NopSCADlib/vitamins/iec.scad>

include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/psus.scad>

use <NopSCADlib/utils/layout.scad>

include <NopSCADlib/utils/layout.scad>
include <NopSCADlib/core.scad>
include <NopSCADlib/vitamins/blowers.scad>
include <../module-dimensions.scad>
include <BOSL2/std.scad>
// "use": module.scad draws a slot of its own when it is included
use <../module.scad>
include <power-supply-dimensions.scad>

include <../../utils/hexgrid.scad>

include <scallop.scad>

powerSupplyModule(hiveWall = true, iec = true, psu = true, blower = true, cleanup = true);
//powerSupplyModule(hiveWall = false, iec = false, psu = false, blower = false, cleanup = true);
//powerSupplyModule(iec = true, psu = true, blower = true);

module powerSupplyModule(hiveWall = true, iec = false, psu = false, blower = false, cleanup = true) {
    //echo("IEC body width is : ", iecBodyWidth);
    //echo("IEC body height is : ", iecBodyHeight);

    echo("The power supply length is", psuLength);
    echo("The power module width is", moduleWidth);
    echo("We would then need ", psuModuleWidth, " modules to host the PSU");

    difference() {
        union() {
            difference() {
                union() {
                    // The full module
                    basicModule(psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight, pinsPath = false, nutRecess
                    =
                    false, rearDovetails = false, frontDovetails = true);
                    powerSupplyModuleWalls(hiveWall, iec, blower = false);
                }
                // We dig a big funky hole inside it
                /*   translate([0, powerSupplyLength, 0]) cube([powerSupplyWidth + 2 * wallThickness, dovetailHeight * 1.1,
                       moduleHeight * 1.1]);*/
                powerSupplySideWallTrack();
                translate([0, psuModuleLength - (psuModuleLength - powerSupplyLength) / 2, 0]) rotate([0, 0, 270])
                    color("purple")  powerSupplySideWallTrackNotTranslated();
            }
            // This is a comment :-D
            if (psu) {
                powerSupply();
            }
            // The vent itself, not the hole that represents its projection
            blowerScallopedVent(hole = false);

            // The red inserts
            powerSupplySideWallInsert();
            translate([0, - powerSupplyLength * .9, 0]) powerSupplySideWallInsert(true);

            // The rear blower fan
            /* translate([psuModuleWidth * moduleWidth - blower_depth(PE4020) - wallThickness, psuModuleLength -
             rodSurroundingDiameter - surroundingDiameter, 0])*/ powerSupplyRearBlower(blower);
            /*difference() {
            cube([blower_length(PE4020), blower_length(PE4020), blower_depth(PE4020)]);
            blower_hole_positions(PE4020) cylinder(d = 3, h = blower_depth(PE4020));

        }*/
            // The bottom
            hull() {
                maxBlowerSize = blower_width(powerSupplyModuleBlower) > blower_length(powerSupplyModuleBlower)?
                    blower_width
                    (powerSupplyModuleBlower): blower_length(powerSupplyModuleBlower);
                echo("maxBlowerSize is ", maxBlowerSize);
                powerSupplyBottom(1.05 * (powerSupplyWidth), psuModuleLength, basePlateThickness);
                // The base plate for the blower fan
                translate([1.05 * (powerSupplyWidth), psuModuleLength - (maxBlowerSize + rodSurroundingDiameter +
                    surroundingDiameter), 0])
                    powerSupplyBottom(maxBlowerSize + surroundingDiameter + rodSurroundingDiameter, maxBlowerSize +
                        surroundingDiameter + rodSurroundingDiameter, basePlateThickness);
            }
        }
        if (cleanup) {
            cleanUpTopAndBottom();
        }
    }
}

module powerSupplyBottom(width, length, thickness = basePlateThickness) {
    cube([width, length, thickness]);
}

module cleanUpTopAndBottom() {
    union() {
        translate([0, 0, - moduleHeight]) cube([psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight]);
        translate([0, 0, moduleHeight]) cube([psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight]);
        translate([0, psuModuleLength, 0]) cube([psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight]);
    }
}

module powerSupplyRearBlower(displayBlower = true) {
    /*blower_top(powerSupplyModuleBlower)*/

    translate([wallThickness + powerSupplyWidth * 1.05, psuModuleLength - (rodSurroundingDiameter +
        surroundingDiameter),
            moduleHeight - surroundingDiameter * 2])
        union() {
            // The Blower itself
            if (displayBlower) {
                rotate([0, 180, 180]) blower(powerSupplyModuleBlower);
            }
            // The plate the feet will rest one
            color("blue") translate([0, 0, - moduleHeight + surroundingDiameter * 2]) linear_extrude(height =
            basePlateThickness) projection() rotate([0, 180, 180]) blower(powerSupplyModuleBlower);
            // The scallop to link the blower to the outside

            // The feet
            rotate([0, 180, 180]) powerSupplyRearBlowerFeet();
        }
}

module blowerScallopedVent(hole = true) {
    size = [blower_exit(powerSupplyModuleBlower), moduleHeight - 2 * (rodSurroundingDiameter -
        surroundingDiameter)];
    if (hole) {
        /*wallThickness + powerSupplyWidth * 1.05, psuModuleLength - (rodSurroundingDiameter +
        surroundingDiameter),
            moduleHeight - surroundingDiameter * 2]*/
        /*color("red") translate([wallThickness + powerSupplyWidth * 1.05 + size.x - surroundingDiameter,
                psuModuleLength - size.y / 2, surroundingDiameter + rodSurroundingDiameter]) rotate([90, 0, 180]) cube(
        size = [size.x - 2 * surroundingDiameter, moduleHeight - 2 * (surroundingDiameter + rodSurroundingDiameter),
            size.y], center = false);*/
    } else {
        translate([wallThickness + powerSupplyWidth * 1.05 - surroundingDiameter,
                psuModuleLength - (surroundingDiameter + rodSurroundingDiameter), surroundingDiameter +
                rodSurroundingDiameter])
            color("beige")/* translate([0, rodSurroundingDiameter + surroundingDiameter, - size.y - (
            rodSurroundingDiameter - 3 * surroundingDiameter)])*/ rotate([0, 0, 180]) scallopedVent(size);
    }
}

module powerSupplyRearBlowerFeet() {
    screwHoles = blower_screw_holes(powerSupplyModuleBlower);
    echo("The Blower Screw Holes coordinates are ", screwHoles);
    for (currentPoint = screwHoles) {
        color("blue") translate([currentPoint.x, currentPoint.y, blower_lug(powerSupplyModuleBlower)])
            powerSupplyRearBlowerFoot();
        color("blue") powerSupplyRearBlowerFootRibs(currentPoint);
    }
}

// Two triangles that hold a foot on the base plate. They run along the edges of the blower: its air intake is
// between the feet. Like the feet, they are drawn upside down: z = 0 is the top of the blower.
// Not tested in print
module powerSupplyRearBlowerFootRibs(foot) {
    ribThickness = 2.4;
    ribLength = 13;
    // The body of the blower ends here
    top = blower_depth(powerSupplyModuleBlower) + 1;
    base = moduleHeight - 2 * surroundingDiameter;
    middle = [blower_length(powerSupplyModuleBlower), blower_width(powerSupplyModuleBlower)] / 2;
    difference() {
        for (direction = [[sign(middle.x - foot.x), 0], [0, sign(middle.y - foot.y)]])
            translate([foot.x, foot.y, 0]) rotate([90, 0, atan2(direction.y, direction.x)])
                linear_extrude(ribThickness, center = true) polygon([[0, top], [0, base], [ribLength, base]]);
        translate([foot.x, foot.y, 0]) cylinder(d = blower_screw_hole(powerSupplyModuleBlower), h = moduleHeight);
    }
}

module powerSupplyRearBlowerFoot() {
    difference() {
        cylinder(d = blower_screw_hole(powerSupplyModuleBlower) + 2, h = moduleHeight - (blower_depth(
        powerSupplyModuleBlower)) + surroundingDiameter * 2);
        cylinder(d = blower_screw_hole(powerSupplyModuleBlower), h = moduleHeight - surroundingDiameter * 2);
    }
}

module powerSupplyModuleWalls(hiveWallBuilding = true, iec = false, blower = false) {
    powerSupplySideWall(translateWall = true);
    //powerSupplyRearWall();
    translate([wallThickness, psuModuleLength, 0]) powerSupplyRearWallDebug(hiveWallBuilding, iec, blower = false);
    powerSupplyFrontWall(hiveWallBuilding);
}

module powerSupplyFrontWall(hiveWall = true) {
    union() {
        difference() {
            union() {
                // The wall
                if (hiveWall) {
                    union() {
                        // The ventilated wall
                        // first arg is vector that defines the bounding box, length, width, height
                        // second arg in the 'diameter' of the holes. In OpenScad, this refers to the corner-to-corner diameter, not flat-to-flat
                        // this diameter is 2/sqrt(3) times larger than flat to flat
                        // third arg is wall thickness.  This also is measured that the corners, not the flats.
                        translate([wallThickness, wallThickness, 0]) rotate([90, 0, 0]) hexgrid([
                                    psuModuleWidth *
                                    moduleWidth - 2 * wallThickness, moduleHeight, wallThickness], 5, 1);
                        union() {
                            translate([wallThickness, 0, 0]) cube([psuModuleWidth * moduleWidth - 2 * wallThickness,
                                wallThickness, wallThickness]);
                            translate([wallThickness, 0, moduleHeight - wallThickness]) cube([psuModuleWidth *
                                moduleWidth - 2 * wallThickness, wallThickness, wallThickness]);
                        }
                    }
                } else {
                    translate([wallThickness, wallThickness, 0]) rotate([90, 0, 0]) cube([
                                psuModuleWidth *
                                moduleWidth - 2 * wallThickness, moduleHeight, wallThickness]);
                }
            }
            translate([0, (threadedRodDiameter + surroundingDiameter * 2) / 2 + threadedRodDiameter, 0])  scale([1 / 1.1
                , 1, 1]) color("black") moduleThreadedRod();
            //scale([1.1, 1, 1])
        }
    }
}

module powerSupplyRearWallDebug(hiveWall = true, iec = false, blower = false) {
    union() {
        difference() {
            union() {
                // The wall
                //translate([0, - wallThickness, 0]) cube([iec_width(iecs[iecBodyType]) * 1.5, wallThickness, moduleHeight                    ]);
                translate([0, - wallThickness, 0]) rounded_cube_xy([iec_width(iecs[iecBodyType]) * 1.5, wallThickness,
                    moduleHeight], wallThickness / 2.2);
                translate([0, - wallThickness, 0]) cube([wallThickness, wallThickness, moduleHeight]);
                if (hiveWall) {
                    // The ventilated wall
                    // first arg is vector that defines the bounding box, length, width, height
                    // second arg in the 'diameter' of the holes. In OpenScad, this refers to the corner-to-corner diameter, not flat-to-flat
                    // this diameter is 2/sqrt(3) times larger than flat to flat
                    // third arg is wall thickness.  This also is measured that the corners, not the flats.
                    difference() {
                        translate([0, 0, 0]) rotate([90, 0, 0]) hexgrid([
                                    psuModuleWidth *
                                    moduleWidth - 2 * wallThickness, moduleHeight, wallThickness], 5, 1);}
                    // The size of the hole
                    blowerScallopedVent(hole = true);
                }
            }
            moduleThreadedRod();
            translate([0, 0, moduleHeight - rodSurroundingDiameter - surroundingDiameter]) moduleThreadedRod();
            // The IEC hole
            translate([iecBodyWidth + wallThickness, 0, iecBodyHeight / 2 + rodSurroundingDiameter +
                surroundingDiameter + 1]) rotate([90, 0, 180]) iec_holes(iecs[iecBodyType], h = 100, poly = false,
            horizontal = false,
            insert = false);
        }
        // The IEC plug
        if (iec) {
            translate([iecBodyWidth + wallThickness, 0, iecBodyHeight / 2 + rodSurroundingDiameter +
                surroundingDiameter + 1]) rotate([90, 0, 180]) iec_assembly(iecs[iecBodyType], wallThickness);
        }
    }
}

module powerSupplySideWall(translateWall = true) {
    if (translateWall) {
        translate([wallThickness, (psuModuleLength - powerSupplyLength) / 2, 0]) rotate([0, 0, 90])
            powerSupplySideWallNotTranslated(false);
    } else {
        powerSupplySideWallNotTranslated(false);
    }
}

module powerSupplySideWallNotTranslated(translateWall = true) {
    union() {
        difference() {
            union() {
                rounded_cube_xy([powerSupplyLength, wallThickness, moduleHeight], wallThickness / 2.2);
            }
            powerSupplySideWallTrack(translateWall);
            powerSupplySideWallHoles();
            perpendicularRodAlcove(psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight, nutHoles = true);
        }
    }
}

module powerSupplySideWallHoles() {
    translate([wallThickness, (psuModuleLength - powerSupplyLength) / 2, 0]) rotate([0, 0, 90])union() {
        // one cylinder to find the PSU holes
        translate([19, moduleWidth / 2, 9]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
        // another cylinder to find the PSU holes
        translate([19, moduleWidth / 2, 28]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
        // and another one
        translate([powerSupplyLength - 20.5, moduleWidth, 18.7]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
    }
}

module powerSupplySideWallTrack(translateWall = true) {
    if (translateWall) {
        echo("powerSupplySideWallTrack shall be translated");
        translate([wallThickness, (psuModuleLength - powerSupplyLength) / 2, 0])   rotate([0, 0, 90])
            powerSupplySideWallTrackNotTranslated();
    } else {
        echo("powerSupplySideWallTrack shall NOT be translated");
        powerSupplySideWallTrackNotTranslated();
    }
}

module powerSupplySideWallInsert(translateWall = true) {
    if (translateWall) {
        difference() {
            /*scale([0.95,0.95,0.95,]) */    translate([0, psuModuleLength - (psuModuleLength - powerSupplyLength) / 2,
                0])   rotate([0, 0, 270])
                powerSupplySideWallInsertNotTranslated();
            translate([0, 0, (threadedRodDiameter + rodSurroundingDiameter + surroundingDiameter)]) rotate([- 90, 0, 0])
                threadedRod(psuModuleWidth * moduleWidth, psuModuleLength, moduleHeight);
            powerSupplySideWallInsertHoles();
        }
    } else {
        powerSupplySideWallInsertNotTranslated();
    }
}


module powerSupplySideWallInsertNotTranslated() {
    difference() {
        color("red") scale([0.1, 1, 1]) powerSupplySideWallTrack(false);
        powerSupplySideWallInsertHoles();
    }
}

module powerSupplySideWallInsertHoles() {
    color("black") union() {
        // one cylinder to find the PSU holes
        translate([19, moduleWidth / 2, 9]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
        // another cylinder to find the PSU holes
        translate([19, moduleWidth / 2, 28]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
        // and another one
        translate([psuModuleLength * 0.05, moduleWidth / 2, 18.7]) rotate([0, 0, - 90]) translate([0, - 1.5, 1.5])
            rotate([0, 90, 0])
                cylinder(d = 3, h = moduleWidth * 2, $fn = 100);
    }
}

module powerSupplySideWallTrackNotTranslated() {
    union() {
        // The smallest one, but with more depth
        translate([0, 0, rodSurroundingDiameter + wallThickness - 0.2 * (rodSurroundingDiameter + wallThickness)]) cube(
            [powerSupplyLength, wallThickness + 0.1,
                moduleHeight - 1.8 * (rodSurroundingDiameter + wallThickness)]);
        // The bigger one, that will stay on top
        translate([0, - 0.1, rodSurroundingDiameter]) cube([powerSupplyLength, 0.4 * wallThickness + 0.1, moduleHeight -
                2 *
                (rodSurroundingDiameter)]);
        // The optional one that will host the rod
        translate([0, - wallThickness, rodSurroundingDiameter]) cube([powerSupplyLength, wallThickness, moduleHeight - 2
            * (rodSurroundingDiameter)]);}
}

module moduleThreadedRod() {
    scale([1.1, 1, 1]) translate([0, - (threadedRodDiameter + surroundingDiameter * 2) / 2, (threadedRodDiameter
        +
            surroundingDiameter * 2) / 2]) rotate([90, 0, 90]) threadedRod(psuModuleWidth * moduleWidth,
    moduleLength,
    moduleHeight);
}

module powerSupply() {
    psuLength = psu_length(powerSupplyBase);
    /*translate([psuModuleWidth * moduleWidth - psuLength / 2 - wallThickness, psuModuleLength - powerSupplyWidth + 2 *
        rodSurroundingDiameter
        / 2, 0])*/
    translate([wallThickness, psuModuleLength - (psuModuleLength - powerSupplyLength) / 2, 0]) translate([
            powerSupplyWidth / 2, - powerSupplyLength / 2, basePlateThickness]) rotate([0, 0, 270]) psu(powerSupplyBase)
    ;
    echo("The PSU module length is ", psuModuleLength, " and the powerSupplyLength ", powerSupplyLength);
    /*module psus()
    layout([for (p = psus) psu_width(p)], 10) let(p = psus[$i])
    rotate(atx_psu(p) ? 0 : 90) {
        psu(p);
    //echo("P is ", p);
        psu_screw_positions(p)
        translate_z(3)
        screw_and_washer(psu_screw(p), 8);*/
}

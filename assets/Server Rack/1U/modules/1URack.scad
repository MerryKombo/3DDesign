use <1U.scad>
include <ears.scad>
use <power-module/power-supply.scad>
include <power-module/power-supply-dimensions.scad>
use <power-module/rod-end-pad.scad>
include <fans/sunon-pf40281bx-d060-s99-dimensions.scad>
use <switch-module/8-ports-gigabit-switch.scad>
use <switch-module/8-ports-fast-ethernet-switch.scad>

union() {
    for (a = [0:numberOfUnits - 1]) {
        translate([moduleWidth * a, 0, 0]) oneU();
    }
    ears();
    translate([0, moduleLength + fanEnclosureLength + 2 * dovetailHeight, 0]) powerSupplyModule(iec = true, psu = true,
    blower = true);
    translate([0, moduleLength + fanEnclosureLength + 2 * dovetailHeight, 0]) rodEndPad();
    translate([3 * moduleWidth, moduleLength + fanEnclosureLength + 2 * dovetailHeight, 0])
        eightPortsGigabitSwitchModule();
    translate([4 * moduleWidth, moduleLength + fanEnclosureLength + 2 * dovetailHeight, 0])
        eightPortsFastEthernetSwitchModule();
    //translate([moduleWidth * 5, 0, 0])oneU();
}
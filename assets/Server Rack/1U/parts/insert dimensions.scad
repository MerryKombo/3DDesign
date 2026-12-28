// Sizes of the heat-set inserts we use, in the format of "NopSCADlib/vitamins/inserts.scad": name, length, outside,
// hole, screw, barrel, height of the rings, middle ring, lower ring.
//
// RX-M3x5.7: length, outside and hole as in the data sheet of the ruthex RX series, 2022-08-15
ruthexM3x5_7 = ["RX-M3x5.7", 5.7, 4.6, 4.0, 3, 3.91, 1.6, 4.4, 3.9];
// From the same data sheet: least plastic around the hole, and how much deeper than the insert it has to be
ruthexM3Wall = 1.6;
ruthexExtraDepth = 1;

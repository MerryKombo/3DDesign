// The nut of the rod mount, in a file of its own. BOSL2 has its own cube(), cylinder(), translate()..., which only work
// in files that include BOSL2. Whoever uses this file gets the nut and none of them. Only the nut needs BOSL2.
include <BOSL2/std.scad>
include <BOSL2/threading.scad>

// Example, drawn when this file is opened
leftHandedNut();

module leftHandedNut() threaded_nut(nutwidth = 8 * 1.02, id = 5, h = 4.8, pitch = 1.25, left_handed = true, $slop = 0.2, $fa = 1, $fs = 1);

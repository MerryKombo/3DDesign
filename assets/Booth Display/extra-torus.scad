// torus() of openscad-extra under another name, for the files that also include BOSL2, which has its own torus()
use <openscad-extra/torus.scad>

module extra_torus(r1, r2, angle = 360, endstops = 0, $fn = 50) {
    torus(r1 = r1, r2 = r2, angle = angle, endstops = endstops, $fn = $fn);
}

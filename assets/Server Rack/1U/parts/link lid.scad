// Lids made of links: a border, straight links, and rings around the openings that have to stay free, like a space frame.
// Large lids are cut into parts. Where a link crosses a cut, both parts are half as thick and one M3 screw with a nut
// holds them together. No part needs supports: every second one is printed upside down.
//
//     use <../parts/link lid.scad>
//     lid = [["size", [200, 100]], ["nodes", [[7, 7], [193, 7], [193, 93], [7, 93]]],
//            ["border", [[0, 1], [1, 2], [2, 3], [3, 0]]], ["links", [[0, 2]]], ["cutsX", [100]], ["screws", [[7, 7], [193, 93]]]];
//     linkLidCheck(lid);
//     linkLid(lid);
//
// Values, all in mm. Only the first three are needed:
//   size         [x, y] of the lid, its corner is at the origin
//   nodes        points where links meet
//   border       pairs of nodes, along the middle of the border
//   links        pairs of nodes
//   rings        [[middle, diameter of the opening, nodes with a link to the ring], ...]
//   cutsX, cutsY places of the cuts, from low to high
//   screws       holes for countersunk M3 screws to the case
//   keepFree     [[name, from, to], ...] rectangles where no such screw may be: seams or parts of the case below the lid
//   thickness, linkWidth, borderWidth, rounding, lap, lapPlay, padDiameter, screwPad, screwHole, headDiameter, nutWidth, nutDepth, plate
defaults = [
    ["rings", []], ["links", []], ["cutsX", []], ["cutsY", []], ["screws", []], ["keepFree", []],
    ["thickness", 8], ["linkWidth", 8], ["borderWidth", 13], ["rounding", 12],
    ["lap", 9],          // on each side of a cut
    ["lapPlay", 0.2],    // between the ends of two parts
    ["padDiameter", 17], // around the screw of a joint
    ["screwPad", 0],     // around a screw to the case that is not in the border or in a link
    // Countersunk screws, M3 x 8 in the joints of a lid of 8 mm. Heads and nuts are sunk: nothing sticks out of the lid
    ["screwHole", 3.4], ["headDiameter", 6.6], ["nutWidth", 5.7], ["nutDepth", 2.6],
    ["plate", 290]];     // largest side of a part

// Example, drawn when this file is opened: two parts, one opening. "use" does not draw it
example = [
    ["size", [300, 200]],
    ["nodes", [[7, 7], [160, 7], [293, 7], [293, 193], [160, 193], [7, 193], [232, 100]]],
    ["border", [[0, 1], [1, 2], [2, 3], [3, 4], [4, 5], [5, 0]]],
    ["links", [[1, 6], [6, 4], [2, 6], [6, 3]]],
    ["rings", [[[83, 100], 88, [0, 1, 4, 5]]]],
    ["cutsX", [190]],
    ["screws", [[7, 7], [160, 7], [293, 7], [293, 193], [160, 193], [7, 193]]]];
linkLidCheck(example);
linkLid(example);

names = concat(["size", "nodes", "border"], [for (d = defaults) d[0]]);
function find(list, key) = [for (e = list) if (e[0] == key) e[1]];
function linkLidValue(lid, key) = let (own = find(lid, key)) len(own) > 0 ? own[0] : find(defaults, key)[0];

function ringRadius(lid, ring) = ring[1] / 2 + linkLidValue(lid, "linkWidth") / 2;
// [from, to] of every straight piece. The links to a ring end in the middle of its width
function linkLidSegments(lid) = let (nodes = linkLidValue(lid, "nodes")) concat(
    [for (e = concat(linkLidValue(lid, "border"), linkLidValue(lid, "links"))) [nodes[e[0]], nodes[e[1]]]],
    [for (r = linkLidValue(lid, "rings"), n = r[2]) [r[0] + ringRadius(lid, r) * (nodes[n] - r[0]) / norm(nodes[n] - r[0]), nodes[n]]]);
function crossing(s, axis, cut) = (s[0][axis] - cut) * (s[1][axis] - cut) < 0
    ? [s[0] + (s[1] - s[0]) * (cut - s[0][axis]) / (s[1][axis] - s[0][axis])] : [];
// From a point to a straight piece
function distance(p, s) = let (d = s[1] - s[0], t = min(max((p - s[0]) * d / (d * d), 0), 1)) norm(p - s[0] - t * d);
function cutLists(lid) = [linkLidValue(lid, "cutsX"), linkLidValue(lid, "cutsY")];
// Screws that hold the parts together
function linkLidJoints(lid) = let (segments = linkLidSegments(lid), cuts = cutLists(lid))
    [for (axis = [0, 1], c = cuts[axis], s = segments) each crossing(s, axis, c)];
// How many parts, in x and in y
function linkLidParts(lid) = [for (c = cutLists(lid)) len(c) + 1];
// From and to of a part along one axis, with its laps
function side(lid, axis, i, more) = let (c = cutLists(lid)[axis], size = linkLidValue(lid, "size"))
    [i == 0 ? 0 : c[i - 1] - more, i == len(c) ? size[axis] : c[i] + more];
function linkLidPartSize(lid, i, j) = let (lap = linkLidValue(lid, "lap"), x = side(lid, 0, i, lap), y = side(lid, 1, j, lap)) [x[1] - x[0], y[1] - y[0]];

// Stops with an error if the lid cannot be built. It does not see whether the links of a part hang together: a part whose
// links only touch the other parts falls into pieces. Look at every part before you print it
module linkLidCheck(lid) {
    for (e = lid) assert(len(find([for (n = names) [n, 1]], e[0])) > 0, str("The lid has no value with this name: ", e[0]));
    for (n = ["size", "nodes", "border"]) assert(len(find(lid, n)) == 1, str("The lid needs this value once: ", n));
    for (e = concat(linkLidValue(lid, "border"), linkLidValue(lid, "links")))
        assert(len(e) == 2 && e[0] != e[1], str("Each link needs two different nodes: ", e));
    lastNode = len(linkLidValue(lid, "nodes")) - 1;
    for (list = concat(linkLidValue(lid, "border"), linkLidValue(lid, "links"), [for (r = linkLidValue(lid, "rings")) r[2]]), n = list)
        assert(is_num(n) && n >= 0 && n <= lastNode && n == floor(n), str("There is no node with this number: ", n));
    size = linkLidValue(lid, "size");
    thickness = linkLidValue(lid, "thickness");
    lap = linkLidValue(lid, "lap");
    pad = linkLidValue(lid, "padDiameter");
    head = linkLidValue(lid, "headDiameter");
    hole = linkLidValue(lid, "screwHole");
    caseScrews = linkLidValue(lid, "screws");
    rings = linkLidValue(lid, "rings");
    cuts = cutLists(lid);
    joints = linkLidJoints(lid);
    screws = concat(joints, caseScrews);
    linkWidth = linkLidValue(lid, "linkWidth");
    borderWidth = linkLidValue(lid, "borderWidth");
    lapPlay = linkLidValue(lid, "lapPlay");
    screwPad = linkLidValue(lid, "screwPad");
    for (n = ["thickness", "linkWidth", "borderWidth", "screwHole", "nutDepth", "plate"]) assert(linkLidValue(lid, n) > 0, str("This value has to be larger than 0: ", n));
    for (n = ["rounding", "lapPlay", "screwPad"]) assert(linkLidValue(lid, n) >= 0, str("This value cannot be negative: ", n));
    nut = linkLidValue(lid, "nutWidth");
    assert(head > hole && nut > hole + 1, "The heads or the nuts fall through the holes");
    aroundScrew = max(head, nut / cos(30)) / 2 + 1.5;
    assert(len(joints) == 0 || min(lap, pad / 2) >= aroundScrew, "A joint is too small for its screw: lap or padDiameter");
    assert(borderWidth >= 2 * aroundScrew, "The border is too narrow for the screws");
    assert(screwPad == 0 || screwPad >= head + 3, "The pads around the screws to the case are too small for the heads");
    assert(len(joints) == 0 || thickness / 2 - linkLidValue(lid, "nutDepth") >= 1.2 && thickness / 2 >= (head - hole) / 2 + 1.5, "A joint is too thin for the nut or for the head");
    assert(len(caseScrews) == 0 || thickness >= (head - hole) / 2 + 1.5, "The lid is too thin for the heads of the screws to the case");
    for (n = linkLidValue(lid, "nodes")) assert(n.x >= 0 && n.y >= 0 && n.x <= size.x && n.y <= size.y, str("A node is outside the lid: ", n));
    for (i = [0:1:len(screws) - 1], j = [i + 1:1:len(screws) - 1])
        assert(norm(screws[i] - screws[j]) >= 11, str("Two screws are too close: ", screws[i], screws[j]));
    for (axis = [0, 1], i = [0:1:len(cuts[axis]) - 1]) {
        c = cuts[axis][i];
        // At least 5 mm of each part keep the full thickness
        assert(c - (i == 0 ? 0 : cuts[axis][i - 1] + lap + lapPlay) >= lap + lapPlay + 5 && c <= size[axis] - lap - lapPlay - 5, str("A cut is too close to an edge or to another cut: ", c));
        for (r = rings) assert(abs(r[0][axis] - c) > r[1] / 2 + linkLidValue(lid, "linkWidth") + lap, str("A ring is cut: ", r[0]));
        for (s = caseScrews) assert(abs(s[axis] - c) > lap + max(4, screwPad / 2), str("A screw to the case is in a joint: ", s));
        for (j = joints) assert(abs(j[axis] - c) < 0.001 || abs(j[axis] - c) > lap + pad / 2, str("A joint is on two cuts: ", j));
    }
    // Where two cuts cross, the laps of four parts lie above each other: nothing of the lid may be there
    for (x = cuts[0], y = cuts[1]) {
        assert(min(x, y, size.x - x, size.y - y) >= borderWidth + lap, str("Two cuts cross in the border: ", [x, y]));
        for (s = linkLidSegments(lid)) assert(distance([x, y], s) >= lap * sqrt(2) + linkWidth / 2, str("A link is too close to the place where two cuts cross: ", s));
    }
    for (r = rings) assert(len(r[2]) >= 2, str("A ring needs two links or more: ", r[0]));
    for (r = rings) assert(min(r[0].x, r[0].y, size.x - r[0].x, size.y - r[0].y) >= r[1] / 2 + linkWidth, str("A ring reaches over the edge of the lid: ", r[0]));
    for (r = rings, s = linkLidSegments(lid))
        assert(distance(r[0], s) >= (r[1] + linkWidth) / 2 - 0.01, str("A link runs through the opening of a ring: ", s));
    for (i = [0:1:len(rings) - 1], j = [i + 1:1:len(rings) - 1])
        assert(norm(rings[i][0] - rings[j][0]) >= (rings[i][1] + rings[j][1]) / 2 + linkWidth, str("Two rings are too close: ", rings[i][0], rings[j][0]));
    for (j = joints, r = rings) assert(norm(j - r[0]) >= r[1] / 2 + 7, str("A screw is in a ring: ", j));
    for (s = caseScrews) {
        assert(min(s.x, s.y, size.x - s.x, size.y - s.y) >= head / 2 + 1.5, str("A screw to the case is too close to the edge: ", s));
        for (k = linkLidValue(lid, "keepFree")) assert(s.x <= k[1].x || s.x >= k[2].x || s.y <= k[1].y || s.y >= k[2].y,
            str("A screw to the case is ", k[0], ": ", s));
        // In the border, in the middle of a link, or on a pad that overlaps a link by 1.5 mm or more
        assert(min(s.x, s.y, size.x - s.x, size.y - s.y) + head / 2 <= borderWidth
            || min([for (l = linkLidSegments(lid)) distance(s, l)]) <= (screwPad > 0 ? (linkWidth + screwPad) / 2 - 1.5 : (linkWidth - head) / 2),
            str("Nothing of the lid holds this screw to the case, see screwPad: ", s));
        for (r = rings) assert(norm(s - r[0]) >= r[1] / 2 + head / 2 + 1.5, str("A screw to the case is in a ring: ", s));
    }
    // A link that ends in the lap of a cut would leave a loose piece on the other part
    for (s = linkLidSegments(lid), p = s, axis = [0, 1], c = cuts[axis])
        assert(abs(p[axis] - c) >= lap + linkWidth / 2, str("A link ends too close to a cut: ", p));
    for (j = joints) assert(min(j.x, j.y, size.x - j.x, size.y - j.y) >= head / 2 + 1.5, str("A joint is too close to the edge: ", j));
    for (axis = [0, 1], c = cuts[axis]) {
        assert(min(c, size[axis] - c) >= borderWidth + lap + lapPlay, str("The lap of a cut reaches into the border: ", c));
        across = [for (j = joints) if (abs(j[axis] - c) < 0.001) j[1 - axis]];
        assert(min(across) < borderWidth && max(across) > size[1 - axis] - borderWidth, str("The border has no joint at the cut ", c, ": one of its pairs of nodes is missing"));
    }
    parts = linkLidParts(lid);
    for (axis = [0, 1], c = cuts[axis], k = [0:1:parts[1 - axis] - 1]) {
        along = side(lid, 1 - axis, k, 0);
        assert(len([for (j = joints) if (abs(j[axis] - c) < 0.001 && j[1 - axis] > along[0] && j[1 - axis] < along[1]) j]) >= 2,
            str("Two parts are held together by less than two screws, at the cut ", c));
    }
    for (i = [0:parts.x - 1], j = [0:parts.y - 1]) assert(max(linkLidPartSize(lid, i, j)) <= linkLidValue(lid, "plate"),
        str("A part is too large for the printer: ", linkLidPartSize(lid, i, j)));
}

// All parts in their places, or moved apart
module linkLid(lid, gap = 0, colors = ["#D9822B", "#E8B04A"]) {
    parts = linkLidParts(lid);
    for (i = [0:parts.x - 1], j = [0:parts.y - 1]) color(colors[(i + j) % 2]) translate([i * gap, j * gap, 0]) linkLidPart(lid, i, j);
}

// One part as it is printed
module linkLidPrint(lid, i, j) {
    if ((i + j) % 2 == 0) linkLidPart(lid, i, j);
    else translate([0, linkLidValue(lid, "size").y, linkLidValue(lid, "thickness")]) rotate([180, 0, 0]) linkLidPart(lid, i, j);
}

// Part i from the left, j from the front, in its place. Every second part has the lower half of its joints
module linkLidPart(lid, i, j) {
    thickness = linkLidValue(lid, "thickness");
    half = thickness / 2;
    lap = linkLidValue(lid, "lap");
    hole = linkLidValue(lid, "screwHole");
    head = linkLidValue(lid, "headDiameter");
    sink = (head - hole) / 2;
    nutDepth = linkLidValue(lid, "nutDepth");
    joints = linkLidJoints(lid);
    difference() {
        union() {
            linear_extrude(thickness) intersection() { outline(lid); area(lid, i, j, - lap - linkLidValue(lid, "lapPlay")); }
            translate([0, 0, (i + j) % 2 == 0 ? 0 : half]) linear_extrude(half) intersection() { outline(lid); area(lid, i, j, lap); }
        }
        for (s = concat(joints, linkLidValue(lid, "screws"))) translate([s.x, s.y, 0]) {
            translate([0, 0, - 1]) cylinder(d = hole, h = thickness + 2, $fn = 30);
            translate([0, 0, thickness - sink]) cylinder(d1 = hole, d2 = head + 0.02, h = sink + 0.01, $fn = 40);
        }
        for (s = joints) translate([s.x, s.y, - 1]) cylinder(d = linkLidValue(lid, "nutWidth") / cos(30), h = nutDepth + 1, $fn = 6);
    }
}

// The area of a part, larger by this much at the cuts
module area(lid, i, j, more) {
    x = side(lid, 0, i, more);
    y = side(lid, 1, j, more);
    translate([x[0], y[0]]) square([x[1] - x[0], y[1] - y[0]]);
}

// The whole lid in 2D. The corners between links are filled with arcs
module outline(lid) {
    size = linkLidValue(lid, "size");
    border = linkLidValue(lid, "borderWidth");
    linkWidth = linkLidValue(lid, "linkWidth");
    rounding = linkLidValue(lid, "rounding");
    rings = linkLidValue(lid, "rings");
    intersection() {
        square(size);
        difference() {
            offset(r = - rounding, $fn = 60) offset(r = rounding, $fn = 60) {
                difference() {
                    square(size);
                    translate([border, border]) square(size - 2 * [border, border]);
                }
                for (s = linkLidSegments(lid)) hull() for (p = s) translate(p) circle(d = linkWidth, $fn = 24);
                for (p = linkLidJoints(lid)) translate(p) circle(d = linkLidValue(lid, "padDiameter"), $fn = 48);
                if (linkLidValue(lid, "screwPad") > 0) for (p = linkLidValue(lid, "screws")) translate(p) circle(d = linkLidValue(lid, "screwPad"), $fn = 48);
                for (r = rings) translate(r[0]) circle(d = r[1] + 2 * linkWidth, $fn = 90);
            }
            for (r = rings) translate(r[0]) circle(d = r[1], $fn = 90);
            // Where two cuts cross, the laps of four parts would collide
            for (x = linkLidValue(lid, "cutsX"), y = linkLidValue(lid, "cutsY")) translate([x, y]) square(2 * (linkLidValue(lid, "lap") + linkLidValue(lid, "lapPlay")), center = true);
        }
    }
}

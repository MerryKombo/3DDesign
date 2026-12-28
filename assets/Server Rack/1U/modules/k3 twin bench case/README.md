# 2U case for two K3 boards

![The parts in the case, without the lid](inside.png)

A 19 inch case for the [bench with two Banana Pi BPI-SM10](../k3%20twin%20bench%20study/README.md): four printed parts on one metal sheet, closed by a [lid of links](../k3%20twin%20bench%20lid/README.md). Model: [`k3 twin bench case.scad`](../k3%20twin%20bench%20case.scad).

**A draft, not to print yet.** Nothing is measured on real parts and nothing was printed. The model only exports the parts after `measured` is set to `true`.

**The closed cover over the mains terminals is missing.** The picture of the study shows only its shape. Do not wire anything without it, and read [the rules for the mains](../k3%20twin%20bench%20study/README.md#mains-voltage) first.

## The parts

![The four parts and the metal sheet, moved apart](apart.png)

| Part | Size |
| --- | --- |
| Front left, front right | 221 x 227 mm (with its keys) and 263 x 227 mm, 86 mm high |
| Rear left, rear right | 153 x 134 mm and 287 x 134 mm, 78 mm high |
| Metal sheet | 438 x 354 x 2 mm, aluminium, about 835 g |

- The longest part needs a plate of 300 mm. A wide brim does not fit beside it.
- All parts stand on their floor. The upper edges of the openings are bridges, up to 54 mm long.

## How it holds together

- **The sheet lies under the whole floor** and joins the four parts. 23 countersunk M3 screws from below go through the sheet and the floor, three of them behind the power supply. The drawing of the sheet only has the 3.4 mm holes, so the countersinks have to be made in the metal. The screws of the DUTLinks, of the Raspberry Pi and of the current sensors go through it too.
- **Between front left and front right:** ribs with keys and seven M4 bolts, as in the [test piece](../k3%20twin%20bench%20seam%20test/README.md). Print that one first.
- **Between rear left and rear right:** ribs with five countersunk M4 bolts. The ribs start 19 mm behind the front parts, so the cables along the DUTLinks can pass.
- **Between front and rear:** two M4 bolts at each side wall. The sheet does the rest.
- **The power supply stands on the sheet**, in a window of the floor, held by four countersunk M3 x 5 screws from below. They go 3 mm into the supply. **A longer screw can touch live parts inside:** check the allowed depth on the label or in the data sheet of the real supply.
- **The sheet must be connected to the earth pin of the inlet.** The hole for this is in the room of the mains. Use an M4 stud that is pressed into the sheet and flush below. The sheet is the outside of the case, so the head of a normal bolt could be loosened from below while the cover is closed.
- **The ears have three holes on each side.** The lowest one of a 2U panel is missing, because the sheet leaves too little plastic below it.

## Order of assembly

1. Slide the 20 nuts for the lid into the walls.
2. Bolt the four parts together. Once the boards and the cover are in place, a tool no longer reaches the bolts of the front and rear ribs.
3. Screw the sheet on from below.
4. Then the boards, the power supply and the inlet. The current sensors have two M2.5 screws each, on the side of their terminals; the other side lies on a rest.

## Check on the real parts before printing

- The holes of the DUTLink, of the Raspberry Pi, of the current sensors (from [the board file](https://github.com/adafruit/Adafruit-INA260-PCB)) and of the power supply (four M3 threads).
- The opening for the inlet, now upright, and its two screws.
- The room for the plugs at the front, between the bars.

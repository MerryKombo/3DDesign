# 2U case for two K3 boards

![The parts in the case, without the lid](inside.png)

A 19 inch case for the [bench with two Banana Pi BPI-SM10](../k3%20twin%20bench%20study/README.md): four printed parts on one metal sheet, closed by a [lid of links](../k3%20twin%20bench%20lid/README.md). Model: [`k3 twin bench case.scad`](../k3%20twin%20bench%20case.scad).

**A draft, not to print yet.** Nothing is measured on real parts and nothing was printed. The model only exports the parts after `measured` and `mainsAtRear` are set to `true` in the [study model](../k3%20twin%20bench%20study.scad).

**This case carries mains voltage.** Read [Mains voltage](#mains-voltage) before you wire anything.

## The parts

![The four parts and the metal sheet, moved apart](apart.png)

| Part | Size |
| --- | --- |
| Front left, front right | 221 x 227 mm (with its keys) and 263 x 227 mm, 86 mm high |
| Rear left, rear right | 153 x 134 mm and 287 x 134 mm, 78 mm high |
| Mains cover | 94 x 67 mm, 74 mm high, printed upside down |
| Metal sheet | 438 x 354 x 2 mm, aluminium, about 700 g with its openings |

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

## The open bottom

![The case from below](below.png)

Triangular openings go through the sheet and the printed floor, only within the outlines of the two DUTLinks and of the Raspberry Pi: about 260 cm2, a sixth of the bottom. **The bottom stays closed below the power supply, its terminals and the inlet**, with 15 mm more around them. The model stops with an error if an opening gets there. It is closed below the current sensors and below all ways of the cables too, so that a loose 5 V or 12 V wire does not meet the edge of the earthed sheet.

- **Leave air below the case:** feet, or a gap to what is below. On a flat shelf the openings do nothing. How much cooler the boards get is not known.
- **An open bottom does not stop flames or hot plastic that drips from a burning board or wire.** On or above wood, as in a LACK table, put a metal plate below the case with an air gap between them, or set `openBottom = false`.
- The openings of the sheet are 0.5 mm larger on each side than those of the floor, so a wire touches plastic first. Take the burrs off the metal all the same, and tie the cables so that none gets below a board.
- Let the shop that cuts the sheet make the openings too, from `part = "sheet drawing"`, exported as DXF. For a closed bottom, set `openBottom = false`.

Bending of the sheet alone, calculated as a thin plate (aluminium, 70000 N/mm2) that is held at its edge, not measured. The printed floor comes on top of this, and is not counted because it is cut into four parts:

| Load | Closed sheet | With openings |
| --- | --- | --- |
| 10 N (about 1 kg) in the middle | 0.33 mm | 0.54 mm |
| 1 kg on each of the two boards | 0.26 mm | 0.42 mm |

Metal rods are not needed for this. An M5 rod from front to rear in the middle would take the 0.54 mm down to 0.47 mm at best, a smooth steel rod of 8 mm to 0.16 mm.

## Order of assembly

**The mains cord stays out until somebody who knows mains wiring has checked the case, with the cover closed.**

1. Melt the 10 M3 heat-set inserts for the lid into the blocks at the walls, from above, with a soldering iron: ruthex RX-M3x5.7, sizes in [`insert dimensions.scad`](../../parts/insert%20dimensions.scad). They must be level with the top of the block or a little lower, or the lid does not lie flat. Let them cool, put an M3 screw into each one and pull: an insert that comes out would let go of the lid.
2. Bolt the four parts together. Once the boards and the cover are in place, a tool no longer reaches the bolts of the front and rear ribs.
3. Screw the sheet on from below.
4. Set the voltage switch of the power supply to 230 V, it may not be reachable later. **On 115 V, the mains here can destroy it.** Then fix the boards, and the power supply with its metal M3 x 5 screws, no longer ones. Fix the inlet with nylon screws and nylon nuts, a drop of glue on each nut. Replace the fuse that came with it: often it is 10 A. The current sensors have two M2.5 screws each, on the side of their terminals; the other side lies on a rest.
5. Draw two lines on the sheet, where the walls of the mains cover come down: the front one 53 to 55 mm from the rear edge of the sheet, the left one 159 to 161 mm from its left edge, seen from the front. The model prints both (`Lines on the sheet`): use those if you changed a size. **No wire may lie across these lines.**
6. Connect the mains and earth wires, with insulated spade terminals on the inlet and fork or ring terminals on the power supply, so that no loose strand sticks out. Lead the live and neutral wires through a nylon P-clip, on the M3 stud between the inlet and the terminals, and tie them together just before the terminals. The nut of the clip is nylon.
7. Have the earth measured now, while everything can be reached.
8. Lower the mains cover. It must go down by its own weight: if it stops, look for a wire below its walls, then for a side of the power supply that it touches. **Do not force it, and do not file it.** Then fix its three screws.
9. Connect the 5 V and 12 V wires to the terminals 4 to 7 only, with their fuses, but not to the boards yet: see [First switch-on](#first-switch-on).
10. Last, the [lid](../k3%20twin%20bench%20lid/README.md). Join its four parts on the table, not over the boards: the 17 nuts go in from below, each with a drop of glue. When the glue is dry, lay the lid on the case in one piece and screw it on.

## Mains voltage

![With the mains cover](cover.png)

- **The cover closes the mains side only:** the contacts of the inlet and the terminals L, N and earth. Its front goes down between the terminals 3 and 4 of the power supply. The 5 V and 12 V side stays open, so the fuses there can be changed without opening the mains side. Pull the mains cord anyway.
- **It opens only with a tool.** Two countersunk M3 x 10 screws come from below through the sheet, their nuts sit on the feet in front of the cover. One M3 x 12 screw goes through the rear wall into a nylon nut in the cover. Slide this nut in first, a drop of glue keeps it there.
- **Nylon screws** for the rear wall and for the inlet: they can be touched from outside, end in the room of the live terminals, and nothing earths them. Their nuts are nylon too, and glued: a metal nut that comes loose there would lie between the live terminals.
- **Gaps.** In the model, the widest way in is about 2.3 mm once the power supply is measured, at the terminals, and 3.3 mm before. The height of the terminal block is a guess: compare it with the real one, the cover has to end just above it.
- **Earth.** One wire from the inlet and one from terminal 3 of the power supply, with ring terminals on the stud of the sheet, a toothed washer and a nut.
- **The clip of the mains wires** sits on a second pressed stud, M3, flush below, with a nylon nut. A normal screw could be undone from below, and its nut would fall between the live terminals. The model has both stud holes as a guess: take them from the data sheet of the studs.
- **Voltage switch.** The RD-125A has one for 115 V and 230 V. Look at it once more before the cover goes on.
- **Wires, fuse and filament:** see [the case for one board](../k3%20bench%20case/README.md#mains-voltage), but with the T3.15A fuse of [the study](../k3%20twin%20bench%20study/README.md#is-the-rd-125a-strong-enough). PLA gets soft near a warm power supply.
- **Somebody who knows mains wiring must check it before the first use:** earth resistance from the inlet to the sheet and to the power supply, then insulation.

## First switch-on

Only after the check of the mains wiring, and with the mains cover closed. Pull the mains cord before you connect or disconnect anything. Whenever the mains cover was off, have the mains wiring checked again before the cord goes in.

**Where to measure.** Cut each 5 V and 12 V wire behind its fuse, and each return wire outside the mains cover, and join it with an insulated lever connector that has a hole for a probe, six in all. Fix them away from the boards and the metal. They are not drawn in the model. They stay in place, so you can measure under load without touching a plug, and no bare wire end lies in the case: a 12 V end that touches a board can destroy it.

### The supply alone

The datasheet recommends more than 15 % of the rated current, about 1.2 A, on the 5 V output, to meet its tolerances. With less, a good supply can look faulty. It measures the change with the load from 20 % on, so the 12 V output gets that much here. The 5 V output gets a little more than the recommended minimum, because the boards of this case are a small load too. So put a resistor on each output for this test, with all boards disconnected:

| Output | Resistor | Heat, up to | Rated for | Good |
| --- | --- | --- | --- | --- |
| 5 V, in the connector of the Raspberry Pi | 3.3 ohm | 10 W | 20 W or more | 4.75 to 5.25 V |
| 12 V, in the connector of one DUTLink | 6.8 ohm | 25 W | 50 W or more | 11.2 to 12.8 V |

**The resistors get hot enough to burn skin and melt the case.** Lay them outside the case, on something that does not burn, and only switch on for a minute or two.

- **Only the 5 V is outside:** the supply has a screw to adjust it, from 4.75 to 5.5 V, and a used one can be set wrong. It is probably near the mains terminals, so this is for the person who checked the mains wiring: cord out, turn a little, cover closed, cord in, measure. It may change the 12 V too.
- **The 12 V is outside:** do not use this supply for this case. It may still be good with a larger load on 5 V.

### With the boards

Pull the cord and take both resistors off. The Raspberry Pi alone may be too small a load on 5 V, and nobody has measured it here. With a board connected, the 5 V must be between 4.75 and 5.25 V, for the Raspberry Pi, and the 12 V between 11.2 and 14 V. The upper limit is wider here because little or no load on 12 V can raise it. The 14 V are a margin chosen here. With no board connected, only the upper limits count: a lower voltage is normal without load. The makers name 5 to 25 V for the [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) and 12 V or 19 V for the [K3](https://docs.banana-pi.org/en/BPI-SM10/BananaPi_BPI-SM10).

1. With all wires joined and no board connected: voltage and polarity **at the plug of every line**, for the Raspberry Pi and both DUTLinks. The test above did not check them all, and swapped wires destroy a board. Keep the plugs apart, and do not let the probe bridge two contacts.
2. With only the Raspberry Pi, idle: 5 V, 12 V, and the current on the 5 V side. The current sensors can read it, or an ammeter in the 5 V wire.
3. With the DUTLinks, one after the other, and no K3: switch on the output of the DUTLink, then voltage and polarity at the plug for its K3. Swapped wires here destroy the K3.
4. With the first K3, idle and then at full load: 5 V and 12 V. **The second one stays off.**
5. With both, idle and then at full load: 5 V and 12 V.

**If a voltage is outside, pull the cord and connect nothing more.** Connect the 3.3 ohm resistor to the 5 V output for good, and start again at step 1 of this list. It gets its own pair of wires from the terminals and its own 2 A fuse beside them, not the wire of the Raspberry Pi: together they can take more than the 3 A of that fuse. It needs a place with air, away from the plastic: that place is not drawn. If a voltage is still outside with it, stop. Two separate supplies would need another case.

## Check on the real parts before printing

- The holes of the DUTLink, of the Raspberry Pi, of the current sensors (from [the board file](https://github.com/adafruit/Adafruit-INA260-PCB)) and of the power supply (four M3 threads).
- **On which side of the power supply L and N are.** The model has them beside the rear wall, from a photo. On the other side, they would be outside the mains cover, and no other size corrects this: do not print the case then. The model exports no part before you confirm the side with `mainsAtRear = true`.
- For the mains cover: length, width and height of the power supply (`psu`), the edge of its metal lid (`lidEdge`, 16 mm from the terminal end), the top and the length of its terminal block (`terminalsTop`, 22 mm, a guess, and `terminalsLength`, 18 mm) and the middle of the gap between the terminals 3 and 4 (`terminalsGap`, 41.3 mm from the side of terminal 1). The front wall of the cover goes down in this gap. Correct them in the [study model](../k3%20twin%20bench%20study.scad).
- The mounting holes of the K3, 86 x 58 mm apart, with the flat `bananapi_bpi_sm10_dimensions_verifier()` plate.
- For the lid, whose rings follow these three: the hole of the DUTLink where its first spacer stands (`dutlinkK3Hole`, in the study model), the first mounting hole of the K3, 4 mm from the edge beside the DC jack and 17 mm from the edge with the ports (`holesOffset`, in the [board file](../../boards/bananapi%20bpi-sm10%20dimensions.scad)), and the middle of its fan, 48.4 mm from the edge beside the DC jack and 58.7 mm from the edge with the ports (`fanOnK3`, in the [lid model](../k3%20twin%20bench%20lid.scad)).
- The opening for the inlet, now upright, and its two screws.
- The room for the plugs at the front, between the bars.

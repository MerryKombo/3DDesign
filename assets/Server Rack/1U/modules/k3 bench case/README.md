# 2U case for the K3 bench

![The case](closed.png)

A 19 inch case for one Banana Pi BPI-SM10 (SpacemiT K3) on a [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) board, a Raspberry Pi 3B+, a Mean Well RD-65A and one mains inlet. Model: [`k3 bench case.scad`](../k3%20bench%20case.scad), set `part` at the top. The study behind it: [`k3 bench study`](../k3%20bench%20study/README.md).

**Not ready to print.** Nothing is measured on the real parts, and no part was printed. As long as `measured = false`, the model stops with an error if you ask for a part to print or cut.

The power supply is on the right, seen from the front, with its terminals to the rear. From the photo of the datasheet, L and N are then beside the right wall, and the 5 V and 12 V terminals beside the boards. **Check this on the label of your supply first:** on the wrong side, the cover puts the mains with the 5 V and 12 V wires.

## Is the RD-65A strong enough?

Probably. It is rated for 3 A at 12 V, 36 W. Measured at the wall on the K3 kit with its own 12 V adapter, so with the losses of the adapter (2026-12-28, one reading every 5 s):

| Load | Median | Highest |
|---|---|---|
| Xen and four small virtual machines | 10.4 W | 12.3 W |
| The same, 8 cores at 100 % and SSD reads at 670 MB/s, 5 minutes | 18.0 W | 18.6 W |

18.6 W is 1.6 A at 12 V at most. Not measured: AI cores, GPU, SSD writes, USB devices and short peaks. Banana Pi asks for a [12 V / 5 A supply](https://docs.banana-pi.org/en/BPI-SM10/GettingStarted_BPI-SM10), and its "18 to 35 W" is for the [core board](https://docs.banana-pi.org/en/BPI-SM10/BananaPi_BPI-SM10) alone. Measure again with what you want to run.

There is a second limit: the 12 V of the K3 goes through two switches on the DUTLink, about 4.6 A together at best ([study](../k3%20bench%20study/README.md)).

If 3 A is not enough, the Mean Well RD-85A (4 A) and RD-125A (7.7 A) are as wide and as high, but 30 and 70 mm longer. The case has to be drawn again for them.

## Mains voltage

The inlet and three terminals of the power supply carry mains voltage. These points are not optional:

- **Metal plate.** It lies under the power supply and the inlet, and is connected to the earth pin of the inlet. Do not use the printed parts without it.
- **Earth.** The M4 bolt clamps the ring terminals on bare metal: its head is against the plate, in a pocket that is closed to the outside. A first nut with a toothed washer fixes the bolt on the plate before the plate goes into the case. The ring terminals come on top of it, then a second toothed washer and a second nut. One wire goes to the earth pin of the inlet, one to terminal 3 of the power supply.
- **Cover.** It closes the room of the live terminals, and has a wall between them and the 5 V and 12 V terminals, down to the terminal block. Three screws hold it, so it opens only with a tool. A drop of glue keeps the nuts in their slots.
- **Gaps.** The size of the power supply varies by 1 mm, so the cover in the model leaves 2 mm around it: too much beside live terminals. Measure the supply, put the sizes in the model and set `measured = true`: the gaps become 1 mm. The plays of the screws and of the cover add up to 0.8 mm, so a smaller gap could stop the cover. Do not print or cut any part before that: the holes of the metal plate and the places of the boards follow the same sizes. Use ferrules, fork or ring terminals on every wire, so that no loose strand can go through.
- **Nylon screws.** The screws of the cover, of the inlet and the two rear ones of the plate can be touched from outside and end in the room of the live terminals. They are nylon because nothing earths them.
- **Wires.** Insulated spade terminals on the inlet, fork or ring terminals on the power supply, 0.75 mm² or more.
- **Fuse.** Not the one that comes with the inlet, often 10 A. The datasheet names no fuse: it gives 1.2 A at 230 V, and 50 A for a moment at switch-on. A time-delay fuse of 2.5 A (T2.5A, 250 V) is an estimate from these figures, to be confirmed in the check below.
- **Material.** A flame-retardant filament (UL 94 V-0) for the cover and the right half. PLA gets soft near a warm power supply.
- **Fuses for 5 V and 12 V.** One of 3 A in the 5 V wire to the Raspberry Pi and one of 4 A in the 12 V wire to the DUTLink, just outside the cover. The supply can give up to 8 A on 5 V, too much for a thin cable. These are first estimates too, to be confirmed in the check below. They are not drawn in the model.
- **Check.** Somebody who knows mains wiring must check it before the first use: earth resistance from the inlet to the plate and to the case of the power supply, then insulation.

![The room of the terminals, seen from below](cover.png)

## Parts

| Part | Quantity |
|---|---|
| `left` and `right`, printed, 241 x 255 x 88 mm each | 1 each |
| `cover`, printed, 107 x 111 x 71 mm | 1 |
| Metal plate, 106.6 x 226 x 2 mm, holes from `plate drawing` | 1 |
| Mean Well RD-65A | 1 |
| IEC C14 inlet with fuse and switch, screws 40 mm apart | 1 |
| M3 x 5 screws, power supply on the plate | 2 |
| M4 x 16 button head screw, 2 nuts, 2 toothed washers, earth | 1 set |
| M3 x 10 countersunk screws and nuts, front of the plate | 2 |
| M3 x 10 nylon countersunk screws and nuts, rear of the plate | 2 |
| Nylon P-clip, mains wires, under the rear nut of the plate beside the right wall | 1 |
| M3 x 12 nylon screws and nuts, cover | 3 |
| M3 x 12 nylon countersunk screws and nuts, inlet | 2 |
| M3 x 10 screws and nuts, DUTLink | 4 |
| M2.5 x 8 screws and nuts, Raspberry Pi | 4 |
| M2.5 spacers, 25 mm, with screws, K3 on the DUTLink | 4 |
| M4 x 16 screws and nuts, seam of the two halves | 6 |
| M5 threaded rod, 438 mm, and 2 nuts (inside the walls: a rack leaves 5 mm per side) | 1 |
| [Lid](../k3%20bench%20lid/README.md), printed in two parts, with 7 M3 x 16 countersunk screws, and 5 M3 x 8 with nuts | 1 |
| M3 heat-set insert, ruthex RX-M3x5.7 (sizes in [`insert dimensions.scad`](../../parts/insert%20dimensions.scad)), for the lid | 7 |
| Fuse T2.5A, 250 V, for the inlet (estimate, see above) | 1 |
| Fuses with insulated holders, 3 A for the 5 V, 1 A for the spare 5 V pair, 4 A for the 12 V (estimates, see above) | 1 each |
| Insulated lever connectors with a hole for a probe, see [First switch-on](#first-switch-on) | 6 |
| Cable ties, 2.5 mm, for the 5 V and 12 V cables | 2 |

The two M3 x 5 screws go 3 mm into the power supply. A longer screw can touch its live parts.

## Order of assembly

Without mains, of course: the cord stays out until the check above is done.

1. Before anything else is in the case, melt the seven inserts for the lid into the blocks at the walls, from above, with a soldering iron. They must be level with the top of the block or a little lower, or the lid does not lie flat. Let them cool, put an M3 screw into each one and pull: an insert that comes out would let go of the lid.
2. Lay the plate as it will lie in the case, and look at it from the front of the case: the hole of the earth bolt is at the rear right, and the terminals of the power supply will face the rear, away from you. **Left and right are always seen from there.** Draw two lines on the plate, where the inner walls of the cover come down: one 43 mm from the right edge, from the power supply to 45 mm before the rear edge, and one from there to the left edge, 45 mm from the rear edge. **No wire may lie across these lines.** The model prints both distances (`Lines on the metal plate`): use those if you changed a size. The mains wires stay on the right and behind them, the 5 V and 12 V wires on the other side.
3. Fix the power supply and the earth bolt on the plate, then the plate in the right half, while the left half is still off. The blocks for the lid are in the way if you lower it straight: hold it 15 mm further to the left and 15 mm further to the front, lower it below the blocks to about 8 mm above the floor, move it to the rear, then to the right, and lay it down.
4. Mount the inlet with the fuse of the parts list, not the one it came with. Lead its live and neutral wires to the right wall, through the P-clip, then forward to the terminals 1 and 2.
5. Earth: one wire from the earth pin of the inlet to the bolt, a second one from the bolt to terminal 3. Fit the second washer and nut, and tighten them while you hold the first nut.
6. Tie the mains wires together just before the terminals, and measure the earth resistance (see "Check" above), now that everything can be reached.
7. Connect the 5 V and 12 V wires to the terminals 4 to 7 only, not to the boards. Put two cable ties in the slots of the cover, still open, and pass the free ends of the wires through its hole. Their fuses come just outside the cover. Add a spare pair of 5 V wires with a fuse of 1 A, for a load that may be needed later: the cover then stays closed. Its ends go into lever connectors.
8. Slide the three nuts into the cover and lower it. It must go down by its own weight: if it stops, look for a wire below its walls, then for a side of the power supply that it touches. Do not force it, and do not file it. Fix its three screws.
9. Tighten the two cable ties around the wires.
10. Bolt the two halves together and mount the boards. Connect them one after the other, see [First switch-on](#first-switch-on).
11. Join the two parts of the lid on the table, not over the boards: the five nuts go in from below, each with a drop of glue. When the glue is dry, lay the lid into the case in one piece and screw it on.

## First switch-on

Only after the check of the mains wiring, and with the mains cover closed. Pull the mains cord before you connect or disconnect anything. Whenever the mains cover was off, have the mains wiring checked again before the cord goes in.

**Where to measure.** Cut each 5 V and 12 V wire behind its fuse, and each return wire outside the mains cover, and join it with an insulated lever connector that has a hole for a probe, four in all, and two more for the spare pair. Fix them away from the boards and the metal. They are not drawn in the model. They stay in place, so you can measure under load without touching a plug, and no bare wire end lies in the case: a 12 V end that touches a board can destroy it.

### The supply alone

The datasheet recommends more than 10 % load, about 0.6 A if that means the rated 6 A, on the 5 V output, to meet its tolerances. With less, a good supply can look faulty. It measures the change with the load from 20 % on, so the 12 V output gets that much here. The 5 V output gets a little more than the recommended minimum, because the boards of this case are a small load too. So put a resistor on each output for this test, with all boards disconnected:

| Output | Resistor | Heat, up to | Rated for | Good |
| --- | --- | --- | --- | --- |
| 5 V, on the spare pair | 6.8 ohm | 5 W | 10 W or more | 4.75 to 5.25 V |
| 12 V, in the connector of the DUTLink | 15 ohm | 12 W | 25 W or more | 11.3 to 12.7 V |

**The resistors get hot enough to burn skin and melt the case.** Lay them outside the case, on something that does not burn, and only switch on for a minute or two.

- **Only the 5 V is outside:** the supply has a screw to adjust it, from 4.75 to 5.5 V, and a used one can be set wrong. It is probably near the mains terminals, so this is for the person who checked the mains wiring: cord out, turn a little, cover closed, cord in, measure. It may change the 12 V too.
- **The 12 V is outside:** do not use this supply for this case. It may still be good with a larger load on 5 V.

### With the boards

Pull the cord and take both resistors off. The Raspberry Pi alone may be too small a load on 5 V, and nobody has measured it here. With a board connected, the 5 V must be between 4.75 and 5.25 V, for the Raspberry Pi, and the 12 V between 11.3 and 14 V. The upper limit is wider here because little or no load on 12 V can raise it. The 14 V are a margin chosen here. With no board connected, only the upper limits count: a lower voltage is normal without load. The makers name 5 to 25 V for the [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) and 12 V or 19 V for the [K3](https://docs.banana-pi.org/en/BPI-SM10/BananaPi_BPI-SM10).

1. With all wires joined and no board connected: voltage and polarity **at the plug of every line**, for the Raspberry Pi and the DUTLink. The test above did not check them all, and swapped wires destroy a board. Keep the plugs apart, and do not let the probe bridge two contacts.
2. With only the Raspberry Pi, idle: 5 V, 12 V, and the current on the 5 V side. An ammeter goes into the 5 V wire, in place of the connector.
3. With the DUTLink, and no K3: switch on its output, then voltage and polarity at the plug for the K3. Swapped wires here destroy the K3.
4. With the K3, idle and then at full load: 5 V and 12 V.

**If a voltage is outside, pull the cord and connect nothing more.** Connect the 6.8 ohm resistor to the 5 V output for good, and start again at step 1 of this list. It stays on the spare pair, not on the wire of the Raspberry Pi: together they can take more than the 3 A of that fuse. It needs a place with air, away from the plastic: that place is not drawn. If a voltage is still outside with it, stop. This supply is then not the right one.

## To measure before printing

Do the whole list before you set `measured = true`.

- Power supply: on which side L and N are, length, width and height (`psu`), and the two M3 threads in the bottom (`psuScrews`, 33 mm apart, 78 mm from the terminal end). The datasheet allows 1 mm. Also the edge of the metal lid (`lidEdge`, 14.5 mm from the terminal end, scaled from the drawing), the height of the terminal block (`terminalBlockHeight`, 20 mm is a guess) and the middle of the gap between the terminals 3 and 4 (`terminalsGap`, 38.5 mm from the side beside terminal 1): the wall of the cover goes down there.
- Inlet: cut-out 47 x 27 mm, screws 40 mm apart, depth behind the panel.
- DUTLink: its four holes, and the height of its parts (the 25 mm spacers keep 16 mm free).
- Raspberry Pi: 38 mm on its left for the plugs of its power and HDMI (the model leaves more).
- K3: holes 86 x 58 mm, with the flat `bananapi_bpi_sm10_dimensions_verifier()` plate, and the hole of the DUTLink where its first spacer stands (`dutlinkK3Hole`). The first hole of the K3 is 4 mm from the edge beside the DC jack and 17 mm from the edge with the ports (`holesOffset`, in the [board file](../../boards/bananapi%20bpi-sm10%20dimensions.scad)).
- For the lid: the middle of the fan, 48.4 mm from the edge beside the DC jack and 58.7 mm from the edge with the ports (`lidFan()`). The ring follows it, `holesOffset` and `dutlinkK3Hole`.
- Printer: a half of the case needs a bed of 241 x 255 mm, and the larger part of the lid one of 283 x 231 mm.

![Inside, without the cover](inside.png)

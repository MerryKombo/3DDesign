# 2U bench for two Banana Pi BPI-SM10 (SpacemiT K3): study

![Front](front.png)

Two K3 boards, each on its own [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) board, one Raspberry Pi 3B+, one power supply and one mains inlet. The power is measured over wires, without Wi-Fi. Model: [`k3 twin bench study.scad`](../k3%20twin%20bench%20study.scad). The bench for one board: [study](../k3%20bench%20study/README.md), [case](../k3%20bench%20case/README.md).

**A drawing to decide, not a case to print.** Nothing is measured on real parts. The model stops with an error if two parts, or the room for their cables, overlap.

| | One board | Two boards |
|---|---|---|
| Height | 2U | 2U |
| Depth | 250 mm | 350 mm |
| Power supply | Mean Well RD-65A, 3 A at 12 V | Mean Well RD-125A, 7.7 A at 12 V |
| Free height above the K3 fans | 22.6 mm | 22.6 mm, or 14.6 mm below [the lid](../k3%20twin%20bench%20lid/README.md) |
| Printed case | 2 parts | 4 parts, cut between the components, not drawn yet; the longest, at the rear right, would be about 295 x 130 mm, or 280 mm long with a narrower mains cover, and the one with the largest area, at the front right, about 265 x 225 mm with its rack ear |

![From above, without the cover](top.png)

## Layout

- The two DUTLinks are side by side at the front, 40 mm apart: room for the seam between two printed parts ([test piece](../k3%20twin%20bench%20seam%20test/README.md)). On their right, 49 mm stay free for the cables that go from the front to the rear.
- The power supply lies across the rear right. Its terminals look to the left, so L and N are beside the rear wall and the inlet, and the 5 V and 12 V terminals beside the boards. This comes from the photo of the datasheet: **check the label of the real supply.**
- The Raspberry Pi is at the rear left, with USB and Ethernet to the rear.

## Is the RD-125A strong enough?

Probably. One K3 took 18.6 W at the wall at most, so two take about 3.1 A at 12 V ([how it was measured](../k3%20bench%20case/README.md)). AI cores, GPU, SSD writes and USB devices are not measured. The rated 7.7 A leaves about 3.8 A for each board. The vendor asks for a 5 A supply for each, 10 A together: that is more than the rated current, and the most that the datasheet allows.

- **Voltage switch.** The RD-125A has a switch for 115 V or 230 V. Set it before the first use: 230 V on the 115 V position can destroy the supply.
- **Small load on 5 V.** The datasheet asks for more than 15 % of the rated current on the 5 V output, about 1.2 A, to keep its tolerances. The Raspberry Pi alone may take less. Measure the 12 V with the K3 boards at full load.

### Fuses

First estimates, to be confirmed by the person who checks the wiring:

| Where | Fuse | Why |
|---|---|---|
| Mains inlet | T3.15A, slow | The datasheet gives 2 A at 230 V with full load, and 50 A for a moment when it is switched on. The T2.5A of the case for one board leaves little room. Inlets are often sold with 10 A: replace it |
| 12 V, one for each board | 4 A | The supply can give 7.7 A and more, too much for the wires and the DUTLink of one board (about 4.6 A at best) |
| 5 V to the Raspberry Pi | 3 A | The supply can give up to 12 A on 5 V, too much for a thin cable. Its overload protection only looks at the total power |

Order on each of the three lines: terminal of the supply, fuse, current sensor, then the board. The fuses belong in the 5 V and 12 V room of the cover, so that only a few centimetres of wire come before them. They are not drawn.

**Pull the mains cord before you open the cover, also to change a 5 V or 12 V fuse:** L and N are under the same cover. In a case to build, split the cover in two, so that the mains side stays closed.

## Measuring the power without Wi-Fi

| What | How | Read over |
|---|---|---|
| Each K3 | The current sensor of its DUTLink. Its [firmware](https://github.com/jumpstarter-dev/dutlink-firmware) lists "power consumption measurement and logging in watts" | USB |
| The 12 V of each board, and the 5 V | Three [INA260 boards](https://www.adafruit.com/product/4226), one behind each fuse, 15 A and 36 V at most, with different addresses | I2C of the Raspberry Pi |

The sum of the three sensors is everything that the supply gives. The Raspberry Pi can then send the values over Ethernet. Nothing of this is tested. Compare it once with a plug that measures power.

What is lost, compared with a plug that measures and switches:

- the losses of the power supply: at 82 % (datasheet, full load), 37 W on the 12 V side are about 45 W at the wall
- switching everything off from far away. Each DUTLink still switches its K3, and the watchdog of the Raspberry Pi can restart it

## In a LACK table

![In a LACK table](table.png)

The table is 550 x 550 mm ([IKEA](https://www.ikea.com/us/en/p/lack-side-table-black-brown-80104268/)), so 200 mm stay free behind the case for the mains plug and the cables. The legs are usually 50 mm wide with 450 mm between them: 5 mm on each side of the case. Measure them.

- **The legs do not carry the case.** They are [hollow, only the top 5 cm is solid](https://wiki.eth0.nl/index.php/LackRack#Note), so wood screws hold badly. Best: a shelf that stands on the floor on its own feet. Strips from the front legs to the rear legs need cavity plugs or bolts right through the legs. Test them with more weight than the case before any mains wiring. The rack ears only keep the case in place.
- **It burns.** The table is made of particleboard, fibreboard and paper. The metal plate, the cover and a flame-retardant filament matter more here than in a steel rack. Leave the space above the case free.
- The case keeps the 19 inch holes, so it can move to a real rack later.

## Mains voltage

The rules of [the case for one board](../k3%20bench%20case/README.md#mains-voltage) apply here too: an earthed metal plate under the power supply and the inlet, a closed cover, and a check by somebody who knows mains wiring. The cover goes over the terminal block of the supply too, with a wall between its terminals 3 and 4, and no air slot opens into it. In this drawing it is only a shape: the openings for the wires and the way it is fixed are missing, and the height of the terminals is a guess. The cover leaves 2 mm around the supply, because its sizes are not measured. That is too much beside live terminals in a case to build. The inlet contacts are 19 mm in front of the wall between the mains and the 5 V and 12 V side.

## Main parts

| Part | Quantity |
|---|---|
| BPI-SM10 kit | 2 |
| DUTLink board | 2 |
| Raspberry Pi 3B+ | 1 |
| Mean Well RD-125A | 1 |
| IEC C14 inlet with switch and fuse holder | 1 |
| T3.15A slow fuse for the inlet | 1 |
| INA260 board | 3 |
| Fuse holder with 4 A fuse, 12 V of each board | 2 |
| Fuse holder with 3 A fuse, 5 V | 1 |
| M2.5 spacers, 25 mm, K3 on DUTLink | 8 |
| M4 spacers, 6 mm, DUTLink | 8 |
| M2.5 spacers, 5 mm, Raspberry Pi | 4 |
| 5.5 x 2.5 mm DC cable, power supply to DUTLink to K3 | 4 |
| Micro USB power cable, 5 V to the Raspberry Pi | 1 |
| Earthed metal plate, about 290 x 106 x 2 mm | 1 |

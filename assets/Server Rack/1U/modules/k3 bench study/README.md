# 19 inch bench for the Banana Pi BPI-SM10 (SpacemiT K3): study

One mains inlet, one power supply, the K3, a [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) board that switches the power of the K3 and reads its console, and a Raspberry Pi 3B+ that drives it. Model: [`k3 bench study.scad`](../k3%20bench%20study.scad), set `variant` at the top.

For two K3 boards in one 2U case, see [the bench for two](../k3%20twin%20bench%20study/README.md).

**Nothing here is measured on real parts.** The model says where each dimension comes from. It stops with an error if two parts, or the room for their cables, overlap.

DUTLink is large (170 x 170 mm, a Mini-ITX board), but it has the 86 x 58 mm holes of the K3 carrier. In 2U the K3 can stand on it.

| | 1U | 2U | 2U shelf |
|---|---|---|---|
| Layout | everything flat, K3 at the front | K3 on the DUTLink | K3 on the DUTLink, steel shelf |
| Depth | 250 mm | 250 mm | 310 mm |
| Power supply | 38 mm high at most | 38 mm, or up to about 80 | an open frame supply of 215 x 115 x 50 mm |
| Free height above the K3 fan | 5.5 mm | 22.6 mm | 24.1 mm |
| Free height above the power supply | 1.7 mm | 46.1 mm | 30.6 mm |
| K3 ports | in the front panel | 77 mm behind the front panel | 77 mm behind the front panel |
| Case | to print in parts, or sheet metal | to print in parts, or sheet metal | bought shelf, brackets to print |

![1U](1U.png)
![2U](2U.png)
![2U shelf](2U%20shelf.png)

## Parts

| Part | 1U | 2U | 2U shelf |
|---|---|---|---|
| BPI-SM10 kit | 1 | 1 | 1 |
| DUTLink board | 1 | 1 | 1 |
| Raspberry Pi 3B+ | 1 | 1 | 1 |
| IEC C14 inlet with a fuse | without a switch, 27 x 31 mm cut-out | with a switch, 27 x 47 mm cut-out | with a switch, 27 x 47 mm cut-out |
| Power supply with 5 V and 12 V | Mean Well RD-65A | Mean Well RD-65A | open frame, 5 V and 12 V |
| M2.5 spacers, 25 mm, for the K3 | none | 4 | 4 |
| M2.5 spacers, 5 mm | 8 (K3 and Raspberry Pi) | 4 | 4 |
| M4 spacers, 6 mm, for the DUTLink | 4 | 4 | 4 |
| Cover for the mains terminals, printed | 1 | 1 | 1 |
| 5.5 x 2.5 mm DC cable, power supply to DUTLink to K3 | 2 | 2 | 2 |
| Ventilated 19 inch shelf, 2U | none | none | 1 |

## Before building one

- **Mains voltage.** The terminals of these supplies are live. The case, or the shelf, must be metal or have a metal plate connected to the earth pin of the inlet, and the terminals need a cover. A printed part alone is not enough protection.
- **Current.** The RD-65A gives 3 A at 12 V (4 A at most) and 6 A at 5 V, from its datasheet. The K3 documentation says 18 to 35 W for the core board, so up to 2.9 A at 12 V, without the carrier and an SSD, and asks for a 12 V / 5 A supply: little margin on paper. Measured so far: 18.6 W at the wall, 1.6 A at most. See [the case](../k3%20bench%20case/README.md).
- **DUTLink.** It switches the 12 V of the K3 with two FDC6330L in parallel, 2.3 A each, says a note in its [schematic](https://github.com/jumpstarter-dev/dutlink-board/blob/5f9997c74248e49a60cf5b4b36040dcab5c40262/power.kicad_sch): about 4.6 A together, if they share the load evenly. That is enough for the 2.9 A of the core board, but less than the 5 A supply that the vendor asks for. Not measured: check that they stay cool at full load. The heights of its parts are not in the KiCad file: the 25 mm spacers keep 16 mm free, to be checked.
- **Air.** The fan of the K3 needs air from above. In 1U it has 5.5 mm under the unit above, so 1U needs a free slot there or holes in the lid.

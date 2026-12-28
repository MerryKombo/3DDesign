# 2U case for the K3 bench

![The case](closed.png)

A 19 inch case for one Banana Pi BPI-SM10 (SpacemiT K3) on a [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) board, a Raspberry Pi 3B+, a Mean Well RD-65A and one mains inlet. Model: [`k3 bench case.scad`](../k3%20bench%20case.scad), set `part` at the top. The study behind it: [`k3 bench study`](../k3%20bench%20study/README.md).

**Not ready to print.** Nothing is measured on the real parts, and no part was printed.

## Mains voltage

The inlet and three terminals of the power supply carry mains voltage. These points are not optional:

- **Metal plate.** It lies under the power supply and the inlet, and is connected to the earth pin of the inlet. Do not use the printed parts without it.
- **Earth.** The M4 bolt clamps the ring terminals on bare metal: its head touches the plate through a hole in the plastic. One wire goes to the earth pin of the inlet, one to terminal 3 of the power supply.
- **Cover.** It closes the room of the live terminals, and has a wall between them and the 5 V and 12 V terminals. Three screws hold it, so it opens only with a tool.
- **Wires.** Insulated spade terminals on the inlet, fork or ring terminals on the power supply, wire rated for the fuse. Choose the fuse from the datasheet of the power supply.
- **Material.** A flame-retardant filament (UL 94 V-0) for the cover and the left half. PLA gets soft near a warm power supply.
- **Check.** Somebody who knows mains wiring must check it before the first use: earth resistance from the inlet to the plate and to the case of the power supply, then insulation.

![The room of the terminals, seen from below](cover.png)

## Parts

| Part | Quantity |
|---|---|
| `left` and `right`, printed, 241 x 255 x 88 mm each | 1 each |
| `cover`, printed, 107 x 111 x 71 mm | 1 |
| Metal plate, 103.5 x 226 x 2 mm, holes from `plate drawing` | 1 |
| Mean Well RD-65A | 1 |
| IEC C14 inlet with fuse and switch, screws 40 mm apart | 1 |
| M3 x 5 screws, power supply on the plate | 2 |
| M4 x 16 button head screw, 2 nuts, toothed washer, earth | 1 set |
| M3 x 10 countersunk screws and nuts, plate on the floor | 4 |
| M3 x 12 nylon screws and nuts, cover | 3 |
| M3 x 12 nylon countersunk screws and nuts, inlet | 2 |
| M3 x 10 screws and nuts, DUTLink | 4 |
| M2.5 x 8 screws and nuts, Raspberry Pi | 4 |
| M2.5 spacers, 25 mm, with screws, K3 on the DUTLink | 4 |
| M4 x 16 screws and nuts, seam of the two halves | 6 |
| M5 threaded rod, 455 mm, and 2 nuts | 1 |
| Cable ties, 2.5 mm, for the 5 V and 12 V cables | 2 |

The two M3 x 5 screws go 3 mm into the power supply. A longer screw can touch its live parts. The screws of the cover and of the inlet are nylon because they can be touched from outside, go into the room of the live terminals, and are not earthed.

## To measure before printing

- Power supply: the two M3 threads in the bottom (33 mm apart, 78 mm from the terminal end). The datasheet allows 1 mm.
- Inlet: cut-out 47 x 27 mm, screws 40 mm apart, depth behind the panel.
- DUTLink: its four holes, and the height of its parts (the 25 mm spacers keep 16 mm free).
- K3: holes 86 x 58 mm, with the flat `bananapi_bpi_sm10_dimensions_verifier()` plate.
- Printer: a half needs a bed of 241 x 255 mm.

![Inside, without the cover](inside.png)

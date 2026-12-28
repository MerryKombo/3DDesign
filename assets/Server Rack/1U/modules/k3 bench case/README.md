# 2U case for the K3 bench

![The case](closed.png)

A 19 inch case for one Banana Pi BPI-SM10 (SpacemiT K3) on a [DUTLink](https://github.com/jumpstarter-dev/dutlink-board) board, a Raspberry Pi 3B+, a Mean Well RD-65A and one mains inlet. Model: [`k3 bench case.scad`](../k3%20bench%20case.scad), set `part` at the top. The study behind it: [`k3 bench study`](../k3%20bench%20study/README.md).

**Not ready to print.** Nothing is measured on the real parts, and no part was printed. Do not buy the power supply yet either: see below.

## Is the RD-65A strong enough?

Not known yet. It is rated for 3 A at 12 V, 36 W.

- Banana Pi asks for a [12 V / 5 A supply](https://docs.banana-pi.org/en/BPI-SM10/GettingStarted_BPI-SM10). Its "18 to 35 W" is for the [core board](https://docs.banana-pi.org/en/BPI-SM10/BananaPi_BPI-SM10) alone: the carrier, an SSD and USB devices come on top.
- Measured at the wall, losses of the 12 V adapter included: 10.4 W with Xen and four small virtual machines (2026-12-28), and 14.6 W at most during a start (2026-11-28). Not measured: full load.

There is a second limit: the 12 V of the K3 goes through two switches on the DUTLink, about 4.6 A together at best ([study](../k3%20bench%20study/README.md)). That is less than the 5 A of the vendor, whatever the power supply.

If full load needs more than 3 A, the Mean Well RD-85A (4 A) and RD-125A (7.7 A) are as wide and as high, but 30 and 70 mm longer. The case has to be drawn again for them.

## Mains voltage

The inlet and three terminals of the power supply carry mains voltage. These points are not optional:

- **Metal plate.** It lies under the power supply and the inlet, and is connected to the earth pin of the inlet. Do not use the printed parts without it.
- **Earth.** The M4 bolt clamps the ring terminals on bare metal: its head is against the plate, in a pocket that is closed to the outside. A first nut with a toothed washer fixes the bolt on the plate before the plate goes into the case, a second one holds the ring terminals. One wire goes to the earth pin of the inlet, one to terminal 3 of the power supply.
- **Cover.** It closes the room of the live terminals, and has a wall between them and the 5 V and 12 V terminals, down to the terminal block. Three screws hold it, so it opens only with a tool. Slide the nuts into their slots first, with a drop of glue.
- **Foam.** The size of the power supply varies by 1 mm, so the cover leaves a gap around it. Close it with soft, flame-retardant foam (UL 94 V-0), 4 mm thick: over the lid, down both sides, and on the front edge of the wall between the terminals, where it must touch the lid. The case has no top: a piece of wire must find no way to the live terminals.
- **Nylon screws.** The screws of the cover, of the inlet and the two rear ones of the plate can be touched from outside and end in the room of the live terminals. They are nylon because nothing earths them.
- **Wires.** Insulated spade terminals on the inlet, fork or ring terminals on the power supply, 0.75 mm² or more.
- **Fuse.** Not the one that comes with the inlet, often 10 A. The datasheet names no fuse: it gives 1.2 A at 230 V, and 50 A for a moment at switch-on. A time-delay fuse of 2.5 A (T2.5A, 250 V) is an estimate from these figures, to be confirmed in the check below.
- **Material.** A flame-retardant filament (UL 94 V-0) for the cover and the left half. PLA gets soft near a warm power supply.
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
| M4 x 16 button head screw, 2 nuts, toothed washer, earth | 1 set |
| M3 x 10 countersunk screws and nuts, front of the plate | 2 |
| M3 x 10 nylon countersunk screws and nuts, rear of the plate | 2 |
| Nylon P-clip, mains wires, under the rear left nut of the plate | 1 |
| M3 x 12 nylon screws and nuts, cover | 3 |
| M3 x 12 nylon countersunk screws and nuts, inlet | 2 |
| M3 x 10 screws and nuts, DUTLink | 4 |
| M2.5 x 8 screws and nuts, Raspberry Pi | 4 |
| M2.5 spacers, 25 mm, with screws, K3 on the DUTLink | 4 |
| M4 x 16 screws and nuts, seam of the two halves | 6 |
| M5 threaded rod, 438 mm, and 2 nuts (inside the walls: a rack leaves 5 mm per side) | 1 |
| Soft foam strip, flame-retardant, 4 mm thick, 10 mm wide, about 200 mm | 1 |
| Cable ties, 2.5 mm, for the 5 V and 12 V cables | 2 |

The two M3 x 5 screws go 3 mm into the power supply. A longer screw can touch its live parts.

## Order of assembly

Without mains, of course: the cord stays out until the check above is done.

1. Fix the power supply and the earth bolt on the plate, then the plate in the left half.
2. Mount the inlet. Lead all its wires to the left wall and through the P-clip, then forward to the terminals 1 to 3. **Keep them within 35 mm of the left wall until they are past the earth bolt**: beside them a wall of the cover comes down to the metal plate, and would crush a wire.
3. Bolt the two halves together, mount the boards, and connect the 5 V and 12 V wires.
4. Stick the foam on the cover and slide its three nuts in. Lead the 5 V and 12 V wires through its hole.
5. Lower the cover without force. If it stops, a wire is in the way: take it off and look. Then fix its three screws and look for gaps with a lamp.

## To measure before printing

- Power supply: the two M3 threads in the bottom (33 mm apart, 78 mm from the terminal end). The datasheet allows 1 mm. Also the edge of the metal lid (14.5 mm from the terminal end, scaled from the drawing), the height of the terminal block (20 mm is a guess) and the gap between the terminals 3 and 4: the wall of the cover goes down there.
- Inlet: cut-out 47 x 27 mm, screws 40 mm apart, depth behind the panel.
- DUTLink: its four holes, and the height of its parts (the 25 mm spacers keep 16 mm free).
- Raspberry Pi: 38 mm beside it for the plugs of its power and HDMI.
- K3: holes 86 x 58 mm, with the flat `bananapi_bpi_sm10_dimensions_verifier()` plate.
- Printer: a half needs a bed of 241 x 255 mm.

![Inside, without the cover](inside.png)

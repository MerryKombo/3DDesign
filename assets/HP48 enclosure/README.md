# Case for the HP-48 Ethernet bridge, rev B

A two-part case for a 78 x 66 mm board with a WT32-ETH01 module on sockets. Model: [`hp48 bridge enclosure.scad`](hp48%20bridge%20enclosure.scad), choose what to show or export with `part`.

**Nothing here is measured on a real board, and nothing is printed.** The model refuses to export the base or the lid as a part to print until `measured = true`. The default view shows the whole case with blocks for the board: do not print it.

![Open](open.png)
![From below](under.png)

## Measure first

With the module plugged into its sockets:

1. From the bottom of the board to the top of the network jack. The model allows 25.15 to 27.65 mm. If yours is outside this range, change `jackTop` or `moduleLift`.
2. From the front edge of the board to the front of the jack: `jackOut`, 4.8 mm in the model. The wall ends at 3.4 mm.

Then set `measured = true`.

## Parts

| Part | Number |
|---|---|
| Base, lid | 1 each |
| Cap, also a foot | 4 |
| M3 x 10 screw, cylinder head | 4 |
| ruthex RX-M3x5.7 heat-set insert | 4 |

Closed: 84.8 x 72.8 x 39 mm, 40.5 with the caps.

## Print and assemble

- Base on its bottom, lid on its roof, cap on its foot. The design should need no support; no slicer has checked it.
- Print one cap first and press it into the base. Its three ribs are 0.2 mm wider than the recess, which is not tested.
- Press the inserts into the four columns of the lid. The screws go in from below, through the base and the board.
- **Put the caps on.** The screws touch the ground of the board. With the calculator connected, they must not touch the minus of its battery.

## Not solved yet

- No strain relief for the serial cable and the 4.5 V lead.
- The height of the USB-C socket is assumed, and the room around the Wi-Fi antenna is not checked.

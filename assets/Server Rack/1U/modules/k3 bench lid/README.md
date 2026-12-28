# Lid of links for the 2U case of the K3 bench

![The lid in the case](assembly.png)

A lid for the [case with one K3 board](../k3%20bench%20case/README.md), made of links: a ring around the fan of the K3, and mostly triangles between the ring and the walls. Model: [`k3 bench lid.scad`](../k3%20bench%20lid.scad), made with the library [`link lid.scad`](../../parts/link%20lid.scad).

**A draft, not to print yet.** The case is a draft too, and nothing is measured. The lid takes its size, the places of its screws and the fan from the model of the case. As long as `measured = false` there, the parts of the lid cannot be exported either.

## Parts

![The two parts, moved apart](apart.png)

| Part | Quantity |
| --- | --- |
| `left`, 169 x 230 mm, and `right`, 282 x 230 mm | 1 each |
| M3 x 8 countersunk screws and nuts, between the two parts | 5 |
| M3 x 16 countersunk screws, lid on the case | 7 |
| M3 heat-set insert, ruthex RX-M3x5.7 (sizes in [`insert dimensions.scad`](../../parts/insert%20dimensions.scad)), in the case | 7 |

`left` is printed as it lies, `right` upside down. Neither needs supports. The bed has to be at least 283 x 231 mm, more than for the case.

## Assembly

Put the two parts together **on the table**, with the five M3 x 8 screws from above and their nuts from below. Nothing holds these nuts in their pockets, so secure each one with a drop of glue: one that falls out later lands on the boards. Then lay the lid into the case in one piece.

## How it holds

- The lid lies between the walls of the case, behind the blocks of the threaded rod, and is as high as the front panel. It has 0.3 mm of play on each side.
- It rests on seven small blocks at the walls. Its screws go into heat-set inserts, which have to be melted into the blocks before the power supply and the boards are in the case.
- The cut between its parts is 57 mm beside the seam of the case, so the lid also ties the two halves of the case together.
- There is no screw in the rear right corner, where the cover of the mains is, and none in the middle of the front edge. The lid bends there if you push on it. Nothing heavy belongs on it.

## What stays free

- The ring leaves 88 mm around the fan of the K3, which is 14.6 mm below the lid.
- The cover of the mains reaches up to 4 mm below the lid. **It has to stay closed: fingers and tools fit through this lid.**

The stiffness is not calculated.

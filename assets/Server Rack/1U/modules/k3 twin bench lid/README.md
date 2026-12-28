# Lid of links for the 2U case with two K3 boards

![The lid on the case](assembly.png)

A lid for the [case with two K3 boards](../k3%20twin%20bench%20study/README.md), made of links: a ring around each fan, and mostly triangles between the rings and the walls. Model: [`k3 twin bench lid.scad`](../k3%20twin%20bench%20lid.scad). The links, rings, joints and checks come from a small library, [`link lid.scad`](../../parts/link%20lid.scad), which can make such a lid for another case.

**A draft, not to print yet.** It belongs to [this case](../k3%20twin%20bench%20case/README.md), which is a draft too, and nothing is measured. Its parts can only be exported after `measured` and `mainsAtRear` are set to `true` in the study. The model takes the sizes of the case, the places of the fans and the cover of the mains from [the study](../k3%20twin%20bench%20study/README.md).

![Seen from above](top.png)

## The four parts

![The four parts, moved apart](apart.png)

- The largest part is 239 x 269 mm, for a plate of 300 x 300 mm.
- The parts meet where links cross a cut. Both are half as thick there and overlap by 18 mm, with one M3 x 8 countersunk screw and a nut in each joint, 17 in all. The heads and the nuts are sunk, so nothing sticks out. Join the parts on the table and secure the nuts with a drop of glue: nothing else holds them, and one that falls out later lands on the boards.
- Front left and rear right are printed as they lie, the other two upside down. None needs supports.
- 10 more countersunk holes in the border are for M3 x 16 screws to the case, where M3 heat-set inserts hold them. They keep away from the cover of the mains and from the seams of the case.
- The lid lies on the side and rear walls, which are 8 mm lower than the front panel for this. Below it, 10 mm of the walls stay without openings, for the screws.

## What it does

- About 64% of the top stays open. The rings leave 88 mm around the fans, which are 12.6 mm below the lid.
- The cover of the mains reaches up to 4 mm below the lid. **It has to stay closed: fingers and tools fit through this lid.**

Stiffness, calculated with the links as beams of solid plastic (2000 N/mm2), not measured. **The joints count as glued. In reality each screw has up to 0.4 mm of play in its holes and the parts can turn a little around it, so the lid will move more than this, most of all sideways:**

| Load | Joints as thick as the links | Joints half as thick |
| --- | --- | --- |
| 10 N sideways on the rear edge | 0.12 mm | 0.12 mm |
| 10 N down in the middle, held at all 10 screws to the case | 1.4 mm | 1.7 mm |
| The same, held at the four corners only | 4.8 mm | 6.3 mm |

- **Ten screws to the case are enough.** All choices of 8 to 20 screws were calculated, with 10 N at the weakest point of the lid and joints half as thick: 1.97 mm with 20 screws, 2.01 mm with 10, 2.12 mm with 8, and 8.5 mm with only the four corners. With 10, each of the four parts of the case still holds at least two.
- Triangles keep the lid from being pushed out of square. They do not keep it from twisting: that needs the screws to the walls all around.
- Nothing heavy belongs on this lid.

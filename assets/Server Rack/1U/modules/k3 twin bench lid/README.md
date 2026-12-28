# Lid of links for the 2U case with two K3 boards

![The lid on the case](assembly.png)

A lid for the [case with two K3 boards](../k3%20twin%20bench%20study/README.md), made of links: a ring around each fan, and mostly triangles between the rings and the walls. Model: [`k3 twin bench lid.scad`](../k3%20twin%20bench%20lid.scad).

**A draft, not to print yet.** The case it is screwed to is not drawn, and the places of the fans come from the study, where nothing is measured.

![Seen from above](top.png)

## The four parts

![The four parts, moved apart](apart.png)

- The largest part is 239 x 269 mm, for a plate of 300 x 300 mm.
- The parts meet where links cross a cut. Both are half as thick there and overlap by 18 mm, with one M3 screw in each joint, 17 in all.
- Front left and rear right are printed as they lie, the other two upside down. None needs supports.
- 13 more holes in the border are for the screws to the case.

## What it does

- About 64% of the top stays open. The rings leave 88 mm around the fans, which are 14.6 mm below the lid.
- The cover of the mains reaches up to 4 mm below the lid. **It has to stay closed: fingers and tools fit through this lid.**

Stiffness, calculated with the links as beams of solid plastic (2000 N/mm2), not measured:

| Load | All joints as strong as the links | Only one half of each joint carries |
| --- | --- | --- |
| 10 N sideways on the rear edge | 0.11 mm | 0.12 mm |
| 10 N down in the middle, held at all screws to the case | 1.3 mm | 1.7 mm |

- Triangles keep the lid from being pushed out of square. They do not keep it from twisting: that needs the screws to the walls all around.
- Nothing heavy belongs on this lid.

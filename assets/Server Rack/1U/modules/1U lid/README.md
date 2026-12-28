# Lid of links for the 1U rack with six Orange Pi Zero

![The lid on the rack](assembly.png)

A lid for the six slots of the [1U rack](../1URack.scad), made of links, mostly in triangles. It does not cover the fans and the power supply behind the slots. Model: [`1U lid.scad`](../1U%20lid.scad), made with the library [`link lid.scad`](../../parts/link%20lid.scad).

**A draft, not printed and not tested.** All sizes of the rack come from its models, not from a printed rack.

**It needs 8 mm above the rack.** The rack is almost as high as one unit (43.66 of 44.45 mm), so the lid reaches about 7 mm into the unit above. Leave that one free, or use the lid where nothing sits directly above.

## Parts

![The two parts of the lid and the bars](apart.png)

| Part | Quantity |
| --- | --- |
| `left`, 189 x 150 mm, and `right`, 261 x 150 mm | 1 each |
| `bar`, 32 x 13 x 8 mm | 8 |
| M3 x 25 countersunk screws and nuts, lid on the bars | 16 |
| M3 x 8 countersunk screws and nuts, between the two parts | 3 |

`left` is printed as it lies, `right` upside down, the bars as they are drawn. The holes for the nuts in the bars end in a flat roof, 5.7 mm wide with a hole in the middle: look at the first bar before you print the others.

## How it holds

The rack has no screw holes on top, and it stays as it is. The walls of the slots have long windows. A bar goes through the windows of two walls that stand side by side, so that it lies below their top edge. Two screws, one on each side of the walls, pull it up against them. A groove on the bar keeps it straight.

The outer walls have no bars, although their windows are open too: these bars would stick out 11 mm beside the ears, where the rack is, and their outer screw would be beside the lid. The lid only lies on these two walls. A shorter bar with one screw is not drawn.

## Load

**Do not leave anything lying on the lid.** How much it bends in the rack is not known. The only simulation, a rough one, pressed on the `right` part with about 2 kg, held at its screws and without the walls below. It bent by 1.6 mm at most, at the rear right corner. In the rack, a wall carries the lid at or beside each place that was tried, so it should bend less there. The links between two walls, where nothing is below them, were not tried.

## Mounting

1. Put a nut into each hole on the lower side of the bars, with a drop of glue.
2. Screw the two parts of the lid together on a table.
3. Slide the bars through the windows, at the front and at the rear of the second, third, fourth and sixth wall from the left. The outer wall is the first.
4. Lay the lid on the rack and put the 16 screws in. Hold each bar up through the openings of the lid until its screws hold. **Do not tighten them hard:** the edge above the window is only 10 mm high.

## Room for the boards

The tracks in the walls come down over their first 20 mm, so a slide goes in 8 mm higher than it lies at the end, and tilts on its last centimetres. That is why the front bars are 47 mm behind the front edge.

Calculated along the track, with the bars and the ends of the screws, 11 mm wide along each wall:

- The battery passes with about 2.5 mm to spare.
- The parts of the board may reach 14 mm above the slide there, with their spacers and plugs. Between the bars there is more room.

**The board itself is not checked:** the rack model asks for `OrangePi_Zero_LTS.stl`, which is not in this repository. Measure the highest board first, with its spacers and plugs.

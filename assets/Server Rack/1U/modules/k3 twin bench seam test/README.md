# Seam test piece for the 2U case with two K3 boards

![The two parts bolted together](assembly.png)

The case for [two K3 boards](../k3%20twin%20bench%20study/README.md) is too large for one print, so it is made of four parts. This small piece tries the seam between them first. Model: [`k3 twin bench seam test.scad`](../k3%20twin%20bench%20seam%20test.scad), both parts as [STL](both.stl).

**Not printed and not tested yet.** The sizes are chosen for a first try.

**Where this seam fits:** it is 38 mm wide and 20 mm high above the floor, so it can only run where no board lies. In the case, that is the seam from the front to the middle, between the two DUTLinks: the study leaves 40 mm there for it. A long M5 rod from wall to wall cannot go through the hole in the middle there: 14 mm above the bottom, it would hit the DUTLinks and their cables. The hole only takes a short piece of rod, as a third, stronger bolt. The M4 screws have to go in before the boards, which leave 15 mm beside the ribs. The seam between the front and the rear crosses the cables behind the DUTLinks and needs another shape, which this piece does not test.

In [the case](../k3%20twin%20bench%20case/README.md), the floor has no slope at the seam, because a metal sheet lies below it. The ribs, the keys and the bolts are the ones of this piece.

## Print

![Both parts as they are printed](both.png)

- Both parts lie flat, as in the STL, without supports. They need about 92 x 80 mm on the plate.
- Use the filament and the settings you want for the case: the test is worth nothing with others.

You also need two M4 x 16 screws with nuts, and a piece of M5 threaded rod with two nuts if you want to try the hole in the middle.

## What to look at

1. The two ribs must touch over their whole length when the bolts are tight. If they do not, look at what touches first: for the keys raise `keyPlay` (0.1 mm now), for the slope of the floor raise `play` (0.25 mm now).
2. Press the parts together without the bolts. The keys leave about 0.15 mm each way in the model. If the parts clearly move more, lower `keyPlay`.
3. The floor must be flat across the seam, without a step.
4. With the bolts tight, bend and twist the piece by hand. Look for a rib that leaves the floor, and for layers that open.

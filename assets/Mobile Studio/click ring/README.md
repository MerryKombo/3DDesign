# Click ring for a lazy Susan

Turns the plate in steps of 10 degrees, to take 36 photos of an object at equal angles.

![The nose of the clicker in a notch of the ring](click%20ring.png)

**Nothing has been printed or tried yet, and the size of the lazy Susan in the file is a guess.**

## Without a 3D printer

Print `paper disc.pdf` on A4 at 100 % ("actual size") and check that its long line is 150 mm. The steps are on the sheet. `paper disc.py` makes the file (Python with reportlab).

## Printed ring

1. Measure the diameter of the plate and the height of its top above the table. Put them in `click ring.scad`, with the size of your bed, and set `measured = true`.
2. Print `part = "fit test"` and `"clicker"` first. The test piece must follow the edge of the plate, and the clicker must click in it by hand.
3. Print `"ring"` and `"stand"`. When the ring is larger than the bed, the file says how many times to print its piece.
4. Fix the ring on the plate with double-sided tape, and the stand on the table.
5. Fix the clicker on the stand with two M4 x 16 screws, washers and nuts. Push it against the ring until its spring is bent by about 1 mm in a notch.

Click too soft or too hard: change `springThickness`.

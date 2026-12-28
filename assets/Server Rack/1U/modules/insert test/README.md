# Test block for M3 heat-set inserts

![The four posts and the two small pieces, as they are printed](print.png)

The lids of the K3 cases are held by M3 screws and nuts. Brass inserts, melted into the posts with a soldering iron, could replace the nuts. This block has four posts of [the case for one board](../k3%20bench%20case/README.md), with holes of 3.9, 4.0, 4.1 and 4.2 mm, to find the hole that holds best. Model: [`insert test.scad`](../insert%20test.scad), all three parts as [STL](print.stl).

**Not printed and not tested yet.** The sizes of the insert come from the data sheet of the ruthex RX-M3x5.7 (4.6 mm outside, 5.7 mm long, hole 4.0 mm, at least 1.6 mm of plastic around it). They are not measured on the real inserts: check the length and the diameter first.

## Print

- One plate of 69 x 42 mm, 12 mm high, without supports, as it lies in the STL.
- Use the filament and the settings of the case (PETG): the test is worth nothing with others.

You also need four M3 inserts, two M3 x 16 countersunk screws and a soldering iron, best with a tip for M3 inserts.

## Test

![Cut through the posts: a piece of lid on the left, the piece with the recess on the third post](section.png)

1. Work in fresh air. Let the iron get hot, start at a low temperature and raise it until the insert sinks slowly under its own weight and a light push. The narrow, smooth end of the insert goes in first.
2. Stop when the insert is level with the top of the post, or 0.2 mm below. Press it flat with something metal and let it cool.
3. Look at each post: is the insert straight, did plastic rise around it or run into the thread, did the post bulge?
4. Screw the piece without a recess on, as the lid will be. It must lie flat on the post.
5. Screw the piece with the recess on, the recess on the post. Now the screw pulls the insert up, which is the worst case for the lid. Tighten by hand, a little more each time, and do the same on all four posts.

The best hole is the one whose insert sits straight, turns with no screw and does not come up. If two are equal, take the smaller one.

# 2U for three Dell OptiPlex 7060 Micro

![Front](rack.png)

Three machines lying flat and their three power bricks, in two levels of the printed rack. Model: [`dell micro module.scad`](../dell%20micro%20module.scad), set `part` at the top.

**First draft, not ready to print.** Nothing is measured and nothing was printed. As long as `measured = false`, the model stops with an error if you ask for a part to print.

## How it works

- Four compartments of the same size, each half of the rack wide: 215.3 x 188 x 43.66 mm.
- A machine slides in from the front, between two guides, up to a flat stop behind each rear corner. Two latches on M3 screws keep it in. Turn them up to take it out.
- There is no threaded rod at the front, because a machine of 36 mm cannot pass over it. Bolts hold the walls together there.
- Two M5 rods per level cross behind the machine. The upper one is bare: a printed tube around it would hang in the air. It has nuts on both sides of the walls. Set the inner ones first, otherwise the outer nuts pull the walls inwards.
- Each ear is one piece for both levels. The holes are 465.1 mm apart from left to right, and repeat every 44.45 mm upwards, as in a 19 inch rack. The ears of the older rack (`ears.scad`) are not used: their holes are 458.3 mm apart.
- With ears and nuts, everything between the posts is 449 mm wide, the most that the standard allows. So the rods are 448 mm long, the nuts are thin, and at the ears the heads of the bolts are outside.

![A machine slides out](slide%20out.png)

## Sizes

| | mm | Source |
|---|---|---|
| Machine, lying flat | 182 wide, 178 deep, 36 high | Dell setup and specifications guide, not measured |
| Rubber feet | 2 | a guess |
| Brick | 66 x 150 x 30 | a guess, about the largest that fits three times side by side |

Dell's guide names a brick of 90 W or 130 W for this model, but not its size.

The rack sizes are from the free previews of [IEC 60297-3-100](https://standards.iteh.ai/catalog/standards/iec/f329c3df-a975-4331-bc72-105e377e9d8a/iec-60297-3-100-2008) and [IEC 60297-3-105](https://cdn.standards.iteh.ai/samples/15292/a0bed031bab841ad8382d40d7dc88908/IEC-60297-3-105-2008.pdf): panel 482.6 mm wide and 88.1 mm high for 2U, holes 465.1 mm apart, lowest hole 5.95 mm from the lower edge, at least 450 mm between the posts.

## Still open

- **Plugs at the rear.** Behind the machine, about 27 mm of height is free between the printed beam and the upper rod. Part of the ports may sit behind one of them. The rear stops cover 5 mm at each side.
- **Air vents.** Their place on the machine is not known yet. The openings in the floor and the walls may have to move.
- **Feet.** They have to stand on the closed edge of the floor, 30 mm wide.
- **Latches.** They cover about 6 mm of the lower corners of the front. A port or button there would be in the way.
- **Cables of the bricks.** Bricks of 150 mm leave no room for plugs at the rear inside the compartment. Nothing holds the bricks yet: straps through the floor are the idea.
- **Weight.** A machine weighs 1.18 kg (Dell). The floor would bend by about 1 mm under one, a rough estimate for PLA with the weight spread evenly. The ears alone may not be enough to carry everything: support the rear too.
- **Bed.** The compartments need a bed of at least 217 x 188 mm.

## Parts

| Part | Quantity |
|---|---|
| `compartment`, printed | 3 |
| `brick compartment`, printed | 1 |
| `left ear` and `right ear`, printed | 1 each |
| `latch`, printed | 6 |
| M5 threaded rod, 448 mm, with 2 thin nuts (4 mm) | 4 |
| M5 thin nut (4 mm), inner sides of the walls, 4 on each upper rod | 8 |
| M5 x 16 button head screw and nut | 6 |
| M3 x 12 screw and nut | 6 |

![Rear](rear.png)

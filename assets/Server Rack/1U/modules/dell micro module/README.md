# 2U for three Dell OptiPlex 7060 Micro

![Front](rack.png)

Three machines lying flat and their three power bricks, in two levels of the printed rack. Model: [`dell micro module.scad`](../dell%20micro%20module.scad), set `part` at the top.

**First draft, not ready to print.** Nothing is measured and nothing was printed. As long as `measured = false`, the model stops with an error if you ask for a part to print.

## How it works

- Four compartments of the same size, each three slots wide: 216.2 x 188 x 43.66 mm. Two side by side are as wide as the six slots of the rack.
- A machine slides in from the front, between two guides, up to the rear beam. Two latches on M3 screws keep it in. Turn them up to take it out.
- There is no threaded rod at the front, because a machine of 36 mm cannot pass over it. Bolts hold the walls together there.
- Two M5 rods per level cross behind the machine. The upper one is bare: a printed tube around it would hang in the air.
- Each ear is one piece for both levels. Its upper holes are 44.45 mm above the lower ones, as in the rack.
- There are only 9.2 mm on each side between the compartments and the posts, for the ear and a thin nut. So the rods are not longer than 450 mm, and at the ears the heads of the bolts are outside.

![A machine slides out](slide%20out.png)

## Sizes

| | mm | Source |
|---|---|---|
| Machine, lying flat | 182 wide, 178 deep, 36 high | Dell setup and specifications guide, not measured |
| Rubber feet | 2 | a guess |
| Brick | 66 x 150 x 30 | a guess, about the largest that fits three times side by side |

Dell's guide names a brick of 90 W or 130 W for this model, but not its size.

## Still open

- **Plugs at the rear.** Behind the machine, about 27 mm of height is free between the printed beam and the upper rod. Part of the ports may sit behind one of them.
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
| M5 threaded rod, 450 mm, with 2 thin nuts (4 mm) | 4 |
| M5 x 16 button head screw and nut | 6 |
| M3 x 12 screw and nut | 6 |

![Rear](rear.png)

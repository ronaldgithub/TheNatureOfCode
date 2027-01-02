# Example 2.7: Attraction with many Movers

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.9 Gravitational Attraction (Forces.pdf, pages 33-34).
Files: [Example_2_7_AttractionManyMovers.pde](Example_2_7_AttractionManyMovers.pde) (main), [Mover.pde](Mover.pde), [Attractor.pde](Attractor.pde) (classes).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_7_AttractionManyMovers
```

## What it does

Ten balls of random size at random places, all pulled toward the one Attractor in the center. They start **at rest**, so each falls straight toward the center, shoots through, slows down on the other side, comes back... Each one swings back and forth on its own line through the Attractor.

## What changed from Example 2.6

- An **array** of 10 Movers instead of one, made with the constructor with arguments: `new Mover(random(0.1, 2), random(width), random(height))`.
- In `draw()`, a loop: for each mover, `a.attract(movers[i])`, then `applyForce()`, `update()`, `display()`.
- The **Attractor class is unchanged**. It doesn't care how many movers ask it for a force.

Bigger movers feel a bigger force (`m.mass` is in the formula), but they also divide by that mass in `applyForce()`. So, like gravity on earth ([Example 2.3](../Example_2_3_GravityScaledByMass/NOTES.md)), **all movers get the same acceleration** at the same distance.

## Key idea

**Same pattern, more objects:** one attractor computes a force for each mover. No new physics, just a loop.

## Things to try

- Give each mover a random start velocity in the constructor, e.g. `new PVector(random(-1, 1), random(-1, 1))`. Do you get orbits now?
- Make it 100 movers.
- Remove `background(255);` for trails.

## Related exercises (do them yourself!)

- **Exercise 2.8:** many movers *and* many attractors. Make the attractors invisible and create a design from the trails.
- **Exercise 2.9:** invent your own force: weaker when close, stronger when far? Attract far objects but repel close ones?

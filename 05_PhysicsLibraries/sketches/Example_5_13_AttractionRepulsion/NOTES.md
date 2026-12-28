# Example 5.13: Attraction/Repulsion

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.20 Attraction and Repulsion Behaviors (PhysicsLibraries.pdf, pages 69-71).
Files: [Example_5_13_AttractionRepulsion.pde](Example_5_13_AttractionRepulsion.pde) (main), [Particle.pde](Particle.pde), [Attractor.pde](Attractor.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_13_AttractionRepulsion
```

**Needs the toxiclibs library.**

## What it does

Fifty small circles scattered over the window are pulled toward a big black circle in the middle. But they also push each other away, so they **crowd around it in a swarm** instead of all landing on one spot. **Hold the mouse down** to move the attractor; the swarm follows.

(The book shows the Particle and Attractor classes. The main tab, the drag, and the mouse control are mine. The book draws the particles in white; I use gray on white so you can see them.)

## Behaviors: forces that toxiclibs applies for you

You could calculate attraction yourself and apply it with `addForce()`. But toxiclibs goes a step further: attach a **behavior** to a particle, add it to the world, and toxiclibs calculates and applies the force to all other particles, every update:

```java
physics.addBehavior(new AttractionBehavior2D(p, distance, strength));
```

- **distance**: only particles within this range feel it.
- **strength**: how strong. **Negative = repulsion!**

(The book writes `AttractionBehavior`; the 2D version ends in `2D`.)

## Two kinds here

**The Attractor** pulls everything in the whole window:

```java
physics.addBehavior(new AttractionBehavior2D(this, width, 0.1));
```

It isn't added to the world as a particle, so nothing pushes it around. It only carries the behavior.

**Every Particle** repels its close neighbors:

```java
physics.addBehavior(new AttractionBehavior2D(this, r*4, -1));
```

toxiclibs has no collisions, but this short-range repulsion gives a **collision-like** effect: particles keep a little distance from each other.

`physics.setDrag(0.01)` takes a little speed away every update (like the damping in Chapter 3), so the swarm calms down instead of buzzing forever.

## Key idea

**`AttractionBehavior2D(particle, range, strength)`: toxiclibs applies the force for you. Positive strength attracts, negative repels.** Short-range repulsion on every particle fakes collisions.

## Things to try

- Repulsion range `r*10`. More space between them?
- Make the attractor's strength negative.
- Remove `setDrag()`.
- Add a second attractor.

## Related exercises (do them yourself!)

- **Exercise 5.16:** an object that attracts far-away particles but repels close ones.
- **Exercise 5.17:** combine `AttractionBehavior2D` with springs.

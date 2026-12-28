# Example 1.9: Motion 101 (velocity and random acceleration)

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.8 Vector Motion: Acceleration (Vectors.pdf, pages 26-27).
Files: [Example_1_9_MotionRandomAcceleration.pde](Example_1_9_MotionRandomAcceleration.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_9_MotionRandomAcceleration
```

## What it does

The ball wanders around in curving, swerving paths. Every frame it gets a push in a random direction. It looks a bit like a fly or a particle in water.

Compare with the random walker from the Introduction ([Example I.1](../../../00_Introduction/sketches/Example_I_1_RandomWalk/NOTES.md)): there the randomness changed the **location** directly, so it jittered. Here it changes the **acceleration**, so the velocity changes gradually and the motion flows.

## The code step by step

```java
acceleration = PVector.random2D();
```

`random2D()` gives a vector of **length 1** in a random direction. It's called on the class name (`PVector.`), not on a vector. That's a *static* function, explained in section 1.9 (see [Example 1.10's notes](../Example_1_10_AccelerateTowardsMouse/NOTES.md)).

Note: acceleration is no longer set in the constructor, but **every frame** in `update()`.

```java
// acceleration.mult(0.5);          // (a) scale to a constant value
// acceleration.mult(random(2));    // (b) scale to a random value
```

Because the random vector has length 1, you can easily give it a size. The book shows both options; they are commented out in the sketch. Uncomment one at a time and compare.

The constructor isn't in the book for this example; I used the one from Example 1.8 (at rest in the center, topspeed 10).

## Key idea

**Acceleration is any change in velocity**: faster, slower, *or a change of direction*. Acceleration is how you **steer** an object. That idea returns in every chapter after this.

## Things to try

- Try option (a), then (b). Which looks more alive?
- Make the acceleration smaller, e.g. `mult(0.1)`, and the topspeed 3. Does it look more like a slowly drifting creature?

## Related exercise (do it yourself!)

- **Exercise 1.6:** make the acceleration follow Perlin noise (see Introduction section I.6 and [Example I.5](../../../00_Introduction/sketches/Example_I_5_NoiseWalk/NOTES.md)).

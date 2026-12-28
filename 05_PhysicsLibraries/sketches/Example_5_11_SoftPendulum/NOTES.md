# Example 5.11: Soft swinging pendulum

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.18 Connected Systems Part I: String (PhysicsLibraries.pdf, pages 62-65).
Files: [Example_5_11_SoftPendulum.pde](Example_5_11_SoftPendulum.pde) (main), [Particle.pde](Particle.pde) (same as Example 5.10).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_11_SoftPendulum
```

**Needs the toxiclibs library.**

## What it does

A **string** hangs from a fixed point at the top center, with a ball at its end. It starts lying horizontally, then falls and swings like a soft pendulum, curving and whipping as it goes. **Hold the mouse down** to grab the ball and swing it.

(The book shows the pieces; the full version with mouse dragging is from the chapter download. I start the string at the window's center, going right.)

## From one spring to many

Two particles + one spring was the building block. Connect many, and you get **soft bodies**:
- a line of particles → a **string**
- a grid → a **cloth**
- a custom layout → a squishy character

## Building the string

```java
for (int i = 0; i < numPoints; i++) {
  Particle particle = new Particle(new Vec2D(width/2 + i*len, 10));  // len apart
  physics.addParticle(particle);   // to the world...
  particles.add(particle);         // ...and to our own list

  if (i != 0) {                    // connect i to i-1
    Particle previous = particles.get(i-1);
    physics.addSpring(new VerletSpring2D(particle, previous, len, strength));
  }
}
particles.get(0).lock();           // hang it from the first particle
```

- Our own list is redundant (the world has one too), but with several strings it tells us which particles belong to which string. Same reason as in Box2D.
- Particle 0 has nobody before it, so `if (i != 0)`.
- The rest length equals the starting spacing, so the springs start relaxed.

## Drawing

```java
beginShape();
for (Particle p : particles) {
  vertex(p.x, p.y);       // each particle is one point of the line
}
endShape();
tail.display();           // only the last one gets a circle: the bob
```

## Compare with Chapter 3

The pendulum of [Example 3.10](../../../03_Oscillation/sketches/Example_3_10_Pendulum/NOTES.md) had a rigid arm and needed `sin(angle)` and angular acceleration. Here there are no angles at all: just gravity and 19 springs, and the swinging appears by itself.

## Key idea

**A string = particles in a row, each connected to the previous one by a spring, the first one locked.**

## Things to try

- `strength = 0.01` (rubbery) or `1.0` (almost a chain).
- 50 points with `len = 4`.
- Lock the middle particle instead of the first.

## Related exercise (do it yourself!)

- **Exercise 5.13:** a hanging cloth: a grid of particles, each connected to its right and bottom neighbor.

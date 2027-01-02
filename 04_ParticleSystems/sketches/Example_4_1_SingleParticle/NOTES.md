# Example 4.1: A single particle

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.1 Why We Need Particle Systems and 4.2 A Single Particle (ParticleSystems.pdf, pages 1-7).
Files: [Example_4_1_SingleParticle.pde](Example_4_1_SingleParticle.pde) (main), [Particle.pde](Particle.pde) (class).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_1_SingleParticle
```

## What it does

One small dot starts near the top, flies off in a random direction (a bit left or right, a bit up), falls back down with gravity and **fades out**. Once it is invisible, the console prints `Particle dead!` (every frame from then on, because nothing removes the particle yet).

## What is a particle system?

"A collection of many many minute particles that together represent a fuzzy object" (William Reeves, who coined the term for *Star Trek II*, 1982). Fire, smoke, waterfalls, fog, sparks. Particles are **born**, **move**, and **die**.

The real reason the chapter matters: from now on almost every chapter works with **many objects**, in a flexible number. This chapter teaches how to organize that.

## The Particle is a Mover with a lifespan

The Particle is the Mover from Chapter 2 (location, velocity, acceleration) with one new idea:

```java
float lifespan = 255.0;   // in the constructor
lifespan -= 2.0;          // in update()
```

- **Why 255?** So it can double as the **alpha** (transparency): `fill(0, lifespan)`. When the particle "dies", it has also faded away. 255 / 2 ≈ 128 frames of life.
- **Why die at all?** An emitter keeps making new particles. If they never die, the number grows forever and the sketch grinds to a halt. Old ones must die so new ones can be born.

```java
boolean isDead() {
  if (lifespan < 0.0) {
    return true;
  } else {
    return false;
  }
}
```

A function that answers a yes/no question. Later the ParticleSystem asks every particle this to decide whom to remove. (Shorter version: `return lifespan < 0.0;`.)

## Other details

- **`run()`** just calls `update()` and `display()`: a convenience.
- **`location = l.get();`** makes a copy. Later many particles get the *same* origin PVector; without the copy they would all share (and move) one location.
- The acceleration (0, 0.05) is constant and is never reset: a fake gravity for now. Example 4.6 fixes that with real forces.

## Key idea

**A particle = a Mover that dies.** `lifespan` counts down, doubles as alpha, and `isDead()` reports when it's over.

## Things to try

- Make `lifespan -= 0.5`. Then 10.
- Give it a different start velocity, e.g. `random(-3, 3)` sideways.
- Press the run button a few times: every run the particle goes a different way.

## Related exercises (do them yourself!)

- **Exercise 4.1:** give the particle an `applyForce()` function.
- **Exercise 4.2:** add angular velocity (rotation) and make your own non-circle particle design.

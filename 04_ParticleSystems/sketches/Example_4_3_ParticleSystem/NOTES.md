# Example 4.3: Simple Single Particle System

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.4 The Particle System Class (ParticleSystems.pdf, pages 13-16).
Files: [Example_4_3_ParticleSystem.pde](Example_4_3_ParticleSystem.pde) (main), [ParticleSystem.pde](ParticleSystem.pde) (class), [Particle.pde](Particle.pde) (class, same as Example 4.1).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_3_ParticleSystem
```

## What it does

Looks exactly like [Example 4.2](../Example_4_2_ArrayListParticles/NOTES.md): the same little fountain. The difference is all in the code organization.

## Moving the list into a class

Everything about the list (the ArrayList, adding, the Iterator loop) moves out of the main tab into a **ParticleSystem** class. The main tab becomes:

```java
ParticleSystem ps;

void setup() {
  size(200, 200);
  ps = new ParticleSystem(new PVector(width/2, 50));
}

void draw() {
  background(255);
  ps.run();
  ps.addParticle();
}
```

No single particle is mentioned, yet the screen is full of them. That's the goal the chapter set at the start.

**Why bother?**
- The main tab stays clean and short.
- You can now easily have **more than one** particle system (next example).

## The ParticleSystem class

- `ArrayList<Particle> particles`: the list.
- `PVector origin`: the **emitter**, where particles are born. Set in the constructor (with `get()`, a copy).
- `addParticle()`: `particles.add(new Particle(origin));`
- `run()`: the Iterator loop from Example 4.2.

## Two small book fixes

- The book's main tab says `new ParticleSystem(1, new PVector(...))`, but the constructor only takes a PVector. I left out the `1`.
- The book's class uses a raw `ArrayList` (no `<Particle>`). Then `it.next()` returns an `Object` and you'd need a cast. With generics, `ArrayList<Particle>`, it just works.

## Key idea

**A class that manages a list of objects.** The main program talks to the system, and the system talks to the particles.

## Things to try

- Change the origin to `new PVector(width/2, height/2)`.
- Make two systems, `ps1` and `ps2`, at different places.

## Related exercises (do them yourself!)

- **Exercise 4.3:** make the origin move: follow the mouse, or give it its own velocity and acceleration.
- **Exercise 4.4:** the Asteroids ship from Exercise 3.5, with particles coming out of its thrusters when it thrusts.

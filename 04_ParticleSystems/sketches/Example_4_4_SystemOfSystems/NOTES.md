# Example 4.4: System of systems

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.5 A System of Systems (ParticleSystems.pdf, pages 15-17).
Files: [Example_4_4_SystemOfSystems.pde](Example_4_4_SystemOfSystems.pde) (main), [ParticleSystem.pde](ParticleSystem.pde) and [Particle.pde](Particle.pde) (classes, same as Example 4.3).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_4_SystemOfSystems
```

## What it does

The window starts **empty**. Click somewhere: a fountain appears there. Click again: another one. Every fountain keeps running.

## A list of lists

A particle system is a collection of particles. But a particle system is itself an **object**, so we can have a collection of particle systems too. (An organ is a system of cells, a body a system of organs, a city a system of bodies…)

```java
ArrayList<ParticleSystem> systems;          // the type is now ParticleSystem!

void mousePressed() {
  systems.add(new ParticleSystem(new PVector(mouseX, mouseY)));
}

void draw() {
  background(255);
  for (ParticleSystem ps : systems) {
    ps.run();
    ps.addParticle();
  }
}
```

- `mousePressed()` is called by Processing once per click: it adds a new system at the mouse.
- In `draw()` we **don't delete** systems, so the **enhanced for loop** is fine here.
- The classes didn't change at all. That's the payoff of putting the list in a class in Example 4.3.

## Key idea

**An ArrayList can hold any object, also objects that hold their own ArrayLists.** Two levels: systems → particles.

## Things to try

- Click 20 times. Does it slow down? (Each fountain keeps about 128 particles alive.)
- Use `mouseDragged()` instead of `mousePressed()`.

## Related exercises (do them yourself!)

- **Exercise 4.5:** let each particle system die: when a system has no particles left, remove it from `systems`. (Hint: what has to happen first so that a system *can* become empty? And which loop do you need to remove safely?)
- **Exercise 4.6:** an object that shatters into many small particles, for example when you click on it.

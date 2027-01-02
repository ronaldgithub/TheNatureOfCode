# Example 4.6: Particle system with forces

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.11 Particle Systems with Forces (ParticleSystems.pdf, pages 31-35).
Files: [Example_4_6_ParticleSystemForces.pde](Example_4_6_ParticleSystemForces.pde) (main), [ParticleSystem.pde](ParticleSystem.pde), [Particle.pde](Particle.pde).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_6_ParticleSystemForces
```

## What it does

The fountain again, now **white dots on gray**, falling a bit faster. It looks almost the same, but the falling now comes from a real force.

## A step back, fixed

While organizing the code, our Particle lost what we learned in Chapter 2:

```java
acceleration = new PVector(0, 0.05);   // constant, set once
// and update() never cleared the acceleration
```

Back to **Newton's second law and force accumulation**:

```java
float mass = 1;

void applyForce(PVector force) {
  PVector f = force.get();   // copy!
  f.div(mass);
  acceleration.add(f);
}

void update() {
  velocity.add(acceleration);
  location.add(velocity);
  acceleration.mult(0);      // clear for the next frame
  lifespan -= 2.0;
}
```

**Why `force.get()`?** The same gravity PVector goes to *every* particle. If one particle did `force.div(mass)` on the original, it would change the force for all the others. (The Chapter 2 version used `PVector.div(force, mass)`, which also makes a new vector.)

## Who applies the force?

In `draw()` we only have `ps`, not the particles. So we apply the force **to the system**, and the system passes it on:

```java
// main tab
PVector gravity = new PVector(0, 0.1);
ps.applyForce(gravity);

// ParticleSystem
void applyForce(PVector f) {
  for (Particle p : particles) {
    p.applyForce(f);
  }
}
```

It almost seems silly, but it's right: the system is the **manager** of the particles, so you talk to the particles through it. And no deleting happens here, so the enhanced loop is fine.

## Key idea

**Particles get `applyForce()` like Movers; the system has an `applyForce()` that hands the force to every particle.**

## Things to try

- Add wind: `ps.applyForce(new PVector(0.05, 0));`.
- Give each particle a random mass, `random(0.5, 3)`. Does gravity still pull them all the same? (Look back at Example 2.3.)
- Make gravity point up (negative y). Now it's a fountain upside down... or smoke?

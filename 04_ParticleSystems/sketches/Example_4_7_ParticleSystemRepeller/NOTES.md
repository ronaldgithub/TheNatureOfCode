# Example 4.7: ParticleSystem with repeller

Book: *The Nature of Code* (1st ed.), Chapter 4 Particle Systems, 4.12 Particle Systems with Repellers (ParticleSystems.pdf, pages 36-41).
Files: [Example_4_7_ParticleSystemRepeller.pde](Example_4_7_ParticleSystemRepeller.pde) (main), [ParticleSystem.pde](ParticleSystem.pde), [Repeller.pde](Repeller.pde), [Particle.pde](Particle.pde) (same as Example 4.6).

```powershell
Invoke-Sketch 04_ParticleSystems\sketches\Example_4_7_ParticleSystemRepeller
```

## What it does

The fountain of Example 4.6 with a white circle just below and left of it. Falling particles that come near the circle are **pushed away** and flow around it, like water around a rock.

## Gravity vs. a repeller

- **Gravity**: the same vector for every particle. Calculate once, give it to all.
- **Repeller**: the force depends on **where each particle is** (direction and distance). It must be calculated **per particle**.

So the system gets a second function. It takes a **Repeller object** instead of a PVector:

```java
void applyForce(PVector f) {          // same force for all
  for (Particle p : particles) {
    p.applyForce(f);
  }
}

void applyRepeller(Repeller r) {      // a custom force per particle
  for (Particle p : particles) {
    PVector force = r.repel(p);
    p.applyForce(force);
  }
}
```

## repel(): attract() turned around

The Repeller is the Attractor of Example 2.6, with the sign flipped:

```java
PVector dir = PVector.sub(location, p.location);  // particle → repeller
float d = dir.mag();
dir.normalize();
d = constrain(d, 5, 100);
float force = -1 * strength / (d * d);            // -1: push, not pull
dir.mult(force);
```

- Strength falls off with **1/d²**, just like gravity: close = strong, far = weak.
- `constrain(d, 5, 100)`: never closer than 5 (no gigantic forces), never further than 100 (always a tiny bit of push).
- Here the formula uses one `strength` (100) instead of G × m1 × m2.

## Notice what did NOT change

**The Particle class.** A particle doesn't need to know about repellers, gravity or anything in its world. It just has location, velocity, acceleration and `applyForce()`. All the knowledge about the environment lives in the system and the repeller.

## Key idea

**A force that differs per particle is calculated in a loop: `force = repeller.repel(p)` for every p.** The Particle stays the same.

## Things to try

- Put the repeller right under the origin: `new Repeller(width/2, height/2)`.
- Make `strength` 500, or negative (−100). What does a negative repeller do?
- Let the repeller follow the mouse (set `repeller.location` in `draw()`).

## Related exercises (do them yourself!)

- **Exercise 4.9:** many repellers, in an array or ArrayList.
- **Exercise 4.10:** a particle system where every particle responds to every other particle (think of Example 2.8; Chapter 6 comes back to this).

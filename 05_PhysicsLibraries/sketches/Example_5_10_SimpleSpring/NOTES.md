# Example 5.10: Simple Spring with toxiclibs

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.14 to 5.17 (PhysicsLibraries.pdf, pages 51-62).
Files: [Example_5_10_SimpleSpring.pde](Example_5_10_SimpleSpring.pde) (main), [Particle.pde](Particle.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_10_SimpleSpring
```

**Needs the toxiclibs library**: *Sketch → Import Library → Manage Libraries*, search "toxiclibs".

## What it does

A gray circle hangs from a locked circle at the top on a spring (the line). It bounces and settles. **Hold the mouse down** to drag the bottom circle around; let go and it springs back and swings. The same behavior as [Example 3.11](../../../03_Oscillation/sketches/Example_3_11_Spring/NOTES.md), but now the library does the work.

## Interlude: integration (5.14)

- **Velocity** = how location changes over time (its *derivative*). **Acceleration** = how velocity changes.
- Going back (acceleration → velocity → location) is **integration**.
- Our `velocity.add(acceleration); location.add(velocity);` is **Euler integration**: simple, but a bit inaccurate because it jumps in steps instead of moving continuously.
- Box2D uses *symplectic Euler* (slightly better). toxiclibs uses **Verlet integration**: it doesn't store a velocity at all; it works it out from *where the particle was* and *where it is now*. Very fast and very stable for particles connected by springs.

## Box2D or toxiclibs?

| | Box2D | toxiclibs VerletPhysics |
|---|---|---|
| collisions | yes | **no** |
| 3D | no | yes |
| attraction/repulsion | no | yes |
| springs | yes | yes |
| revolute, motors, friction | yes | no |

**Collisions → Box2D. Lots of particles with springs, attraction, repulsion → toxiclibs.**

And toxiclibs works **in pixels**, in Processing's coordinate system. No conversions!

## The parts

| Box2D | toxiclibs |
|---|---|
| World | `VerletPhysics2D` |
| Body | `VerletParticle2D` |
| Shape, Fixture | (none) |
| Joint | `VerletSpring2D` |
| Vec2 | `Vec2D` (`addSelf()`, `magnitude()`, ...) |

```java
physics = new VerletPhysics2D();
physics.addBehavior(new GravityBehavior2D(new Vec2D(0, 0.5)));
physics.setWorldBounds(new Rect(0, 0, width, height));
...
physics.update();    // in draw(), like box2d.step()
```

(The book writes `GravityBehavior`; for 2D it's `GravityBehavior2D`.)

## The Particle: inheritance pays off

Instead of a Particle that *has* a VerletParticle2D, our Particle **is** one:

```java
class Particle extends VerletParticle2D {
  Particle(Vec2D loc) { super(loc); }
  void display() { ellipse(x, y, 16, 16); }    // x and y are inherited!
}
```

And by **polymorphism**, `physics.addParticle()` (which expects a VerletParticle2D) happily accepts our Particle. Chapter 4 pays off.

## The spring

```java
VerletSpring2D spring = new VerletSpring2D(p1, p2, 80, 0.01);  // rest length, strength
physics.addParticle(p1);
physics.addParticle(p2);
physics.addSpring(spring);     // everything must be added to the world!
```

`p1.lock()` fixes a particle in place (like a STATIC body).

## Moving a particle by hand

In Box2D, setting a position breaks the physics. In toxiclibs it's fine: lock, move, unlock.

```java
p2.lock();
p2.x = mouseX;
p2.y = mouseY;
p2.unlock();
```

## Key idea

**toxiclibs = particles and springs in pixel coordinates, Verlet integration, no collisions. Extend `VerletParticle2D` to make your own particle.**

## Things to try

- Strength 0.001 (very soft) and 0.5 (stiff).
- Rest length 20 or 150.
- Unlock p1 too. What happens?
- Gravity sideways: `new Vec2D(0.2, 0.5)`.

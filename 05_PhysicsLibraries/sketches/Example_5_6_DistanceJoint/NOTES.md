# Example 5.6: DistanceJoint

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.11 Feeling Attached: Box2D Joints (PhysicsLibraries.pdf, pages 35-37).
Files: [Example_5_6_DistanceJoint.pde](Example_5_6_DistanceJoint.pde) (main), [Pair.pde](Pair.pde), [Particle.pde](Particle.pde), [Boundary.pde](Boundary.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_6_DistanceJoint
```

## What it does

**Click** to drop a pair of circles connected by a line. They fall together and bounce and roll like a little dumbbell, always staying 32 pixels apart.

(The book shows the Pair class; the main tab, Particle and Boundary follow the web version and Example 5.2.)

## Joints

A joint connects two bodies. Same rhythm as bodies and fixtures:

1. Have two bodies ready.
2. **Define** the joint (a `...JointDef`).
3. **Configure** it: which bodies, where, how long, how stiff.
4. **Create** it with `box2d.world.createJoint()`.

## The DistanceJoint

Keeps two bodies at a fixed distance, like a rod or a spring:

```java
DistanceJointDef djd = new DistanceJointDef();
djd.bodyA = p1.body;
djd.bodyB = p2.body;
djd.length = box2d.scalarPixelsToWorld(len);   // a length: scalar
djd.frequencyHz = 0;      // 0 = rigid. Try 1..5 for springy
djd.dampingRatio = 0;     // 0..1: how quickly the springiness dies out

DistanceJoint dj = (DistanceJoint) box2d.world.createJoint(djd);
```

- `createJoint()` returns a general `Joint`, so we cast it to `DistanceJoint`.
- The two circles start at **almost** the same place (`random(-1, 1)`). Exactly the same place gives trouble: in which direction should the joint push them apart?
- The joint itself has **no shape**: it doesn't collide. The line is just drawn by us.
- Joints need one more import: `import org.jbox2d.dynamics.joints.*;`.

## The Particle

A circle body: a `CircleShape` with `cs.m_radius = box2d.scalarPixelsToWorld(r)`. The line from the center to the edge in `display()` lets you see it rotate.

## Removing

`Pair.done()` removes both bodies when both circles have fallen out of the window (not in the book).

## Key idea

**JointDef → configure (bodies, length, frequency, damping) → `createJoint()`.** A DistanceJoint keeps two bodies at a set distance: rigid, or springy with `frequencyHz`.

## Things to try

- `frequencyHz = 3` and `dampingRatio = 0.1`. Springy!
- Make `len` 100.
- Connect three particles in a triangle.

## Related exercise (do it yourself!)

- **Exercise 5.6:** a bridge: a row of circles connected with distance joints, the two ends fixed. Play with the springiness. (Mind the gaps: joints have no geometry.)

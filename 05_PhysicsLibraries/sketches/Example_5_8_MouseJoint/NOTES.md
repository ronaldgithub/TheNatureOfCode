# Example 5.8: MouseJoint demonstration

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.11 Feeling Attached: Box2D Joints (PhysicsLibraries.pdf, pages 41-45).
Files: [Example_5_8_MouseJoint.pde](Example_5_8_MouseJoint.pde) (main), [Box.pde](Box.pde), [Spring.pde](Spring.pde), [Boundary.pde](Boundary.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_8_MouseJoint
```

## What it does

A square in a room with black walls. It drops to the floor. **Click on the square and drag**: a line appears and the square is pulled toward the mouse like on a rubber band. It swings and bumps against the walls. Let go and it falls again.

(The book shows the main tab; Box and Spring follow the web version. The walls are my addition, so the box can't fall out of the window.)

## Why not just set the position?

You could teleport a body to the mouse with `body.setTransform(...)`. But that **breaks the physics**: Box2D computes motion from forces and velocities, and teleporting has no velocity. The collisions go strange.

Instead: tie a rope to the body and **pull**. That's a **MouseJoint**.

## The MouseJoint

```java
MouseJointDef md = new MouseJointDef();
md.bodyA = box2d.getGroundBody();   // "the ground": think of it as the window itself
md.bodyB = box.body;
md.target.set(box2d.coordPixelsToWorld(x, y));
md.maxForce = 1000.0 * box.body.m_mass;
md.frequencyHz = 5.0;    // springiness
md.dampingRatio = 0.9;
mouseJoint = (MouseJoint) box2d.world.createJoint(md);
```

Every frame the target moves to the mouse:

```java
mouseJoint.setTarget(box2d.coordPixelsToWorld(mouseX, mouseY));
```

## Who does what

- **Box**: holds the body. New: `contains(x, y)` asks the fixture with `testPoint()` whether a point is inside the shape (also works when the box is rotated).
- **Spring**: manages the MouseJoint. It's `null` until you click.
  - `bind()` creates the joint (in `mousePressed()`, only if the mouse is on the box).
  - `update()` moves the target.
  - `destroy()` removes the joint (in `mouseReleased()`).
  - `display()` draws a line between the two anchor points.

## Kinematic bodies: the alternative

A **KINEMATIC** body is moved by setting its velocity yourself:

```java
Vec2 v = target.sub(body.getWorldCenter());
body.setLinearVelocity(v);
```

But kinematic bodies don't collide with static or other kinematic bodies. For dragging things around a world with walls, the MouseJoint is usually the better choice.

## Key idea

**Don't teleport a Box2D body: pull it with a MouseJoint (ground body + target).** Create it on press, update the target each frame, destroy it on release.

## Things to try

- `frequencyHz = 1` (a lazy rubber band), or `20` (a stiff stick).
- `maxForce = 10 * box.body.m_mass`. Can you still lift the box?
- Make the box bigger, or make several boxes.

## Related exercises (do them yourself!)

- **Exercise 5.8:** move a body with a mouse joint by something other than the mouse: Perlin noise, keys, or an Arduino.
- **Exercise 5.9:** the same, but with a kinematic body.

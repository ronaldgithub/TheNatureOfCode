# Example 5.5: Multiple shapes on one body

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.10 Complex Forms (PhysicsLibraries.pdf, pages 30-35).
Files: [Example_5_5_MultipleShapes.pde](Example_5_5_MultipleShapes.pde) (main), [Lollipop.pde](Lollipop.pde), [Boundary.pde](Boundary.pde) (same as Example 5.2).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_5_MultipleShapes
```

## What it does

**Click** to drop a little "lollipop" (or a stick figure with a big head): a thin rectangle with a circle on top. It falls, lands, tips over and rolls as **one** object.

(The main tab follows Example 5.2. The sizes w = 8, h = 24, r = 8 come from the web version.)

## Several shapes, one body

Repeat the shape steps for each shape, and attach them all to the same body:

```java
PolygonShape ps = new PolygonShape();             // shape 1: the stick
ps.setAsBox(box2d.scalarPixelsToWorld(w/2), box2d.scalarPixelsToWorld(h/2));

CircleShape cs = new CircleShape();               // shape 2: the head
cs.m_radius = box2d.scalarPixelsToWorld(r);

body.createFixture(ps, 1.0);
body.createFixture(cs, 1.0);
```

This is also how to make **concave** shapes: glue convex pieces together.

## The offset

By default every shape sits **at the body's center**: the circle would be in the middle of the stick. Move it up with its local position `m_p`:

```java
Vec2 offset = new Vec2(0, -h/2);             // pixels: up by half the stick
offset = box2d.vectorPixelsToWorld(offset);  // a vector, not a location
cs.m_p.set(offset.x, offset.y);
```

## Draw exactly what you told Box2D

```java
rect(0, 0, w, h);
ellipse(0, -h/2, r*2, r*2);    // the SAME offset
```

If you drew the circle at `(0, h/2)` (at the bottom), you'd get **no error at all**. But the collisions would look wrong: things would bump into an invisible head at the top. Box2D only knows what you told it. Drawing and physics only match if *you* keep them the same.

## Key idea

**One body can have many shapes, each with its own offset (`m_p`). Draw them with exactly the same sizes and offsets.**

## Things to try

- Put the circle at the bottom: `new Vec2(0, h/2)` in both places.
- Now break it on purpose: change it only in `display()`.
- Add a third shape: a second circle, or a box as feet.

## Related exercise (do it yourself!)

- **Exercise 5.5:** your own little alien from several shapes (try several polygons for a concave form). Think of the shapes as a skeleton, and draw whatever you like on top.

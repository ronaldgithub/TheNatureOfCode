# Example 5.4: Polygon shapes

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.10 Complex Forms (PhysicsLibraries.pdf, pages 28-30).
Files: [Example_5_4_PolygonShapes.pde](Example_5_4_PolygonShapes.pde) (main), [CustomShape.pde](CustomShape.pde), [Boundary.pde](Boundary.pde) (same as Example 5.2).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_4_PolygonShapes
```

## What it does

**Click** to drop an irregular four-sided shape. It falls, lands on a corner, tips over and rolls realistically, and stacks against the others.

(The main tab and boundaries follow Example 5.2, with one shape per click.)

## A polygon from your own vertices

`setAsBox()` was a shortcut. A PolygonShape can also be **any list of points**:

```java
Vec2[] vertices = new Vec2[4];
vertices[0] = box2d.vectorPixelsToWorld(new Vec2(-15, 25));
vertices[1] = box2d.vectorPixelsToWorld(new Vec2(15, 0));
vertices[2] = box2d.vectorPixelsToWorld(new Vec2(20, -15));
vertices[3] = box2d.vectorPixelsToWorld(new Vec2(-10, -10));

PolygonShape ps = new PolygonShape();
ps.set(vertices, vertices.length);
```

- The points are **relative to the body's center**, so they're vectors (offsets), not locations: `vectorPixelsToWorld()` (scale and flip y, but no shifting to the window center).
- Two rules:
  1. **Counterclockwise order** (thinking in pixels). After flipping y they're clockwise for Box2D.
  2. **Convex only!** No dents (every inside angle ≤ 180°). Box2D can't do collisions for concave shapes. For those you combine several convex shapes (next example).

## Drawing: ask Box2D for the vertices

```java
Fixture f = body.getFixtureList();            // the fixture on the body
PolygonShape ps = (PolygonShape) f.getShape(); // the shape in the fixture
...
for (int i = 0; i < ps.getVertexCount(); i++) {
  Vec2 v = box2d.vectorWorldToPixels(ps.getVertex(i));
  vertex(v.x, v.y);
}
endShape(CLOSE);
```

The `(PolygonShape)` cast is needed because a fixture can hold any kind of shape.

## Key idea

**PolygonShape from your own vertices: relative to the center, counterclockwise, convex.**

## Things to try

- Swap two vertices so the order is wrong. What happens?
- Make a concave shape (a dent). Do the collisions still look right?
- Make a triangle (3 vertices) or a hexagon (6). (Box2D allows up to 8.)

## Related exercise (do it yourself!)

- **Exercise 5.4:** design your own polygon. (The book says "concave" there, but it means *convex*.)

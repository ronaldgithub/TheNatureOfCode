# Example 5.3: ChainShape with three hard-coded vertices

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.9 A Curvy Boundary (PhysicsLibraries.pdf, pages 24-27).
Files: [Example_5_3_ChainShape.pde](Example_5_3_ChainShape.pde) (main), [Surface.pde](Surface.pde), [Box.pde](Box.pde) (same as Example 5.2).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_3_ChainShape
```

## What it does

A thin black line across the window: flat on the left half, sloping up on the right. Hold the mouse down to drop boxes on it. They land, and the ones on the slope **slide and tumble down**.

(The book's main tab only draws the surface. I added the falling boxes from Example 5.2 so you can see it working.)

## A ChainShape

For a fixed surface that isn't a rectangle: a **ChainShape**, a series of connected points (a polyline). Same recipe as always:

```java
ChainShape chain = new ChainShape();

Vec2[] vertices = new Vec2[surface.size()];
for (int i = 0; i < vertices.length; i++) {
  vertices[i] = box2d.coordPixelsToWorld(surface.get(i));   // convert each point
}
chain.createChain(vertices, vertices.length);

BodyDef bd = new BodyDef();               // no position, no type needed:
Body body = box2d.world.createBody(bd);   // the vertices say where, STATIC is default
body.createFixture(chain, 1);
```

- The vertices are world **locations**, so `coordPixelsToWorld()`.
- A shape only exists in Box2D when it's **attached to a body**, even if it never moves.
- (For a closed loop there is `createLoop()` instead.)

## Keeping our own list

The Surface also keeps the points in pixels in its own `ArrayList<Vec2>`. Redundant (Box2D has them too), but then `display()` is simply `beginShape()`, `vertex()` for each point, `endShape()`. No need to ask Box2D and convert back.

## Key idea

**ChainShape = a fixed line through a list of points.** Convert every point to world coordinates, attach it to a (static) body, and draw it from your own pixel list.

## Things to try

- Add more points to make a bumpy road.
- Make the right side slope down instead of up.
- What happens with a very steep slope?

## Related exercise (do it yourself!)

- **Exercise 5.3:** make the ChainShape out of a sine wave (Chapter 3, Waves). Then try Perlin noise.

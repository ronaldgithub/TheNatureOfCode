# Example 5.2: Falling boxes hitting boundaries

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.4 to 5.8 (PhysicsLibraries.pdf, pages 8-23).
Files: [Example_5_2_BoxesBoundaries.pde](Example_5_2_BoxesBoundaries.pde) (main), [Box.pde](Box.pde), [Boundary.pde](Boundary.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_2_BoxesBoundaries
```

## What it does

Hold the mouse down: boxes appear at the mouse, **fall**, hit two black platforms, **tumble, bounce and pile up**. Boxes that fall off a platform drop out of the window and are removed. We never wrote a line of collision code.

(Spoiler: this is the answer to Exercise 5.2.)

## Step 1: a world (main tab)

```java
import shiffman.box2d.*;
import org.jbox2d.common.*;            // Vec2
import org.jbox2d.dynamics.*;          // Body, BodyDef, BodyType, Fixture...
import org.jbox2d.collision.shapes.*;  // PolygonShape, CircleShape...

Box2DProcessing box2d;

box2d = new Box2DProcessing(this);
box2d.createWorld();      // default gravity (0, -10): negative y = DOWN in Box2D

box2d.step();             // in draw(): move the world forward in time
```

Without `step()` nothing ever moves.

## Step 2: every Box gets a body

The Box no longer has x and y. It says: "I hereby give command of my position to Box2D."

**Make a body** (5 steps, always the same):

```java
BodyDef bd = new BodyDef();                           // 1. define the body
bd.type = BodyType.DYNAMIC;                           //    moves, collides, feels forces
bd.position.set(box2d.coordPixelsToWorld(x, y));      //    CONVERT!
body = box2d.createBody(bd);                          // 2. create it

PolygonShape ps = new PolygonShape();                 // 3. define a shape
ps.setAsBox(box2d.scalarPixelsToWorld(w/2),           //    HALF width/height
            box2d.scalarPixelsToWorld(h/2));

FixtureDef fd = new FixtureDef();                     // 4. a fixture
fd.shape = ps;
fd.density = 1;        // → mass
fd.friction = 0.3;     // 0..1
fd.restitution = 0.5;  // bounciness, 0..1

body.createFixture(fd);                               // 5. attach
```

- Anything you make in Box2D, you first make a **definition** of (BodyDef, FixtureDef, JointDef).
- `coord...` converts a **location** (shifts the origin, flips y). `scalar...` converts a **size** (only scales).
- `setAsBox()` wants **half** the width and height: the distance from center to edge.

Body types: **DYNAMIC** (fully simulated), **STATIC** (never moves), **KINEMATIC** (you set its velocity yourself).

**Draw it** by asking the body:

```java
Vec2 pos = box2d.getBodyPixelCoord(body);   // where are you, in pixels?
float a = body.getAngle();                  // how are you rotated?
translate(pos.x, pos.y);
rotate(-a);                                 // Box2D rotates the other way
rect(0, 0, w, h);
```

## Step 3: fixed boundaries

The Boundary is the same recipe with `bd.type = BodyType.STATIC;`. Since it never moves, it can be drawn with its own x, y, w, h. It uses the shortcut `b.createFixture(ps, 1)` (shape + density, default friction).

## Removing bodies

When a box leaves the window, `done()` calls `box2d.destroyBody(body)` and the box is removed from the list (looping backwards, as in Chapter 4). It must leave **both** lists: Box2D's world and our ArrayList. (`done()` isn't in the book, but its `killBody()` is.)

## Key idea

**Our object holds a Box2D body. Build it with BodyDef → Body → Shape → Fixture, converting pixels to world. Draw it by asking Box2D for its position and angle.** What you draw must match the shape you gave Box2D.

## Things to try

- `box2d.setGravity(0, -20);` or `(0, 10)` in `setup()`.
- Change `restitution` to 0.9. Then `friction` to 0.
- Make the boxes random sizes, e.g. `w = random(8, 32)`.
- Comment out `box2d.step()`.

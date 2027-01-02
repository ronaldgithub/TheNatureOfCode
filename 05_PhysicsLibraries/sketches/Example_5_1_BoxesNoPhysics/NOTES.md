# Example 5.1: A comfortable and cozy Processing sketch that needs a little Box2D

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.1 to 5.7 (PhysicsLibraries.pdf, pages 1-18; the sketch itself is on pages 16-18).
Files: [Example_5_1_BoxesNoPhysics.pde](Example_5_1_BoxesNoPhysics.pde) (main), [Box.pde](Box.pde) (class).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_1_BoxesNoPhysics
```

## What it does

**No physics yet.** Hold the mouse button and drag: a trail of little gray squares appears, and they just stay where you made them. This is the plain Processing starting point that the next example hands over to Box2D.

## Why a physics library?

Chapters 1-4 skipped one big thing: **collisions**. Two questions:
1. Are two shapes touching? (For circles: distance < sum of the radii. For rotated polygons: much harder.)
2. What are their velocities *after* the collision?

Box2D (Erin Catto, 2006, used in *Angry Birds*) solves both for any shape. Rule of thumb: if your idea contains the words **collision**, **joint**, **hinge**, **motor**, it's probably time for Box2D.

But: you need Chapters 1-4 to even read the documentation. And a library adds its own overhead, as you'll see.

## Box2D thinks in meters, not pixels

Box2D is a **real physics engine**: meters, kilograms, seconds. It knows nothing about pixels.

| | Processing | Box2D |
|---|---|---|
| origin (0,0) | top left | center |
| positive y | down | **up** |
| units | pixels | meters |

So the pattern for every Box2D sketch is:
- **setup**: create things in pixels → **convert to the Box2D world**.
- **draw**: ask Box2D where everything is → **convert back to pixels** → draw.

The library helps with functions like `coordPixelsToWorld()`, `coordWorldToPixels()`, `scalarPixelsToWorld()`, `scalarWorldToPixels()`.

## The core elements

1. **World**: manages the whole simulation.
2. **Body**: has a location and velocity (it's our Mover!), but no shape.
3. **Shape**: the collision geometry (polygon, circle, ...).
4. **Fixture**: attaches a shape to a body, with density, friction, restitution (bounce).
5. **Joint**: connects two bodies.
6. **Vec2**: Box2D's own vector. Same ideas as PVector, different names:

| PVector | Vec2 |
|---|---|
| `a.add(b)` | `a.addLocal(b)` |
| `PVector.add(a, b)` | `a.add(b)` (returns a new one) |
| `a.mult(n)` | `a.mulLocal(n)` |
| `a.mag()` | `a.length()` |

"Local" = change this vector itself.

## Library name

The book uses a helper called **PBox2D**. Its successor, the library you have installed (*Box2D for Processing*), calls the class **`Box2DProcessing`**, with `import shiffman.box2d.*;`. Same functions, new name. All the Chapter 5 sketches use the new name.

## This sketch

Nothing new: an `ArrayList<Box>`, a Box with x, y, w, h, and a `display()` with `rect()`. Exactly like Chapter 4.

## Key idea

**Box2D = a magic box for collisions, but it lives in meters with y pointing up. You always convert pixels ↔ world.**

## Related exercises (do them yourself!)

- **Exercise 5.1:** fill in `cs.m_radius = ____;` for a circle shape. (Think: is a radius a location or a size? Which helper function fits?)
- **Exercise 5.2:** turn *this* sketch into a Box2D sketch (the book's "box2d_exercise"; your library also has it under *File → Examples → Contributed Libraries → Box2D for Processing*). Try it yourself before you look at Example 5.2!

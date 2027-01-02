# Example 1.2: Bouncing ball with PVectors!

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.3 Vector Addition (Vectors.pdf, pages 7-10).
File: [Example_1_2_BouncingBallVectors.pde](Example_1_2_BouncingBallVectors.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_2_BouncingBallVectors
```

## What it does

The same bouncing ball as [Example 1.1](../Example_1_1_BouncingBallNoVectors/NOTES.md), now written with two `PVector` objects instead of four floats. (The starting velocity is different: (2.5, 5) instead of (1, 3.3), so it moves faster and at another angle.)

## Vector addition

Notation in the book: a vector gets an arrow on top (**u⃗**), a plain number is a **scalar** (x).

To add two vectors, add the x's and add the y's:

```
w = u + v      →   wx = ux + vx
                   wy = uy + vy

u = (5, 2), v = (3, 4)   →   w = (5+3, 2+4) = (8, 6)
```

As arrows: put **v** at the tip of **u**, and **w** goes from the start of **u** to the tip of **v**.

## How `add()` works inside PVector

A `PVector` is basically just a class with an `x` and a `y` (and a `z` for 3D). The book shows a simplified version:

```java
class PVector {
  float x;
  float y;

  void add(PVector v) {
    x = x + v.x;
    y = y + v.y;
  }
}
```

Notice that `add()` **changes the vector it is called on**. `location.add(velocity)` changes `location`; `velocity` stays the same. Processing already has `PVector` built in, so you don't write this class yourself.

## The code step by step

```java
PVector location;
PVector velocity;
location = new PVector(100, 100);
velocity = new PVector(2.5, 5);
```

Two objects instead of four floats. `new PVector(x, y)` creates one.

```java
location.add(velocity);
```

The whole motion rule, **location = location + velocity**, on one line. (`location + velocity` doesn't compile: `+` only works on numbers.)

```java
if ((location.x > width) || (location.x < 0)) {
  velocity.x = velocity.x * -1;
}
ellipse(location.x, location.y, 16, 16);
```

You still need the separate parts sometimes, with dot syntax: `location.x`, `velocity.y`. `ellipse()` doesn't accept a `PVector`, and the bounce check is different for x and y.

## Key idea

It might look like *more* work than Example 1.1. That's fair. The payoff comes later, with many objects and forces (Chapter 2). For now: **one PVector = one concept** (location, velocity), and `add()` does the x and y at once.

## Things to try

- Print the vectors: `println(location);` shows something like `[ 102.5, 105.0, 0.0 ]`. The third number is `z`.
- Give the ball a different start velocity, e.g. `new PVector(-1, 0.5)`.

## Related exercises (do them yourself!)

- **Exercise 1.1:** take something you made before with separate x and y variables and use `PVector`s instead.
- **Exercise 1.2:** convert one of the Introduction's walkers to use `PVector`.
- **Exercise 1.3:** a 3D version: a sphere bouncing around inside a box.

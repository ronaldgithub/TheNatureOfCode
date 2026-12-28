# Example 1.7: Motion 101 (velocity)

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.7 Vector Motion: Velocity (Vectors.pdf, pages 18-23).
Files: [Example_1_7_MotionVelocity.pde](Example_1_7_MotionVelocity.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_7_MotionVelocity
```

## What it does

A ball starts at a random place with a random speed and direction, moves in a straight line, and **wraps around**: off the right edge, back in on the left (like Pac-Man). Run it a few times and you get a different start each time.

## Motion 101

Every moving thing in this book follows two steps per frame:

1. **Add velocity to location**
2. **Draw the object at location**

New here: all of that moves into a class, `Mover`. That's the base for nearly everything in the next chapters.

## Designing a class: two questions

1. **What data does a Mover have?** A `location` and a `velocity`, both `PVector`s.
2. **What can a Mover do?** Move (`update()`), be seen (`display()`), and handle the edges (`checkEdges()`).

An object holding other objects (a Mover holding PVectors) is completely normal. Later: a ParticleSystem holds Particles, which hold PVectors.

## The code step by step

```java
Mover() {
  location = new PVector(random(width), random(height));
  velocity = new PVector(random(-2, 2), random(-2, 2));
}
```

The **constructor**: same name as the class, runs once on `new Mover()`. Random start location anywhere in the window, random velocity between -2 and 2 for x and y.

```java
void update() {
  location.add(velocity);
}
```

Motion 101, step 1.

```java
if (location.x > width) {
  location.x = 0;
} else if (location.x < 0) {
  location.x = width;
}
```

Wrapping: past one edge, jump to the other. (Not bouncing like 1.2, where velocity flipped. Here velocity doesn't change.)

The main tab only does `new Mover()` once, then `update()`, `checkEdges()`, `display()` every frame. It doesn't know *how* the Mover moves; that's hidden in the class.

## Key idea

**Motion 101: location += velocity, then draw.** Put it in a class so the main program stays simple.

## Things to try

- Make two movers: `Mover a, b;` and update/display both. (Array version: Example 1.11.)
- Replace wrapping by bouncing (like Example 1.2) in `checkEdges()`.
- Remove `background(255);` to see the trail.

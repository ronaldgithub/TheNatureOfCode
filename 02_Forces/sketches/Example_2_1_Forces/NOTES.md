# Example 2.1: Forces

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.1-2.5 (Forces.pdf, pages 1-11).
Files: [Example_2_1_Forces.pde](Example_2_1_Forces.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_1_Forces
```

## What it does

A ball starts near the top-left. Gravity pulls it down, a weak wind pushes it right. It falls, bounces on the floor, and slowly drifts right, bouncing off the right wall too. It never comes to rest: there's no friction yet.

(The book only shows the two forces for this example. The window size and the rest of the main tab are my fill-in; the Mover class is the one the book lists in 2.5.)

## What is a force?

**A force is a vector that causes an object with mass to accelerate.** Chapter 1 gave you vectors and acceleration; now forces are where it all starts:

```
force → acceleration → velocity → location
```

## Newton's laws (in Processing terms)

**First law:** an object at rest stays at rest, and a moving object keeps the same speed and direction, *unless an unbalanced force acts on it*. In Processing: **velocity stays constant if all forces add up to zero** (equilibrium). Things don't slow down "by themselves"; something (friction, air) must push against them.

**Third law:** forces always come in pairs, equal in strength and opposite in direction, acting on *different* objects. In code: if `f` is the force of A on B, then B pushes on A with `PVector.mult(f, -1)`. We often skip this (we don't model the wind being pushed back by the ball).

**Second law (the important one):** **F = m × a**, or rewritten: **a = F / m**. Push harder → more acceleration. More mass → less acceleration.

Mass vs. weight: **mass** is the amount of matter (kg). **Weight** is the *force* of gravity on it (m × g). On the moon your mass is the same, your weight is 1/6.

## The Mover's new parts

```java
float mass;

void applyForce(PVector force) {
  PVector f = PVector.div(force, mass);   // a = F / m
  acceleration.add(f);                    // add, don't replace!
}
```

**Force accumulation (2.3):** why `add` and not `acceleration = f`? With `=`, calling `applyForce(wind)` and then `applyForce(gravity)` would *overwrite* the wind. Really, Newton's law uses the **net force**: the sum of all forces. So every force is added.

```java
void update() {
  velocity.add(acceleration);
  location.add(velocity);
  acceleration.mult(0);     // clear it!
}
```

**Reset every frame:** acceleration has no memory. It's calculated fresh each frame from the forces present *at that moment*. Without `mult(0)`, old forces stay and add up forever. (Location and velocity *do* need memory; acceleration doesn't.)

```java
ellipse(location.x, location.y, mass*16, mass*16);
```

Size shows mass, so you can *see* it. (In reality size ≠ mass: a small metal ball can be heavier than a big balloon.) Mass has no unit here; it's just a number.

```java
if (location.y > height) {
  velocity.y *= -1;
  location.y = height;
}
```

Bouncing: an exception to "only touch acceleration". Setting `location.y = height` puts it back on the edge, so it doesn't get stuck below the floor.

## Key idea

**Forces add up in `acceleration` (÷ mass), then the trickle-down does the rest, then acceleration is reset to 0.** That's the pattern for the rest of the book.

## Things to try

- Comment out `acceleration.mult(0);`. Predict first!
- Make the wind 0.1 instead of 0.01.
- Apply the wind only `if (mousePressed)`.

## Related exercise (do it yourself!)

- **Exercise 2.1:** a helium balloon that floats up and bounces off the top, with a wind that changes over time (Perlin noise?).

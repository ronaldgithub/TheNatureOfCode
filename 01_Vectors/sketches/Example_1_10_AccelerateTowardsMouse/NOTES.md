# Example 1.10: Accelerating towards the mouse

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.9 Static vs. Non-Static Functions and 1.10 Interactivity with Acceleration (Vectors.pdf, pages 27-33).
Files: [Example_1_10_AccelerateTowardsMouse.pde](Example_1_10_AccelerateTowardsMouse.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_10_AccelerateTowardsMouse
```

## What it does

The ball chases the mouse. It speeds toward it, **shoots past**, turns around, comes back, shoots past again... It never stops at the mouse. It only knows *where* the mouse is and tries to get there as fast as it can, so it always overshoots. (Arriving and slowing down comes in a later chapter.)

## First: static vs. non-static (section 1.9)

With numbers, `z = x + y` makes a new value and leaves x and y alone. With PVectors, `v.add(u)` **changes v**. So this does **not** work:

```java
PVector w = v.add(u);   // wrong idea: add() changes v
```

For "make a new vector from two others, keep the originals", PVector has **static** versions, called on the class name:

```java
v.add(u);                 // non-static: changes v
PVector w = PVector.add(v, u);   // static: new vector w, v and u unchanged
```

Inside PVector the static one looks like:

```java
static PVector add(PVector v1, PVector v2) {
  PVector v3 = new PVector(v1.x + v2.x, v1.y + v2.y);
  return v3;
}
```

There are static versions of `add()`, `sub()`, `mult()` and `div()`.

## The algorithm: 4 steps

To compute a vector from a rule, you need a **direction** and a **magnitude**.

```java
PVector mouse = new PVector(mouseX, mouseY);
PVector dir = PVector.sub(mouse, location);   // 1. direction: from me to the mouse
dir.normalize();                              // 2. normalize: length 1
dir.mult(0.5);                                // 3. scale: the strength I want
acceleration = dir;                           // 4. that's the acceleration
```

1. `mouse − location` is the arrow from the ball to the mouse (see [Example 1.3](../Example_1_3_VectorSubtraction/NOTES.md)). **Static** `sub()`, because `location` must not change.
2. Without normalizing, the arrow is as long as the distance: the ball would jump to the mouse in one go. Normalizing keeps only the direction ([Example 1.6](../Example_1_6_VectorNormalize/NOTES.md)).
3. Now you choose the strength: 0.5 pixels per frame per frame.
4. Then the usual trickle-down: velocity += acceleration (limited), location += velocity.

The book only shows `update()`. The constructor (start at rest in the middle) and the topspeed of 5 are my own choices.

## Key idea

**direction = target − location → normalize → mult(strength).** This "seek" pattern is the core of chasing, attraction and steering in the chapters ahead. It's already close to gravity, except that real gravity is stronger when you're closer.

## Things to try

- Change 0.5 to 0.1 and to 2. How does the overshooting change?
- Change `topspeed` to 2 and to 20.
- What if you leave out `dir.normalize()`? Predict first.

## Related exercises (do them yourself!)

- **Exercise 1.7:** translate pseudocode to static or non-static PVector calls.
- **Exercise 1.8:** make the strength depend on the distance: stronger when close, or when far away. Hint: what does `dir.mag()` give you *before* you normalize?

# Example 3.1: Angular motion using rotate()

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.1 Angles and 3.2 Angular Motion (Oscillation.pdf, pages 1-5).
Files: [Example_3_1_AngularMotion.pde](Example_3_1_AngularMotion.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_1_AngularMotion
```

## What it does

A baton (a line with a small circle at each end) sits in the middle of the window. It starts still and then spins **faster and faster**, because its rotation is *accelerating*.

## Radians, not degrees

Processing measures angles in **radians**. One radian is the angle where the arc length equals the radius.

| degrees | radians | Processing |
|---|---|---|
| 90 | π/2 | `HALF_PI` |
| 180 | π | `PI` |
| 360 | 2π | `TWO_PI` |

Convert: `radians = 2 * PI * (degrees / 360)`, or just use `radians(60)`.

## The code step by step

**1. The motion rules, but for an angle:**

```java
aVelocity += aAcceleration;   // like velocity.add(acceleration)
angle += aVelocity;           // like location.add(velocity)
```

Exactly the same idea as Chapter 1, only simpler: an angle is a **scalar** (one number), so plain `float`s and `+=` are enough. No PVector needed.

**2. Drawing it rotated:**

```java
translate(width/2, height/2);
rotate(angle);
line(-50, 0, 50, 0);
```

- `rotate()` always rotates around the **origin (0,0)**. So first `translate()` the origin to the center, then rotate.
- After that, you draw the baton *around (0,0)*: from −50 to +50. The coordinate system is rotated, not the shape itself.
- `translate()` and `rotate()` are reset at the start of every `draw()`, so they don't add up across frames.

## Key idea

**Angular motion = the same Euler steps as linear motion, but with one number:** `angle += aVelocity; aVelocity += aAcceleration;`. Rotate around a point by translating there first.

## Things to try

- Make `aAcceleration` negative. Which way does it spin?
- Limit the speed: `aVelocity = constrain(aVelocity, -0.2, 0.2);`.
- Swap the order of `translate()` and `rotate()`. What happens, and why?

## Related exercise (do it yourself!)

- **Exercise 3.1:** rotate a baton around its center using `translate()` and `rotate()`. (This example is basically the answer, so try writing it from memory first.)

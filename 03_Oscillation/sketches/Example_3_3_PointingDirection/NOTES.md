# Example 3.3: Pointing in the direction of motion

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.3 Trigonometry and 3.4 Pointing in the Direction of Movement (Oscillation.pdf, pages 8-12).
Files: [Example_3_3_PointingDirection.pde](Example_3_3_PointingDirection.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_3_PointingDirection
```

## What it does

[Example 1.10](../../../01_Vectors/sketches/Example_1_10_AccelerateTowardsMouse/NOTES.md) again: the Mover accelerates toward the mouse. But now it's a **rectangle that always points where it is going**, like a little car or spaceship.

(The book only shows `display()`; the rest is from Example 1.10, with topspeed 4.)

## SOHCAHTOA

For a right triangle with an angle θ:

- **soh**: sine = opposite / hypotenuse
- **cah**: cosine = adjacent / hypotenuse
- **toa**: tangent = opposite / adjacent

Any vector *is* such a triangle: the vector is the hypotenuse, its x and y are the two other sides, and the angle is its **heading** (direction).

## From velocity to angle

We know the velocity (x and y) but need the angle to `rotate()`:

```
tan(angle) = velocity.y / velocity.x
angle = arctan(velocity.y / velocity.x)       // inverse tangent
```

In Processing, arctangent is `atan()`. **But** `atan()` has a problem:

```
v1 = ( 3, -4)  →  atan(-4 /  3) = -0.927 rad (-53°)
v2 = (-3,  4)  →  atan( 4 / -3) = -0.927 rad (-53°)
```

Opposite directions, same answer! Dividing y by x throws away the information about which signs they had. **`atan2(y, x)`** takes both numbers separately and gets every direction right:

```java
float angle = atan2(velocity.y, velocity.x);
```

Even easier: `velocity.heading()` calls `atan2()` for you. The book calls it `heading2D()`; that's the old name, which newer Processing versions don't have any more.

## The code in display()

```java
pushMatrix();
rectMode(CENTER);
translate(location.x, location.y);
rotate(angle);
rect(0, 0, 30, 10);    // wider than tall, so you can see where it points
popMatrix();
```

At angle 0 the rect points right (along the positive x-axis), which is exactly what angle 0 means for `atan2()`.

## Key idea

**To point along a vector, rotate by `atan2(v.y, v.x)`** (or `v.heading()`). Never `atan(y/x)`: it confuses opposite directions.

## Things to try

- Replace `atan2(...)` with `atan(velocity.y/velocity.x)`. When does the rect point the wrong way?
- Replace it with `velocity.heading()`. Same result?
- Draw a triangle instead of a rect, pointing to the right at angle 0.

## Related exercise (do it yourself!)

- **Exercise 3.3:** a vehicle you drive with the arrow keys (left accelerates left, right accelerates right), always pointing in the direction it moves.

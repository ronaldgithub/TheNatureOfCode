# Example 3.2: Forces with (arbitrary) angular motion

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.2 Angular Motion (Oscillation.pdf, pages 6-8).
Files: [Example_3_2_ForcesAngularMotion.pde](Example_3_2_ForcesAngularMotion.pde) (main), [Mover.pde](Mover.pde) (class), [Attractor.pde](Attractor.pde) (class, same as Example 2.7).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_2_ForcesAngularMotion
```

## What it does

[Example 2.7](../../../02_Forces/sketches/Example_2_7_AttractionManyMovers/NOTES.md) again: twenty Movers pulled toward one Attractor. But now they are **squares that spin**. The spin speeds up when a Mover is pushed sideways, and changes direction when that push changes direction.

(The book only shows `update()` and `display()`; the main tab and the Attractor are from Example 2.7.)

## What changed in the Mover

**1. Three new floats:**

```java
float angle = 0;
float aVelocity = 0;
float aAcceleration = 0;
```

**2. `update()` also updates the angle:**

```java
aAcceleration = acceleration.x / 10.0;
aVelocity += aAcceleration;
aVelocity = constrain(aVelocity, -0.1, 0.1);
angle += aVelocity;
```

- **Where does the angular acceleration come from?** Real physics would need *torque* and *moment of inertia*; that's beyond the book. So this is a **quick and dirty trick**: use the x part of the normal acceleration. Pushed to the right → spins clockwise; pushed to the left → counterclockwise. Completely made up, but it looks plausible.
- **`/ 10.0`** and **`constrain()`** are about scale: without them the squares spin like crazy.
- Note that `aAcceleration` is calculated *before* `acceleration.mult(0)`. Afterwards it would always be 0.

**3. `display()` rotates each square around its own center:**

```java
pushMatrix();
translate(location.x, location.y);
rotate(angle);
rect(0, 0, mass*16, mass*16);
popMatrix();
```

- `pushMatrix()` saves the coordinate system, `popMatrix()` restores it. Without them, every Mover's translate and rotate would **add up** onto the next Mover's.
- `rectMode(CENTER)` makes (0,0) the center of the rect, so it spins around its middle instead of its corner.

## Key idea

**Give the Mover an angle with its own velocity and acceleration**, and drive that acceleration from the forces (here: arbitrarily, from `acceleration.x`). Use `pushMatrix()`/`popMatrix()` around each object's transformation.

## Things to try

- Change `/ 10.0` into `/ 1.0`, and remove the `constrain()`. How bad does it get?
- Use `acceleration.y` instead of `acceleration.x`. Does that look better or worse?
- Remove `pushMatrix()`/`popMatrix()` and watch what happens to the other squares.

## Related exercise (do it yourself!)

- **Exercise 3.2:** objects shot out of a cannon: one sudden force when shot plus gravity all the time. Then add spin. How realistic can you make it?

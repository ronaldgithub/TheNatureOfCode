# Example 3.7: Oscillator objects

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.7 Oscillation with Angular Velocity (Oscillation.pdf, pages 21-22).
Files: [Example_3_7_Oscillators.pde](Example_3_7_Oscillators.pde) (main), [Oscillator.pde](Oscillator.pde) (class).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_7_Oscillators
```

## What it does

Ten balls on strings attached to the center of the window. Each one swings **both** horizontally and vertically, each direction at its own speed and with its own size. Together they make looping, Lissajous-like patterns.

(The book only shows the Oscillator class; the main tab is my own.)

## The Oscillator class

To oscillate along x **and** y we need two of everything: two angles, two angular velocities, two amplitudes. A perfect job for **PVector**, used here simply as "a pair of numbers":

```java
PVector angle;       // angle.x for the x-axis, angle.y for the y-axis
PVector velocity;    // angular velocities, NOT a velocity in pixels!
PVector amplitude;
```

- `oscillate()`: `angle.add(velocity);`: both angles step forward at once.
- `display()`:

```java
float x = sin(angle.x)*amplitude.x;
float y = sin(angle.y)*amplitude.y;
```

  and draws a line from the center to (x, y) with a ball at the end.

- Random velocities between −0.05 and 0.05 and random amplitudes up to half the window: every Oscillator is different.

**Note:** these "vectors" aren't arrows in space. It's a convenient way to store two floats. That's fine, as long as you know it.

## Why does it make loops?

If x and y swing at the **same** speed, the ball moves along an ellipse (or a line). If the speeds are **different**, the two swings drift in and out of step, and the path becomes a figure that keeps changing.

## Key idea

**Oscillate x and y independently**, each with `amplitude * sin(angle)`. Store the pairs in PVectors.

## Things to try

- Give all of them the same velocity, e.g. `new PVector(0.03, 0.03)`. Then `(0.03, 0.06)`.
- Use `cos` for y. With equal speeds, what shape do you get now?
- Draw a line between neighbouring Oscillators instead of to the center.

## Related exercises (do them yourself!)

- **Exercise 3.7:** use non-random velocities and amplitudes for a regular pattern. Can you make them look like the legs of an insect?
- **Exercise 3.8:** add angular acceleration to the Oscillator.

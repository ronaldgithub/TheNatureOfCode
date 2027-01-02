# Example 3.4: Polar to Cartesian

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.5 Polar vs. Cartesian Coordinates (Oscillation.pdf, pages 12-14).
Files: [Example_3_4_PolarToCartesian.pde](Example_3_4_PolarToCartesian.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_4_PolarToCartesian
```

## What it does

A black dot travels around a circle with radius 75. There is no `background()` in `draw()`, so it leaves a trail and slowly draws the full circle.

## Two ways to describe a point

- **Cartesian** (x, y): how far right and how far down. This is what Processing draws with.
- **Polar** (r, θ): how far from the origin (radius r) and in which direction (angle θ, "theta").

Think of a vector: Cartesian = its components, polar = its magnitude and direction.

## Converting polar → Cartesian

From SOHCAHTOA, with r as the hypotenuse:

```
sin(θ) = y / r   →   y = r * sin(θ)
cos(θ) = x / r   →   x = r * cos(θ)
```

```java
float x = r * cos(theta);
float y = r * sin(theta);
ellipse(x+width/2, y+height/2, 16, 16);
theta += 0.01;
```

- Moving along a circle in Cartesian coordinates is hard. In polar coordinates it's trivial: **keep r fixed and increase the angle**.
- The `+width/2, +height/2` moves the circle's center to the middle of the window (polar coordinates are relative to an origin).
- `theta` grows forever, past `TWO_PI`. That's fine: sine and cosine just repeat.
- Because y points **down** in Processing, a growing angle goes **clockwise** on screen.

## Key idea

**Design in polar (r, θ), draw in Cartesian: `x = r*cos(θ)`, `y = r*sin(θ)`.**

## Things to try

- Make `theta += 0.1`. Why does the trail now look like separate dots?
- Add `background(255);` at the top of `draw()`.
- Use a different radius for x and y (e.g. `150 * cos`, `50 * sin`). What shape do you get?

## Related exercises (do them yourself!)

- **Exercise 3.4:** draw a spiral, starting in the center and moving outward. Hint from the book: change one line and add one line.
- **Exercise 3.5:** the Asteroids spaceship: a triangle that turns with the left/right arrow keys and thrusts forward with `z`.

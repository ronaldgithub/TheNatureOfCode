# Example 1.6: Normalizing a vector

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.6 Normalizing Vectors (Vectors.pdf, pages 16-18).
File: [Example_1_6_VectorNormalize.pde](Example_1_6_VectorNormalize.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_6_VectorNormalize
```

## What it does

A line from the center that always **points toward the mouse**, but always has the **same length, 50 pixels**. Whether the mouse is near or far doesn't matter. Only the direction follows the mouse.

## Normalizing

To normalize = keep the direction, make the length **1**. The result is called a **unit vector** (written û, "u-hat").

How: divide by the length.

```
û = u / ‖u‖
```

Example: u = (3, 4), length 5 → û = (3/5, 4/5) = (0.6, 0.8). Check: √(0.36 + 0.64) = √1 = 1. ✓

```java
void normalize() {
  float m = mag();
  if (m != 0) {   // can't divide by 0!
    div(m);
  }
}
```

The `if` is there because the vector (0, 0) has length 0 and no direction. (Put the mouse exactly in the center: the line disappears, and nothing crashes.)

## The code step by step

```java
mouse.sub(center);    // arrow from center to mouse (any length)
mouse.normalize();    // same direction, length 1
mouse.mult(50);       // same direction, length 50
```

A length of 1 pixel is invisible, so it's multiplied by 50 to draw it.

## Key idea

**normalize + mult = "this direction, with exactly that length".** A unit vector is a pure direction; multiplying it sets the size. You'll use this pattern in Example 1.10 and throughout Chapter 2 (forces).

## Things to try

- Change 50 to `mouseX`. What happens to the length now?
- Comment out `normalize()`. How is it different from Example 1.4?
- PVector also has `setMag(50)`, which does normalize + mult in one step. Try replacing the two lines with it.

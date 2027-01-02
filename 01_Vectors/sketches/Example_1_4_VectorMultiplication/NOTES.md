# Example 1.4: Multiplying a vector

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.4 More Vector Math (Vectors.pdf, pages 13-15).
File: [Example_1_4_VectorMultiplication.pde](Example_1_4_VectorMultiplication.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_4_VectorMultiplication
```

## What it does

Like [Example 1.3](../Example_1_3_VectorSubtraction/NOTES.md), a line from the center toward the mouse, but it only goes **halfway**. The vector was multiplied by 0.5.

## Multiplying = scaling

"Multiplying a vector" means **scaling** it: you multiply by a *scalar* (one number), not by another vector. The direction stays the same; only the length changes.

```
w = u * n      →   wx = ux * n
                   wy = uy * n

u = (-3, 7), n = 3   →   w = (-9, 21)
```

```java
void mult(float n) {
  x = x * n;
  y = y * n;
}
```

Division is the same with `/`: `u.div(2)` makes it half as long, same as `u.mult(0.5)`.

```java
void div(float n) {
  x = x / n;
  y = y / n;
}
```

## The code step by step

```java
mouse.sub(center);    // arrow from center to mouse (Example 1.3)
mouse.mult(0.5);      // half as long, same direction
```

That's the only new line. Then it's drawn from the center as before.

## Key idea

`mult()` and `div()` change the **length**, not the direction (as long as n is positive). This is how you will later make a vector "the right size", e.g. a speed or a force.

Number rules that still hold:
- (n · m) · v = n · (m · v)
- (n + m) · v = n · v + m · v
- (u + v) · n = u · n + v · n

(The book writes the second one as "(n * m) * v = n * v + m * v". That's a typo: it should be (n + m).)

## Things to try

- `mouse.mult(2);` Where does the line end now?
- `mouse.mult(-1);` Predict first. What does a *negative* scalar do to the direction?
- Use `mouse.div(4);` instead.

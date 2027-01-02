# Example 1.3: Vector subtraction

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.4 More Vector Math (Vectors.pdf, pages 10-13).
File: [Example_1_3_VectorSubtraction.pde](Example_1_3_VectorSubtraction.pde)

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_3_VectorSubtraction
```

## What it does

A line from the center of the window to the mouse. Move the mouse and the line follows. That line is the vector **mouse − center**.

## Vector subtraction

Just like addition, but with minus:

```
w = u - v      →   wx = ux - vx
                   wy = uy - vy
```

The important meaning: **u − v is the arrow that goes from v to u**. (Check: v + (u − v) = u. Start at v, follow the arrow, end at u.)

So `mouse - center` is the arrow from the center to the mouse. This "subtract two points to get the direction from one to the other" comes back all the time, e.g. in Example 1.10.

Inside PVector:

```java
void sub(PVector v) {
  x = x - v.x;
  y = y - v.y;
}
```

## The code step by step

```java
PVector mouse  = new PVector(mouseX, mouseY);
PVector center = new PVector(width/2, height/2);
mouse.sub(center);
```

Two points as vectors (arrows from (0, 0)). After `sub()`, `mouse` no longer holds the mouse position, but the arrow *from center to mouse*. E.g. with the mouse at (150, 50): (150 − 100, 50 − 100) = (50, −50).

```java
translate(width/2, height/2);
line(0, 0, mouse.x, mouse.y);
```

`translate()` moves the origin (0, 0) to the center of the window. Now `line(0, 0, ...)` starts in the center, and the arrow (50, −50) ends exactly at the mouse.

## Key idea

**Subtracting two locations gives the vector from one to the other**: `target − start` = "how to get from start to target".

The usual number rules also hold for vectors:
- commutative: u + v = v + u
- associative: u + (v + w) = (u + v) + w

(But subtraction isn't commutative: u − v points the other way than v − u.)

## Things to try

- Swap it: `center.sub(mouse);` and draw `center.x, center.y`. Which way does the line point now?
- Remove the `translate()`. Where does the line start, and why is it in the wrong place?

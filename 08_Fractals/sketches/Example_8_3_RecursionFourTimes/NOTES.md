# Example 8.3: Recursion four times

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.2 (Fractals.pdf, pages 8-9).
Files: [Example_8_3_RecursionFourTimes.pde](Example_8_3_RecursionFourTimes.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_3_RecursionFourTimes
```

## What it does

Like Example 8.2, but every circle has four half-size children: left, right, above and below. The result is a lacy, snowflake-like pattern of circles that's denser near the center lines.

(The book shows `drawCircle()`; `setup()` and `draw()` follow Example 8.2.)

## The code step by step

```java
void drawCircle(float x, float y, float radius) {
  ellipse(x, y, radius, radius);
  if (radius > 8) {
    drawCircle(x + radius/2, y, radius/2);
    drawCircle(x - radius/2, y, radius/2);
    drawCircle(x, y + radius/2, radius/2);
    drawCircle(x, y - radius/2, radius/2);
  }
}
```

Two more lines than Example 8.2, but the work grows fast: each level has **4 times** as many circles. Starting from 320: sizes 320, 160, 80, 40, 20, 10, 5. That's 7 levels and 1 + 4 + 16 + ... + 4096 = 5461 circles.

That's why the exit condition is `radius > 8` instead of `> 2`. With `> 2` there would be two more levels: 87381 circles every frame. Recursion makes it easy to write code that does a **lot** of work.

`stroke()` and `noFill()` are set once in `draw()` instead of in every call. That works because the style stays until you change it.

## Key idea

Every extra recursive call multiplies the work per level. The number of shapes is (calls per level) to the power (number of levels). Pick the exit condition with that in mind.

## Things to try

- Change the exit condition to `> 4` and `> 2`. Does the frame rate drop? (Print `frameRate` to check.)
- Remove one of the four calls. What shape do you get with three?
- Add the four diagonal directions too (eight calls) with a higher exit condition.
- Use `rect()` instead of `ellipse()` (with `rectMode(CENTER)`).

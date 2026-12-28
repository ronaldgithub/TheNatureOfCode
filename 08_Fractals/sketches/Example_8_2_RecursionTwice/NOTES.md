# Example 8.2: Recursion twice

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.2 (Fractals.pdf, page 8).
Files: [Example_8_2_RecursionTwice.pde](Example_8_2_RecursionTwice.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_2_RecursionTwice
```

## What it does

A big circle in the middle. Inside, two circles of half the size sit side by side, touching in the center. Inside each of those, two more, and so on, until the circles are tiny. The result is a horizontal row of nested circles that looks like a fractal chain.

## The code step by step

```java
void drawCircle(float x, float y, float radius) {
  ellipse(x, y, radius, radius);
  if (radius > 2) {
    drawCircle(x + radius/2, y, radius/2);
    drawCircle(x - radius/2, y, radius/2);
  }
}
```

Now the function calls itself **twice**. Each call draws a circle of half the size, one centered `radius/2` to the right and one to the left. (Since `radius` is really the diameter, the small circles exactly fill the big one.)

### How it runs

Recursion goes **deep first**. The first call `drawCircle(x + radius/2, ...)` does not return until **its whole right-hand family** is drawn, all the way down to the smallest circles. Only then does the left-hand call start.

### How many circles?

Each level doubles the number of circles: 1, 2, 4, 8, ... The size halves each level: 200, 100, 50, 25, 12.5, 6.25, 3.125, then 1.56 stops. That's 8 levels and 1 + 2 + ... + 128 = 255 circles. Doing this with a loop is possible but much harder to work out. With recursion, the code is short.

## Key idea

When a function calls itself **more than once**, it branches like a tree. That's where recursion becomes much more elegant than a loop, and it's the basis of every fractal in this chapter.

## Things to try

- Change the exit condition to `radius > 20`. Count the levels.
- Make the children a different size, like `radius*0.6`. Do they still touch?
- Put the two calls above and below instead of left and right.
- Use a fill with low alpha (`fill(0, 20)`) and see where circles overlap.

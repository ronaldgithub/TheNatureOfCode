# Example 8.1: Recursive Circles I

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.1 and 8.2 (Fractals.pdf, pages 1-7).
Files: [Example_8_1_RecursiveCircles.pde](Example_8_1_RecursiveCircles.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_1_RecursiveCircles
```

## What it does

A set of concentric circles, like a target. The biggest is as wide as the window, and each one inside is 75% the size of the one around it, down to a tiny dot in the middle.

(The book shows `drawCircle()`; `setup()` and `draw()` follow the web version.)

## What is a fractal?

Benoit Mandelbrot (1975) coined the word, from the Latin *fractus*, "broken". A fractal is a shape that is **self-similar**: zoom in on a part and it looks like the whole (or close to it). Examples in nature: trees, ferns, coastlines, lightning, blood vessels.

- **Exact** self-similarity: a perfect copy at every scale (the Cantor set, the Koch curve).
- **Stochastic** self-similarity: similar, but with randomness (a real tree, a coastline).

Not every self-similar shape is a fractal (a straight line is self-similar), and fractals have **fine detail at every scale** and can't be described with plain Euclidean geometry.

## Recursion

The key technique of this chapter: **a function that calls itself**.

The classic example is factorial:

```java
int factorial(int n) {
  if (n == 1) {
    return 1;                   // exit condition
  } else {
    return n * factorial(n-1);  // n! = n * (n-1)!
  }
}
```

`factorial(4)` calls `factorial(3)`, which calls `factorial(2)`, which calls `factorial(1)`. That one returns 1 without calling again, and the answers flow back up: 1, 2, 6, 24.

## The code step by step

```java
void drawCircle(int x, int y, float radius) {
  ellipse(x, y, radius, radius);
  if (radius > 2) {
    radius *= 0.75f;
    drawCircle(x, y, radius);
  }
}
```

1. Draw a circle.
2. If it's still bigger than 2 pixels, make the size 75% and **call drawCircle() again** with the new size.

The `if (radius > 2)` is the **exit condition**. Every recursive function needs one, just like a loop needs a condition that eventually becomes false. Without it, the function would call itself forever and the program would crash (a "stack overflow").

Note: `ellipse()` takes a width and a height, so the variable called `radius` is really a diameter.

`noLoop()` stops `draw()` after one frame, since the picture never changes.

## Key idea

A recursive function calls itself with slightly changed arguments, and needs an exit condition to stop. This example could just as easily be a loop. Recursion gets interesting when a function calls itself **more than once** (next example).

## Things to try

- Change `0.75f` to `0.9f` or `0.5f`.
- Draw with `fill(radius % 255)` or alternate black and white fills (draw the biggest first, so the smaller ones end up on top).
- Move the center a bit each call: `drawCircle(x + 5, y, radius)`. What shape appears?
- Take away the `if` and see what Processing tells you (save your work first).
- Write the same picture with a `while` loop. Which version is easier to read?

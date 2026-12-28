# Example 8.4: Cantor set

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.3 (Fractals.pdf, pages 9-11).
Files: [Example_8_4_CantorSet.pde](Example_8_4_CantorSet.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_4_CantorSet
```

## What it does

Six rows of horizontal lines. The top row is one long line. Each row below has the middle third of every line taken out: 1 line, 2 lines, 4, 8, 16, 32 short dashes.

(The book shows `cantor()`; `setup()` and `draw()` are added.)

## The Cantor set

Georg Cantor (1883) defined it with one rule:

1. Start with a line.
2. Erase the middle third. Two lines are left.
3. Apply step 2 to each of the remaining lines. Forever.

Cantor cared about what happens after infinitely many steps. We work in pixels, so we stop when a line is shorter than 1 pixel.

## From line() to recursion

The book builds it in steps:

1. `cantor(x, y, len)` just draws one line.
2. Draw the two thirds below it with two `line()` calls (start to 1/3, and 2/3 to end).
3. Notice that those two lines are **exactly what cantor() does**: draw a line at an (x, y) with a length. So replace the `line()` calls with `cantor()` calls.

```java
void cantor(float x, float y, float len) {
  if (len >= 1) {                    // stop at 1 pixel!
    line(x, y, x+len, y);
    y += 20;                         // one row down
    cantor(x, y, len/3);             // first third
    cantor(x+len*2/3, y, len/3);     // last third
  }
}
```

Each call draws its line and asks for two lines one row down. The left piece starts at `x`, the right one at `x + 2/3 of len`. Both are `len/3` long.

### How many rows?

620 / 3 / 3 / ... drops below 1 after 6 rows: 620, 206.7, 68.9, 23, 7.7, 2.6. So the window is 160 pixels tall (20 + 6 × 20 plus some room).

## Key idea

Recursion turns a rule ("replace each line with two smaller lines") directly into code. Instead of figuring out the position of every line in a loop, you only describe **one step** and let the function apply it to its own results.

## Things to try

- Change `y += 20` to `y += 10` and make the lines thicker with `strokeWeight()`.
- Keep the middle third instead of the outer ones. What do you get?
- Split into five pieces and keep pieces 1, 3 and 5.
- Draw rectangles instead of lines: `rect(x, y, len, 10)`.

## Related exercises (hints only)

- **Exercise 8.1** (your own recursive pattern): Start from drawCircle() or cantor(). Change **one** thing: where the children go, how many there are, or what you draw. The book's screenshot uses lines that branch at the ends.
- **Exercise 8.4** (Cantor set with objects and an ArrayList): Look at how Example 8.5 does the Koch curve. A "CantorLine" with a start and an end could compute the two new lines. How do you move them down a row?

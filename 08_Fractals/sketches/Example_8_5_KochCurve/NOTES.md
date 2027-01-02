# Example 8.5: Koch curve

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.4 (Fractals.pdf, pages 11-19).
Files: [Example_8_5_KochCurve.pde](Example_8_5_KochCurve.pde) (main), [KochLine.pde](KochLine.pde) (class).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_5_KochCurve
```

## What it does

A jagged, snow-crystal-like line across the window: the **Koch curve** after five generations, made of 1024 tiny segments.

## The Koch rules

Helge von Koch (1904):

1. Start with a line.
2. Divide it into three equal parts.
3. Replace the middle part with two sides of an equilateral triangle (a bump pointing up).
4. Repeat for every line segment.

The "monster" paradox: each step makes the curve 4/3 as long (4 pieces of 1/3). After infinitely many steps, the curve is infinitely long, yet it fits on the page.

## A different technique: objects in an ArrayList

The Cantor set used a recursive **function**. That draws the pattern but forgets it right away. Here every segment is an **object** (`KochLine`), kept in an `ArrayList`. Then each segment could later move, have its own color, or join a physics simulation.

The recursion is now in **generations**, just like the Game of Life (Chapter 7):

```java
ArrayList<KochLine> next = new ArrayList<KochLine>();
for (KochLine l : lines) {
  // add four new lines to next
}
lines = next;
```

Every call to `generate()` replaces each line with four. It starts with 1 line, then 4, 16, 64, 256, 1024.

## Finding the five points with vectors

To replace a line from start to end, we need five points: a, b, c, d, e. The new lines are ab, bc, cd, de.

- **a** = start, **e** = end. They're returned as **copies** (`copy()`), so each new line has its own PVector objects and could move on its own later.
- **b** (1/3 along the line):
  ```java
  PVector v = PVector.sub(end, start);  // vector from start to end
  v.div(3);                             // one third of it
  v.add(start);                         // from the start
  ```
- **d** (2/3 along): the same with `v.mult(2/3.0)`. (Write `2/3.0`, not `2/3`. In Java, `2/3` is integer division and gives 0.)
- **c** (the tip): go to b, then **rotate** the same one-third vector by 60° and walk along it. All angles in an equilateral triangle are 60°, so this gives exactly the tip.
  ```java
  v.rotate(-radians(60));  // minus: rotate "up" (y points down on screen)
  ```

`PVector.rotate()` turns a vector without changing its length (Chapter 3: angles and rotation).

### Differences from the book

- The book uses `PVector.get()` to copy a vector. In current Processing that's `copy()` (`get()` is deprecated).
- The book writes `ArrayList next = new ArrayList<KochLine>();` (without the type on the left). Here it's `ArrayList<KochLine> next`, which avoids a type warning.

## Key idea

You can also apply a fractal rule to a **list of objects**, one generation at a time: for every object in the current list, add its replacements to a new list, then swap. Vector math (sub, div, mult, rotate) gives the new points.

## Things to try

- Run `generate()` 0, 1, 2 or 3 times to see each step of the rule.
- Point the bump down: `v.rotate(radians(60))`.
- Give every segment a random color in its constructor.
- Make the bump angle something other than 60° (try 80° or 45°). Do the lines still connect? (Hint: c moves, but b and d don't.)

## Related exercises (hints only)

- **Exercise 8.2** (Koch snowflake): Start with **three** KochLines forming a triangle instead of one line. Which direction must each go so all the bumps point outward?
- **Exercise 8.3** (animate the curve): Draw only the first `frameCount` lines to draw it left to right. Or give KochLine a velocity (Chapter 1) and let the pieces drift apart.
- **Exercise 8.4** (Cantor set with objects): See the hint in [Example 8.4](../Example_8_4_CantorSet/NOTES.md).
- **Exercise 8.5** (Sierpinski triangle with recursion): A triangle is three smaller triangles, one in each corner, each half the size. Use the midpoints of the sides. What's the exit condition?

# Example 8.6: Recursive tree

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.5 (Fractals.pdf, pages 20-24).
Files: [Example_8_6_RecursiveTree.pde](Example_8_6_RecursiveTree.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_6_RecursiveTree
```

## What it does

A symmetric tree: a trunk with two branches at 30° to the right and left, each of those with two branches, six levels deep. All branches are the same length (60 pixels), so the outer branches curl around and down.

## Deterministic vs. stochastic

The Cantor set and the Koch curve are **deterministic**: same result every run. Real trees aren't that precise. This section first builds a deterministic tree, then adds randomness (Example 8.8).

The rule: **a branch is a line with two branches connected to its end.**

## Rotation with the transformation matrix

The hard part is "rotate": every branch rotates relative to its parent, which is rotated relative to its parent, and so on. Processing keeps track of this with the **transformation matrix**:

- `translate(x, y)` moves the origin (0, 0).
- `rotate(angle)` rotates around the origin.
- `pushMatrix()` saves the current origin and rotation; `popMatrix()` goes back to the last saved one.

So we always draw a branch **from (0, 0) straight up**, and use translate and rotate to put (0, 0) in the right place.

By hand (Figure 8.22 in the book):

```java
translate(width/2, height);  // root at the bottom middle
line(0, 0, 0, -100);         // the trunk, upward (y is negative up)
translate(0, -100);          // move to its end
pushMatrix();
rotate(PI/6);                // 30 degrees right
line(0, 0, 0, -100);         // right branch
popMatrix();                 // back to the end of the trunk
rotate(-PI/6);               // 30 degrees left
line(0, 0, 0, -100);         // left branch
```

## The recursive version

Replace the two branch `line()` calls with calls to `branch()` itself:

```java
void branch(int levels) {
  line(0, 0, 0, -60);
  translate(0, -60);
  if (levels > 1) {
    pushMatrix();  rotate(PI/6);   branch(levels-1);  popMatrix();
    pushMatrix();  rotate(-PI/6);  branch(levels-1);  popMatrix();
  }
}
```

The `pushMatrix()`/`popMatrix()` pair around each call is what makes it work. Each call remembers where **its** branch ended. After the whole right-hand subtree is drawn, `popMatrix()` brings us back to exactly that point to start the left one.

### Difference from the book

The book's Example 8.6 has **no exit condition** (and the book says so right after: it would never stop). The fix in the book comes in Example 8.7: let the length shrink and stop when it's short. To keep this example as close as possible to the book's code (same angle, same length every level), a `levels` counter is added instead: each call passes `levels-1`, and branching stops at 1.

## Key idea

Draw every branch from (0, 0) and let translate/rotate place it. `pushMatrix()` and `popMatrix()` around each recursive call let every branch return to its own starting point, so the whole tree comes out of one short function.

## Things to try

- Change the angle `PI/6` to `PI/4` or `PI/12`.
- Change the number of levels (try 3 and 9). How many lines are there at 9 levels? (Hint: 1 + 2 + 4 + ...)
- Use different angles for left and right, e.g. `PI/5` and `-PI/8`.
- Shrink the line length with each level (that's the next example).

## Related exercises (hints only)

- **Exercise 8.6** (number the branches in drawing order): Follow the code with pencil and paper, like a computer would. Remember that `branch()` doesn't return until **everything** below it is drawn. Which side goes first? Do it before you check, and only then check: draw only the first `frameCount` branches (use a global counter that `branch()` increments) and slow it down with `frameRate(2)`.

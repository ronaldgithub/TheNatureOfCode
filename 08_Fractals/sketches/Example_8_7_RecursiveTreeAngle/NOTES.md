# Example 8.7: Recursive tree

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.5 (Fractals.pdf, pages 25-26).
Files: [Example_8_7_RecursiveTreeAngle.pde](Example_8_7_RecursiveTreeAngle.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_7_RecursiveTreeAngle
```

(The book calls Examples 8.6 and 8.7 both "Recursive tree". This folder has "Angle" in its name to keep them apart.)

## What it does

A small tree that changes shape when you move the mouse. With the mouse on the left, all branches go straight up (one thick line). Toward the middle, it opens up into a familiar tree. On the right, branches spread out at 90° and the tree looks like a fractal "H" pattern.

## What's new compared to 8.6

### The length shrinks, and that's the exit condition

```java
void branch(float len) {
  line(0, 0, 0, -len);
  translate(0, -len);
  len *= 0.66;          // each branch is 2/3 of its parent
  if (len > 2) {        // stop when branches get too short
    ...
  }
}
```

The length is now an argument. Each level multiplies it by 0.66. Starting at 60, the drawn lengths are 60, 39.6, 26.1, 17.2, 11.4, 7.5, 5.0, 3.3 and 2.2. The next one would be 1.4, which fails `len > 2`. So the tree has 9 levels and 1 + 2 + 4 + ... + 256 = 511 branches.

This is the book's real fix for 8.6: shorter branches look more natural **and** give an exit condition.

### The angle comes from the mouse

```java
theta = map(mouseX, 0, width, 0, PI/2);
```

`map()` turns mouseX (0 to 300) into an angle from 0 to 90°. `theta` is a global variable, so `branch()` can use it. Because `draw()` runs every frame, the tree is redrawn with the new angle as you move.

## Key idea

Passing a value that **changes** with each recursive call (here the length) gives both a nicer shape and a natural exit condition. Global parameters like `theta` let you control the whole fractal at once.

## Things to try

- Change `0.66` to `0.5` or `0.75`. (Above 0.75 it gets slow: many more levels.)
- Map `mouseY` to the shrink factor too.
- Give the left and right branches different angles: `theta` and `-theta * 0.5`.
- Use `strokeWeight()` and `stroke()` that depend on `len` (see Exercise 8.7).

## Related exercises (hints only)

- **Exercise 8.7** (thick trunk, thin twigs): `len` already tells you how deep you are. Use `map()` to turn it into a stroke weight.
- **Exercise 8.8** (tree with Branch objects in an ArrayList): Like the Koch curve. A Branch has a start PVector and an end PVector. Its children start at its end; their direction is the parent's direction rotated by `theta` and `-theta` (`PVector.rotate()`), and their length is 2/3 of it.
- **Exercise 8.9** (animate the growth, add leaves): With Branch objects, let each branch grow its length a bit every frame until it's full, and only then add its children. Leaves go at the ends of branches that have no children.

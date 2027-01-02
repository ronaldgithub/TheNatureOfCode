# Example 8.8: Stochastic tree

Book: *The Nature of Code* (1st ed.), Chapter 8 Fractals, 8.5 (Fractals.pdf, pages 26-28).
Files: [Example_8_8_StochasticTree.pde](Example_8_8_StochasticTree.pde).

```powershell
Invoke-Sketch 08_Fractals\sketches\Example_8_8_StochasticTree
```

## What it does

A tree that looks more like a real one: uneven, with branches at all kinds of angles, some places bushy and some bare. Each click draws a completely different tree.

(`setup()`, `newTree()` and `mousePressed()` follow the web version.)

## Adding randomness

Look outside: branch angles and lengths vary, and not every branch splits into exactly two. The book adds randomness in two steps.

### Step 1: a random angle

```java
float theta = random(0, PI/3);
```

Pick the angle inside `branch()`, so every branch has its own. Its two children are still symmetric (`theta` and `-theta`).

### Step 2: a random number of branches, each with its own angle

```java
int n = int(random(1, 4));        // 1, 2 or 3 branches
for (int i = 0; i < n; i++) {
  float theta = random(-PI/2, PI/2);
  pushMatrix();
  rotate(theta);
  branch(len);
  popMatrix();
}
```

Instead of exactly two recursive calls, a loop makes `n` calls. Each child gets its own angle between -90° and 90°. `pushMatrix()`/`popMatrix()` around each call still make every child start from the end of the parent.

This is a **stochastic fractal**: it's still self-similar (each branch is a small tree), but not exactly.

### Draw once, not every frame

If the tree were drawn in `draw()`, it would be a new random tree 60 times a second (a flickering mess). So `draw()` is empty, and `newTree()` draws one tree in `setup()` and again on each click.

### Fixes to the book's code

The book's listing for Example 8.8 calls `branch(h)`, but the variable is `len` (in the web version it's called `h`), and it leaves out `len *= 0.66;`. Without that line, the length never shrinks, `len > 2` is always true, and the recursion never stops. Both are fixed here.

## Key idea

A bit of randomness (random angles, a random number of children) turns a perfect, mechanical fractal into something that looks natural. The structure (a branch is a line with branches on it) stays the same.

## Things to try

- Narrow the angle range to `random(-PI/4, PI/4)`. More like a poplar?
- Make the shrink factor random too: `len *= random(0.5, 0.8);`. (Careful: with a high upper limit and 3 children, it can get slow.)
- Change `random(1, 4)` to `random(2, 4)` so no branch has a single child.
- Use `randomSeed(5);` at the start of `newTree()`. What happens when you click now? Why?

## Related exercises (hints only)

- **Exercise 8.10** (angles from Perlin noise, blowing in the wind): Replace `random()` with `noise()` (Introduction, I.6). The tree must keep its shape from frame to frame, so each branch needs a **fixed** noise position, and time moves it a bit (a `float t` that increases each frame). Now you do draw it every frame.
- **Exercise 8.11** (tree physics with toxiclibs): Each branch is two particles and a spring (Chapter 5). Hint for standing up: what if the root particle is locked, and the top particles get a small upward force?

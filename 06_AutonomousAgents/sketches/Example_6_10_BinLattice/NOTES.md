# Example 6.10: Bin-lattice spatial subdivision

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.14 Algorithmic Efficiency and 6.15 Optimization Tricks (AutonomousAgents.pdf, pages 56-62).
Files: [Example_6_10_BinLattice.pde](Example_6_10_BinLattice.pde) (main), [Boid.pde](Boid.pde) (same as Example 6.9).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_10_BinLattice
```

## What it does

**1000 boids** flocking, with the frame rate shown at the top left. **SPACE** switches between the grid method and "check everyone"; watch the frame rate drop when every boid checks all 999 others. **G** shows the grid.

(The book only shows the idea in a few lines and refers to the website for the full code. This version is my own: the Boid is Example 6.9's, and the main tab builds the grid.)

## Big O: why flocking gets slow

- A particle system: N particles → N steps. **O(N)**.
- Flocking: every boid checks every boid → N × N steps. **O(N²)**.

| boids | checks per frame |
|---|---|
| 100 | 10,000 |
| 1,000 | 1,000,000 |
| 10,000 | 100,000,000 |

10× more boids = **100×** more work. And "just check the 5 closest" doesn't help: to know which are closest, you have to check them all.

## The trick: a grid ("bins")

Divide the window into cells. Every frame, each boid registers in its cell. Then a boid only compares itself with the boids **in its own cell (and the cells around it)**.

2000 boids in a 10×10 grid: about 20 per cell → 100 cells × 20 × 20 = 40,000 checks instead of 4,000,000.

```java
ArrayList<Boid>[][] grid;
...
int column = int(b.location.x) / resolution;
int row = int(b.location.y) / resolution;
grid[column][row].add(b);
...
b.flock(neighbors(b));     // instead of b.flock(boids)
```

Details in this version:
- The **cell size equals the neighbor distance** (50), so the 3×3 block of cells always contains every boid that could matter. The book's snippet only looks at the boid's own cell, which misses neighbors just across a cell border.
- Java can't create an array of generic ArrayLists directly, so `new ArrayList[cols][rows]` (plain), then fill every cell with an `ArrayList<Boid>`.
- Every frame the cells are emptied and refilled, because the boids move.
- It's not perfect: if all boids crowd into one corner, they're all in a few cells and it's slow again.

## Other optimization tricks (6.15)

1. **magSq()** instead of **mag()**: skip the square root when you only compare. `v.mag() > 10` is the same as `v.magSq() > 100`.
2. **Sine/cosine lookup tables**: compute `sin()` for 360 angles once, then look them up.
3. **Fewer temporary PVectors**: make the mouse PVector once per frame (or once ever) instead of once per vehicle; reuse `desired` as the steering vector instead of making `steer`.

## Key idea

**Group behaviors are O(N²). A grid of bins lets each agent check only nearby agents.** And small things like `magSq()` and reusing PVectors add up when N is big.

## Things to try

- 2000 or 3000 boids (in `setup()`). Compare the two modes.
- `resolution = 25`. Faster? Does the flocking still look right? (Hint: the neighbor distance is 50.)
- Replace `PVector.dist(...) < 50` in the Boid with a `magSq()` comparison.

## Related exercises (do them yourself!)

- **Exercise 6.20:** remove as many temporary PVectors as possible from flocking, and use `magSq()` where you can.
- **Exercise 6.21:** steering behaviors with Box2D or toxiclibs.

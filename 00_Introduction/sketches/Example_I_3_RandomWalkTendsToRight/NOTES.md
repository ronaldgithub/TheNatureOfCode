# Example I.3: Walker that tends to move to the right

Book: *The Nature of Code* (1st ed.), Introduction, I.3 Probability and Non-Uniform Distributions (Introduction.pdf, page 10).
Files: [Example_I_3_RandomWalkTendsToRight.pde](Example_I_3_RandomWalkTendsToRight.pde) (main), [Walker.pde](Walker.pde) (class).

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_3_RandomWalkTendsToRight
```

## What it does

It's the same walker as [Example I.1](../Example_I_1_RandomWalk/NOTES.md), but the four directions are **no longer equally likely**:

| direction | chance |
|---|---|
| right | 40% |
| left | 20% |
| down | 20% |
| up | 20% |

The trail drifts steadily to the right and eventually walks off the right edge.

## What changed: only `step()`

In I.1 the choice was `floor(random(4))`: four whole numbers, each 25%. Now:

```java
float r = random(1);   // a decimal number from 0.0 up to (not including) 1.0
```

The range 0..1 is split into **slices**. The size of a slice is its probability:

```
0.0 ──── 0.4 ── 0.6 ── 0.8 ── 1.0
  right    left   down    up
  (40%)   (20%)  (20%)  (20%)
```

```java
if (r < 0.4) {          // 0.0 – 0.4  → right
  x++;
} else if (r < 0.6) {   // 0.4 – 0.6  → left
  x--;
} else if (r < 0.8) {   // 0.6 – 0.8  → down
  y++;
} else {                // 0.8 – 1.0  → up
  y--;
}
```

The `else if` chain matters: when the program reaches `r < 0.6`, it already knows `r >= 0.4`, so that branch only covers the 0.4–0.6 slice.

## Key idea: non-uniform probability

To make an outcome more likely, give it a **bigger slice** of 0..1. The slices must add up to exactly 1.0 (100%).

The book also mentions another way: put values in an array, with some values repeated (e.g. `{1, 1, 2, 3, 3}`), and pick a random element. A value that appears twice is twice as likely.

## Related exercises (do them yourself!)

- **Exercise I.1:** a walker that tends to move down and to the right
- **Exercise I.3:** dynamic probabilities, e.g. a 50% chance of moving toward the mouse

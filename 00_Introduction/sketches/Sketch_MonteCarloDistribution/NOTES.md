# Sketch: Monte Carlo (accept-reject) distribution

Book: *The Nature of Code* (1st ed.), Introduction, I.5 A Custom Distribution of Random Numbers (Introduction.pdf, pages 14-16).
File: [Sketch_MonteCarloDistribution.pde](Sketch_MonteCarloDistribution.pde)

```powershell
Invoke-Sketch 00_Introduction\sketches\Sketch_MonteCarloDistribution
```

The 1st edition has **no numbered example** in I.5, only the `montecarlo()` function (and Exercise I.6). This sketch puts that function into the bar graph of [Example I.2](../Example_I_2_RandomDistribution/NOTES.md), so you can see the distribution it makes.

## What it does

Each frame `montecarlo()` returns a number between 0 and 1, which picks one of 20 bars. Higher numbers are more likely, so the bars grow into a **ramp**: short on the left, tall on the right. The rightmost bar ends up about 39 times as tall as the leftmost one. (Compare: in I.2 all bars stay roughly equal.)

## Why a custom distribution? (the book's story)

A random walker looking for food keeps coming back to places it has already been ("oversampling"). A fix: **mostly take small steps, but sometimes a very big one.** That's roughly a *Lévy flight*.

The simple way, with what you already know from I.3:

```java
float r = random(1);
if (r < 0.01) {            // 1% chance of a big step
  xstep = random(-100, 100);
  ystep = random(-100, 100);
} else {
  xstep = random(-1, 1);
  ystep = random(-1, 1);
}
```

That only gives a few fixed options. What if you want a smooth rule, like "the higher the number, the more likely", for *every* number? That's what the Monte Carlo method does.

## The algorithm: pick, then test

You pick **two** random numbers:

1. Pick a random number **R1**. This is the candidate.
2. Compute the probability **P** that R1 should qualify. Here: **P = R1**.
3. Pick a second random number **R2** (the "qualifying" number).
4. If **R2 < P**: accept, return R1.
5. Otherwise: throw R1 away and go back to step 1.

Why it works: R2 is uniform between 0 and 1, so "R2 < P" happens with probability P.

- R1 = 0.1 → 10% chance to be accepted
- R1 = 0.83 → 83% chance to be accepted

Every candidate is equally likely to be *picked*, but high ones *survive* more often. So high numbers come out more often, exactly in proportion to P.

In a picture: throw random darts at a square. Keep only the darts that land under the curve y = x, and use their x-value. Where the curve is high, more darts are kept.

```
P = R1
1 |          /
  |        /  ← darts above the line are rejected
  |      /
  |    /   ← darts below the line are kept
  |  /
0 |/__________
  0          1   R1
```

## The code step by step

```java
while (true) { ... return r1; ... }
```

A loop that would go on forever, but `return` ends the whole function as soon as a value is accepted. On average it needs 2 tries here (half the square is under the line).

```java
int index = int(r * randomCounts.length);
```

Turns a number 0.0-1.0 into a bar index 0-19 (e.g. 0.83 × 20 = 16.6 → bar 16). Because `random(1)` never returns exactly 1.0, the index never becomes 20.

## Key idea

**Accept-reject:** to get any distribution you can write as a formula, pick a candidate and keep it with probability P = f(candidate). Change the formula, and you change the distribution. (The formula's values must stay between 0 and 1.)

## Things to try

- Change `probability = r1` into `probability = 1 - r1`. Predict the shape first.
- Try `probability = r1 * r1`. How is the ramp different?
- Count how many tries the `while` loop needs (add a counter and `println` it).

## Related exercises (do them yourself!)

- **Exercise I.6:** use a custom distribution to choose the *step size* of the random walker. Can you make the probability equal to the value squared?

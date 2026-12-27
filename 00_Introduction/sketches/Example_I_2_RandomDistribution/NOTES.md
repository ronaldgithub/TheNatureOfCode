# Example I.2: Random number distribution

Book: *The Nature of Code* (1st ed.), Introduction, I.3 Probability and Non-Uniform Distributions (Introduction.pdf, page 6).
File: [Example_I_2_RandomDistribution.pde](Example_I_2_RandomDistribution.pde).

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_2_RandomDistribution
```

## What it does

Every frame it picks one random number from 0 to 19 and adds 1 to that number's counter. Each counter is drawn as a grey bar: the taller the bar, the more often that number was picked. It's a live **bar graph of how `random()` behaves**.

## Step by step

- `int[] randomCounts;` / `randomCounts = new int[20];`: an **array** of 20 counters, all starting at 0.
- `int index = int(random(randomCounts.length));`: picks a whole number from **0 to 19**, each equally likely. (`int()` cuts off the decimals, just like `floor()` does for positive numbers.)
- `randomCounts[index]++;`: adds 1 to the chosen counter.
- `background(255)` is called at the top of **`draw()`** this time (unlike the Walker). The graph is redrawn from scratch every frame, so the bars appear to grow.
- `int w = width / randomCounts.length;`: the width of one bar, 640 / 20 = 32 px.
- The drawing loop:

  ```java
  rect(x * w, height - randomCounts[x], w - 1, randomCounts[x]);
  ```

  `rect(left, top, width, height)`. The top is `height - count`, so each bar stands on the bottom edge and grows **upwards**. `w - 1` leaves a 1-pixel gap between bars.

## Key idea: uniform distribution

At first the bars are uneven, and some numbers "win" by luck (the sample is still small). After a few minutes they even out. `random()` gives a **uniform distribution**: every outcome has the same chance.

**Pseudo-random numbers:** `random()` isn't truly random. It's a mathematical formula that only *simulates* randomness. The pattern repeats only after such a long time that, for us, it's as good as real randomness.

## Things to try

- Change the number of bars (`new int[20]` → `new int[5]` or `new int[100]`).
- Pick more numbers per frame (put the pick in a loop that runs 10× per frame) so the bars even out faster.

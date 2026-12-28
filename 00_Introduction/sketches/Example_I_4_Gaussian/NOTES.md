# Example I.4: Gaussian distribution

Book: *The Nature of Code* (1st ed.), Introduction, I.4 A Normal Distribution of Random Numbers (Introduction.pdf, pages 11-14).
File: [Example_I_4_Gaussian.pde](Example_I_4_Gaussian.pde)

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_4_Gaussian
```

## What it does

Each frame it draws one white, almost transparent circle on a horizontal line. The x-position is a **Gaussian** random number around the center. Circles pile up most near the middle, so the middle gets bright, and the brightness fades out to the left and right. Over time you *see* the bell curve.

## Uniform vs. normal

- `random(200, 300)` is **uniform**: every value between 200 and 300 is equally likely (see [Example I.2](../Example_I_2_RandomDistribution/NOTES.md), where all bars grow about equally).
- A **normal** (Gaussian) distribution clusters around an average. Like people's heights: lots of average people, a few very tall or very short ones.

It is described by two numbers:

| symbol | name | meaning |
|---|---|---|
| μ (mu) | mean | the center, the average |
| σ (sigma) | standard deviation | how spread out the values are |

The rule of thumb (68-95-99.7): about **68%** of values fall within 1σ of the mean, about **95%** within 2σ, and **99.7%** within 3σ. (The book writes 98% for 2σ; the precise number is 95.4%.)

With mean 320 and σ = 60 in this sketch:

```
  140      200      260   320   380      440      500
   |--3σ----|--2σ----|-1σ--|--1σ-|----2σ--|----3σ--|
                     <-- 68% -->
            <-------- 95% -------->
   <---------------- 99.7% --------------->
```

So almost every circle lands between x = 140 and x = 500, and 2 out of 3 between 260 and 380.

## The code step by step

```java
import java.util.Random;
Random generator;
generator = new Random();
```

`Random` is a Java class (not a Processing function). You make one object of it in `setup()` and ask it for numbers in `draw()`.

```java
float num = (float) generator.nextGaussian();
```

`nextGaussian()` gives a Gaussian number with **mean 0 and σ 1**: mostly between -1 and 1, rarely beyond -3 or 3. It returns a `double` (a more precise decimal type); `(float)` converts it, because Processing works with `float`.

```java
float x = sd * num + mean;
```

This is the key line. It turns the "standard" Gaussian into the one you want:

- `* sd` stretches it: a value of 1 becomes 60 pixels, so σ becomes 60.
- `+ mean` shifts it: 0 becomes 320, so the center moves to the middle of the window.

```java
fill(255, 10);
```

The second number is alpha (transparency, 0-255). With alpha 10, one circle is barely visible; it takes about 25 overlapping circles to reach full white. That's why brightness shows *how often* a position was chosen.

## Key idea

`nextGaussian()` always gives mean 0, σ 1. **Multiply by the σ you want and add the mean you want**: `value = sd * num + mean`.

## Things to try

- Change `sd` to 10, then to 150. Predict first: what will the bright band look like?
- Add `background(0);` in `setup()` so the white circles stand out on black.
- Print `num` with `println(num);` and watch how rarely it goes beyond -2 or 2.
- Processing also has a built-in shortcut, `randomGaussian()`, which does the same as `generator.nextGaussian()` (already a `float`, no `Random` object needed). Try swapping it in.

## Related exercises (do them yourself!)

- **Exercise I.4:** paint splatter: dots whose x **and** y are Gaussian around a center. Bonus: Gaussian colors too.
- **Exercise I.5:** a Gaussian random walk: the *step size* comes from a normal distribution.

# Example 3.5: Simple Harmonic Motion

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.6 Oscillation Amplitude and Period (Oscillation.pdf, pages 16-19).
Files: [Example_3_5_SimpleHarmonicMotion.pde](Example_3_5_SimpleHarmonicMotion.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_5_SimpleHarmonicMotion
```

## What it does

A circle on a line swings smoothly from left to right and back, around the center of the window. It slows down at the ends and is fastest in the middle (ease-in, ease-out). One full swing takes 120 frames (2 seconds at 60 fps).

## Oscillation

The graph of `sin(x)` (and `cos(x)`) is a smooth wave between −1 and 1 that repeats every `TWO_PI`. Put that output on a location and you get **oscillation**: periodic movement between two points. This specific smooth back-and-forth is called **simple harmonic motion**.

Same trick as with Perlin noise in the Introduction: take a function's output and map it to a location.

## Two words

- **Amplitude**: distance from the center to either extreme. In pixels. Here 100.
- **Period**: time for one complete cycle. In **frames** (our unit of time). Here 120.
- (**Frequency** = 1 / period: cycles per frame. Here 1/120.)

## The formula

```java
float x = amplitude * cos(TWO_PI * frameCount / period);
```

Inside out:

| frameCount | frameCount / period | TWO_PI * frameCount / period |
|---|---|---|
| 0 | 0 | 0 |
| 60 | 0.5 | PI |
| 120 | 1 | TWO_PI |
| 240 | 2 | 2 * TWO_PI |

- `frameCount / period` = **how many cycles are done** (0.5 = halfway the first one).
- Times `TWO_PI`, because cosine needs `TWO_PI` radians for one cycle.
- `cos(...)` gives −1..1, times `amplitude` gives −100..100.

Then `translate(width/2, height/2)` makes x = 0 the center.

## Key idea

**`x = amplitude * cos(TWO_PI * frameCount / period)`**: amplitude in pixels, period in frames.

## Things to try

- Make the period 30. Then 600.
- Use `sin` instead of `cos`. Where does the circle start now?
- Oscillate y too, with a different period: `float y = 50 * sin(TWO_PI * frameCount / 90);`.

## Related exercise (do it yourself!)

- **Exercise 3.6:** a weight ("bob") hanging from a spring from the top of the window, its vertical location calculated with `sin()` and `map()`. (Later, Example 3.11 does the same with real spring forces.)

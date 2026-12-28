# Example I.5: Perlin noise walker

Book: *The Nature of Code* (1st ed.), Introduction, I.6 Perlin Noise (A Smoother Approach) (Introduction.pdf, pages 17-22).
Files: [Example_I_5_NoiseWalk.pde](Example_I_5_NoiseWalk.pde) (main), [Walker.pde](Walker.pde) (class).

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_5_NoiseWalk
```

## What it does

A gray circle wanders smoothly around the window. It never jumps; it drifts, speeds up a bit, slows down, turns. Compare with [Example I.1](../Example_I_1_RandomWalk/NOTES.md), where every step is a separate coin toss and the walker jitters.

## random() vs. noise()

- `random()` gives numbers with **no relationship** to each other. Two calls in a row can be 0.02 and 0.97.
- `noise()` (Perlin noise, by Ken Perlin, made for the movie *Tron*) gives a **smooth** sequence: each value is close to its neighbours. That looks more natural.

Two big differences in how you use it:

**1. The argument is not a range, it's a location.**
`random(0, width)` means "between 0 and width". `noise(t)` means "give me the noise value at position t". The same `t` always gives the same value (noise is *deterministic*). So `noise(3)` printed in every frame shows the same number over and over.

To get changing values, you move `t` forward:

```java
float n = noise(t);
t += 0.01;
```

The step size controls the smoothness: `0.01` is smooth, `0.1` is wilder, `1` already looks almost random.

**2. The result is always 0..1.**
So you scale it yourself with `map()`:

```java
x = map(noise(tx), 0, 1, 0, width);
//      value     from range  to range
```

`map()` answers: "this value is in 0..1, what is the same proportion in 0..width?" For example, 0.5 becomes 320.

## The code step by step

```java
float tx, ty;
tx = 0;
ty = 10000;
```

Two "time" variables: one for x, one for y. Why start them at different places? Because noise is deterministic. If both were 0, `noise(tx)` and `noise(ty)` would always be equal, so x and y would be the same proportion of the screen and the walker would only move along a diagonal. Starting y at 10000 reads a **different part** of the noise, far away, so x and y act independently.

```java
x = map(noise(tx), 0, 1, 0, width);
y = map(noise(ty), 0, 1, 0, height);
tx += 0.01;
ty += 0.01;
```

Note: the noise sets the **location** directly. The walker does not take steps any more; it reads where it should be.

```java
background(255);
```

Redrawn every frame, so you see one moving circle instead of a trail.

## Key idea

"Time" is only a metaphor: really it is a position in a 1D noise *space*. That's why you often see the name `xoff` (x-offset) instead of `t`. **Small steps through noise space = smooth values.**

## Things to try

- Change `0.01` to `0.001` and to `0.1`. Predict first: faster, slower, smoother?
- Set `ty = 0` too. Do you see the diagonal the book talks about?
- Remove `background(255);` from `draw()` to see the path it leaves.

## Related exercise (do it yourself!)

- **Exercise I.7:** instead of mapping noise to the *location*, map it to the walker's *step size*.

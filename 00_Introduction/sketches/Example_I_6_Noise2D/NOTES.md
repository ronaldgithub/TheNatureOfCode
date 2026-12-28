# Example I.6: 2D Perlin noise

Book: *The Nature of Code* (1st ed.), Introduction, I.6 Perlin Noise, *Two-Dimensional Noise* (Introduction.pdf, pages 22-24).
File: [Example_I_6_Noise2D.pde](Example_I_6_Noise2D.pde)

```powershell
Invoke-Sketch 00_Introduction\sketches\Example_I_6_Noise2D
```

## What it does

It colors every pixel in the window with a gray value from **2D Perlin noise**. Neighbouring pixels get similar values, so you get a soft, cloudy texture. It is drawn once in `setup()`; there is no `draw()` because nothing moves.

## From 1D to 2D

In 1D noise (see [Example I.5](../Example_I_5_NoiseWalk/NOTES.md)) the values sit on a line, and each value is similar to its 2 neighbours: before and after.

In 2D noise the values sit on a **grid**, like graph paper with a number in each cell. Each value is similar to *all* its neighbours: left, right, above, below and diagonal. Map those numbers to brightness and you get clouds. This is what Perlin noise was invented for: textures like clouds, marble and wood.

## The code step by step

```java
loadPixels();
...
pixels[x + y * width] = color(bright);
...
updatePixels();
```

`pixels` is one long 1D array with all pixels, row after row. Pixel (x, y) is at index `x + y * width`: skip `y` full rows, then go `x` further. `loadPixels()` before and `updatePixels()` after are required.

### Pitfall: pixel density (high-DPI screens)

The first run showed the clouds squashed into the **top quarter, twice side by side**. The cause: with Windows display scaling, Processing 4 uses **pixel density 2**, so the `pixels` array is `pixelWidth × pixelHeight` = 1280 × 720, not 640 × 360. The loop writes only 640 × 360 values, which is a quarter of the array, so they fill the top quarter. Each real row (1280) holds two of our rows (640) next to each other, which is why the image appears twice.

Fix: `pixelDensity(1);` right after `size()`. Then the array is exactly `width × height` again and the book's formula works. (Alternative: keep density 2 and loop over `pixelWidth` and `pixelHeight` with index `x + y * pixelWidth`.) The book predates high-DPI screens, so it doesn't mention this.

The first idea would be `noise(x, y)`, but that's wrong: going from pixel 200 to 201 is a step of **1** in noise space, which is far too big. It looks almost random. (Remember: in 1D we stepped 0.01, not 1.)

The fix: separate offset variables for noise space:

```java
float xoff = 0.0;
for (int x = 0; x < width; x++) {
  float yoff = 0.0;                 // reset for every column
  for (int y = 0; y < height; y++) {
    float bright = map(noise(xoff, yoff), 0, 1, 0, 255);
    pixels[x + y * width] = color(bright);
    yoff += 0.01;
  }
  xoff += 0.01;
}
```

- `x`, `y` = **where on screen** (whole pixels, steps of 1)
- `xoff`, `yoff` = **where in noise space** (steps of 0.01)

`yoff` goes back to 0 at the start of every column. Otherwise each column would continue further down in noise space, and the picture wouldn't fit together.

## Key idea

Screen position and noise position are **two different coordinate systems**. You walk through both at the same time, with different step sizes. The step size in noise space sets the "zoom": small steps = big soft clouds, big steps = fine grain.

## Things to try

- Change both `0.01` to `0.05`, then to `0.002`. Predict first: what happens to the clouds?
- Change only `xoff` to 0.05 and keep `yoff` at 0.01. What does the texture look like?
- Add `noiseDetail(8, 0.65);` at the start of `setup()` (more octaves, more detail) or `noiseDetail(1);` (very smooth).

## Related exercises (do them yourself!)

- **Exercise I.8:** play with color, `noiseDetail()` and the step sizes.
- **Exercise I.9:** add a third argument to `noise()` that increases each time through `draw()`, to animate the clouds.
- **Exercise I.10:** use the noise values as heights of a landscape.

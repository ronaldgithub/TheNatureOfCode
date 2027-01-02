# Example 3.9: The Wave

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.8 Waves (Oscillation.pdf, pages 24-25).
Files: [Example_3_9_Wave.pde](Example_3_9_Wave.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_9_Wave
```

## What it does

A row of big, see-through circles that forms a sine wave which **rolls** slowly across the window, like water.

## Making the wave move

First idea: make `angle` global and let it keep counting from frame to frame. **That doesn't work**: where the wave ends on the right in one frame is not where it starts on the left in the next frame, so the wave jumps around.

The fix: a separate variable, **`startAngle`**, for the angle where the wave *starts* (at x = 0). It gets its own small angular velocity:

```java
startAngle += 0.02;           // each frame, start a bit further along
float angle = startAngle;     // local copy that walks along the wave
for (int x = 0; x <= width; x += 24) {
  float y = map(sin(angle), -1, 1, 0, height);
  ellipse(x, y, 48, 48);
  angle += angleVel;          // step between neighbouring circles
}
```

So there are **two** angular velocities:
- `angleVel` (0.1): step **between circles** → sets the wave's *length*.
- `0.02`: step **between frames** → sets the wave's *speed*.

`fill(0, 50)` is black with alpha 50 (out of 255), so the overlapping circles look like a soft band.

## Key idea

**To animate a wave, shift its starting angle a little every frame**, and walk from that start along x.

## Things to try

- Make `startAngle -= 0.02`. Which way does the wave go?
- Change `angleVel` while the wave moves: `angleVel = map(mouseX, 0, width, 0.01, 0.5);`.
- Use `x += 5` and small circles.

## Related exercises (do them yourself!)

- **Exercise 3.9:** use Perlin noise instead of sine.
- **Exercise 3.10:** put this in a `Wave` class and show two different waves. Make it look creative.
- **Exercise 3.11:** add several waves together to make a more complex wave.

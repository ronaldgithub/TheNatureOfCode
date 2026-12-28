# Example 3.8: Static wave drawn as a continuous line

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.8 Waves (Oscillation.pdf, pages 22-24).
Files: [Example_3_8_StaticWave.pde](Example_3_8_StaticWave.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_8_StaticWave
```

## What it does

Draws one sine wave across the window as a thick black line. It doesn't move.

## From oscillation to wave

One oscillating circle = looking at **one point** of a wave. Put many of those points next to each other, each a little further along in its angle, and you see the whole wave:

```java
for (int x = 0; x <= width; x += 5) {
  float y = map(sin(angle), -1, 1, 0, height);   // 1. y from sine
  vertex(x, y);                                  // 2. a point at (x, y)
  angle += angleVel;                             // 3. next angle
}
```

- **Period** now means **width in pixels** of one full wave, not time. Bigger `angleVel` → shorter waves.
- `map(sin(angle), -1, 1, 0, height)` is another way to do `amplitude * sin(angle)`: it maps −1..1 straight onto the full window height. (`amplitude` is declared but not used, just like in the book.)
- **`beginShape()` / `vertex()` / `endShape()`** connect all the points into one line. With `noFill()` you get only the line, not a filled shape.

## Static mode

There is no `setup()` and no `draw()`: the code just runs **once**, from top to bottom. Processing calls this **static mode**. That's why the wave can't move. (You can't mix static mode with your own functions or classes.)

## Key idea

**A wave = many oscillation points side by side, the angle stepping per x.** `angleVel` sets how long the waves are.

## Things to try

- Try `angleVel` 0.05, 0.2 and 0.4 (the book's three pictures).
- Draw ellipses instead of a line: `ellipse(x, y, 48, 48);` with `x += 24`.
- Make it static-free: put the code in `setup()` and `draw()`. Does it move now? (Why not? That's the next example.)

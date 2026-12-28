# Example 3.6: Simple Harmonic Motion II

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.7 Oscillation with Angular Velocity (Oscillation.pdf, pages 19-20).
Files: [Example_3_6_SimpleHarmonicMotionII.pde](Example_3_6_SimpleHarmonicMotionII.pde).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_6_SimpleHarmonicMotionII
```

## What it does

It looks almost the same as [Example 3.5](../Example_3_5_SimpleHarmonicMotion/NOTES.md): a circle swinging left and right. Only the code is different.

## What changed

Example 3.5 had:

```java
float x = amplitude * cos(TWO_PI * frameCount / period);
```

But all cosine really needs is *some value that increments slowly*. That's just an angle with an angular velocity (section 3.2):

```java
float angle = 0;
float aVelocity = 0.05;
...
float x = amplitude * cos(angle);
angle += aVelocity;
```

## Where did the period go?

It's still there, just hidden. The period is how many frames it takes to add up to `TWO_PI`:

```
period = TWO_PI / angular velocity = 6.283 / 0.05 ≈ 126 frames
```

Bigger angular velocity → faster oscillation → shorter period.

**Why is this nicer?** Because now the angle can have an *angular acceleration* too. Then the oscillation can speed up or slow down, which you can't do easily with a fixed `period`.

## Key idea

**Oscillation = `amplitude * cos(angle)` with `angle += aVelocity`.** Period = `TWO_PI / aVelocity`.

## Things to try

- What `aVelocity` gives exactly the 120-frame period of Example 3.5?
- Add `aVelocity += 0.0001;` in `draw()`. What happens to the swing?
- Make the amplitude follow the mouse: `float amplitude = mouseX - width/2;`.

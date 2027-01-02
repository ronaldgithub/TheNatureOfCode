# Example 6.6: Path following

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.9 Path Following with Multiple Segments (AutonomousAgents.pdf, pages 35-39).
Files: [Example_6_6_PathFollowing.pde](Example_6_6_PathFollowing.pde) (main), [Path.pde](Path.pde), [Vehicle.pde](Vehicle.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_6_PathFollowing
```

## What it does

Like [Example 6.5](../Example_6_5_SimplePathFollowing/NOTES.md), but the road is a **zigzag** of three segments. The two vehicles follow it around the corners (the clumsy one cuts corners and overshoots). **SPACE** toggles the debug drawing, **click** for a new zigzag.

## A path of many points

```java
ArrayList<PVector> points;
void addPoint(float x, float y) { points.add(new PVector(x, y)); }
```

You could approximate any curved path with enough short straight segments (just like Box2D shapes).

## Which normal point?

Every segment gives its own normal point. Which one do we use?

1. For each segment, find the normal point (with `getNormalPoint()` from Example 6.5).
2. If it's **not on the segment** itself, use the segment's end point instead. (The line through a and b is infinite; the segment isn't.)
3. Keep the one **closest** to the predicted location: the "world record" trick:

```java
float worldRecord = 1000000;           // easy to beat
for (int i = 0; i < p.points.size()-1; i++) {
  ...
  if (normalPoint.x < a.x || normalPoint.x > b.x) {   // not on this segment
    normalPoint = b.get();
  }
  float distance = PVector.dist(predictLoc, normalPoint);
  if (distance < worldRecord) {         // a new record!
    worldRecord = distance;
    target = ...;
  }
}
if (worldRecord > p.radius) seek(target);
```

- The "is it on the segment" test only checks **x**. That works because this path always goes **left to right**.
- Like Example 6.5, the target is 10 pixels further along the winning segment. (The book's snippet skips that step; the web version has it.)

## Key idea

**Many segments: compute a normal point per segment, reject the ones off their segment, keep the closest (world record), and steer only when off the road.**

## Things to try

- Add more points (e.g. 10 random ones, sorted from left to right).
- Make the road narrower.
- Add 20 vehicles with random speeds.

## Related exercises (do them yourself!)

- **Exercise 6.10:** let the path go in any direction (hint: `min()` and `max()` in the on-segment test).
- **Exercise 6.11:** a path that changes over time. Can its points have steering behaviors of their own?

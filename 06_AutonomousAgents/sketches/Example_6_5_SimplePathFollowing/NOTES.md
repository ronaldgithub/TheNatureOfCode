# Example 6.5: Simple path following

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.7 The Dot Product and 6.8 Path Following (AutonomousAgents.pdf, pages 23-35).
Files: [Example_6_5_SimplePathFollowing.pde](Example_6_5_SimplePathFollowing.pde) (main), [Path.pde](Path.pde), [Vehicle.pde](Vehicle.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_5_SimplePathFollowing
```

## What it does

A wide gray "road" slants across the window, and two vehicles drive along it from left to right (one slower and clumsier than the other). When they leave on the right they start again on the left. With debug on (default) you see what each vehicle "thinks": a line to its **predicted location**, a line to the **normal point** on the road, and its **target**, which turns **red** when it is steering back. **SPACE** toggles the debug drawing, **click** for a new road.

(The book shows the Path class and `follow()`. The two cars, the debug drawing and the wraparound follow the web version.)

## First: the dot product

Two vectors in, one **number** out:

```
A · B = ax*bx + ay*by          // in Processing: a.dot(b)
A · B = |A| * |B| * cos(θ)     // θ = the angle between them
```

Both are true, so you can find the angle between two vectors:

```java
float theta = acos(a.dot(b) / (a.mag() * b.mag()));   // = PVector.angleBetween(a, b)
```

Useful facts:
- **Perpendicular** vectors: the dot product is **0**.
- Two **unit** vectors: the dot product is simply **cos(θ)**.

## Path following (not path *finding*)

The path already exists; the vehicle only has to stay on it. A path here is a line from `start` to `end` with a **radius** (how wide the road is).

Reynolds's algorithm:
1. **Predict** where I'll be soon: 25 pixels ahead along my velocity.
2. Find the **normal point**: the point on the path closest to that prediction.
3. Pick a **target** a bit further along the path (10 pixels).
4. **Only if** the prediction is farther than the radius from the path: **seek** the target.

On the road, the vehicle does nothing at all.

## The normal point: scalar projection

The shortest distance from a point to a line is along the **normal** (perpendicular). How far along the path is that point?

- `a` = vector from path start to the predicted point
- `b` = vector along the path (start → end)
- distance along the path = `|a| * cos(θ)`

If `b` is **normalized**, then `a · b = |a| * 1 * cos(θ)`: exactly that distance! So:

```java
PVector getNormalPoint(PVector p, PVector a, PVector b) {
  PVector ap = PVector.sub(p, a);   // a → p
  PVector ab = PVector.sub(b, a);   // a → b
  ab.normalize();
  ab.mult(ap.dot(ab));              // scalar projection of ap onto ab
  return PVector.add(a, ab);        // the normal point
}
```

This is called **scalar projection**: the "shadow" of one vector on another.

## Key idea

**Predict ahead, project onto the path (dot product), and only steer when the prediction leaves the road.**

## Things to try

- Make `radius` 5 (a tightrope) or 60 (a highway).
- Look 50 pixels ahead instead of 25. Or 5.
- Give the cars a much higher maxforce.

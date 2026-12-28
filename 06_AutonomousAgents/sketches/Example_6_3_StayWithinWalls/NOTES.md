# Example 6.3: "Stay within walls" steering behavior

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.5 Your Own Desires: Desired Velocity (AutonomousAgents.pdf, pages 15-17).
Files: [Example_6_3_StayWithinWalls.pde](Example_6_3_StayWithinWalls.pde) (main), [Vehicle.pde](Vehicle.pde) (class).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_3_StayWithinWalls
```

## What it does

A vehicle starts moving diagonally. When it enters the 25-pixel margin near an edge (outside the gray rectangle), it **curves back** inside: no hard bounce, but a smooth turn, like a fish in a tank. It keeps cruising around the window.

## Every behavior = one desired velocity

Seek and arrive both boil down to one thing: **calculate a desired velocity**, then steer = desired − velocity. All of Reynolds's behaviors work like that. And you can **invent your own**: as long as you can say what the vehicle *wants*, you have a new behavior.

Reynolds's **wander**, for example: predict a point in front of you, draw a circle around it, and pick a target on that circle that drifts randomly a little each frame. Random, but smooth.

## "Stay within walls"

The desire: **if I'm within d of a wall, I want to move at maximum speed away from it.**

```java
if (location.x < d) {
  desired = new PVector(maxspeed, velocity.y);    // away from the left wall,
}                                                 // keep the y-velocity
...
if (desired != null) {
  desired.normalize();
  desired.mult(maxspeed);
  PVector steer = PVector.sub(desired, velocity);
  steer.limit(maxforce);
  applyForce(steer);
}
```

- Only the part **toward** the wall is replaced. The other part stays, so the turn looks natural.
- `desired` starts as `null`: far from the walls there's no desire and no force.

**Book bug:** the book only shows the left wall, and writes `if (location.x > 25)`. That would push right everywhere *except* near the left wall. It should be `<`. I wrote all four walls.

## Key idea

**A steering behavior is just a rule for the desired velocity.** Make one up, then steer = desired − velocity.

## Things to try

- `d = 100`. Does it still reach the corners?
- `maxforce = 0.05`. Does it make the turn in time?
- Add a second vehicle with a different start velocity.

## Related exercises (do them yourself!)

- **Exercise 6.4:** Reynolds's wandering behavior, with polar coordinates for the point on the circle.
- **Exercise 6.5:** invent your own scheme for a desired velocity.

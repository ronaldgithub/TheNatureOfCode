# Example 1.8: Motion 101 (velocity and constant acceleration)

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.8 Vector Motion: Acceleration (Vectors.pdf, pages 23-26).
Files: [Example_1_8_MotionAcceleration.pde](Example_1_8_MotionAcceleration.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_8_MotionAcceleration
```

## What it does

The ball starts **at rest** in the center. Slowly it starts falling down (and a tiny bit left), faster and faster. It wraps around the edges and keeps speeding up until it hits the top speed of 10 pixels per frame. Then the speed stays constant.

## Acceleration

**Acceleration = the rate of change of velocity**, just like velocity is the rate of change of location. A "trickle-down" effect:

```
acceleration → velocity → location
```

```java
velocity.add(acceleration);
location.add(velocity);
```

(In Chapter 2 one more step is added in front: forces → acceleration.)

**The book's rule from now on:** don't touch velocity or location directly (except to set their start values). Only decide on the **acceleration**, and let the trickle-down do the rest.

The book's three acceleration algorithms:
1. constant (this example)
2. totally random ([Example 1.9](../Example_1_9_MotionRandomAcceleration/NOTES.md))
3. toward the mouse ([Example 1.10](../Example_1_10_AccelerateTowardsMouse/NOTES.md))

## The code step by step

```java
location = new PVector(width/2, height/2);
velocity = new PVector(0, 0);
acceleration = new PVector(-0.001, 0.01);
topspeed = 10;
```

At rest in the middle. The acceleration looks tiny, but it is added **every frame** (60 times per second), so it adds up: after 1 second the velocity is already about (−0.06, 0.6).

```java
velocity.add(acceleration);
velocity.limit(topspeed);
location.add(velocity);
```

`limit(10)`: if the velocity is longer than 10, shrink it to length 10 (same direction). If it's shorter, leave it alone. Without it, the ball would get faster forever.

## Key idea

**You control motion through acceleration.** Velocity and location follow automatically. A constant acceleration gives steadily increasing speed (like falling).

## Things to try

- Make the acceleration (0, 0.1). What does that look like?
- Remove `velocity.limit(topspeed);`. What happens after a while?
- Start with `velocity = new PVector(2, -3);`. Does it look like a thrown ball?

## Related exercises (do them yourself!)

- **Exercise 1.4:** write `limit()` yourself. Hint: you know `mag()`, `normalize()` and `mult()`; which of them do you need, and in what order?
- **Exercise 1.5:** a car that accelerates with the up key and brakes with the down key.

# Example 6.2: Arrive steering behavior

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.4 Arriving Behavior (AutonomousAgents.pdf, pages 11-14).
Files: [Example_6_2_Arrive.pde](Example_6_2_Arrive.pde) (main), [Vehicle.pde](Vehicle.pde) (class).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_2_Arrive
```

## What it does

Like [Example 6.1](../Example_6_1_Seek/NOTES.md), but now the vehicle **slows down** as it gets close to the mouse and **stops** on it. No more overshooting and looping. Move the mouse and it glides there again, braking at the end.

## Why seek overshoots

Seek's brain, every frame: "I want to go as fast as possible toward the target!" Far away or very close, always full speed. So it flies past and has to turn back. Fine for a missile, but not for a car parking or a bee landing on a flower.

## Arrive: desired speed depends on distance

Imagine a circle (radius 100) around the target:
- **outside**: desired speed = maxspeed
- **inside**: desired speed goes from maxspeed at the edge down to **0** at the target

```java
PVector desired = PVector.sub(target, location);
float d = desired.mag();          // the distance to the target
desired.normalize();
if (d < 100) {
  float m = map(d, 0, 100, 0, maxspeed);
  desired.mult(m);
} else {
  desired.mult(maxspeed);
}
PVector steer = PVector.sub(desired, velocity);
```

## The magic of "desired − velocity"

With gravity, the force always points **toward** the target. Here, if the vehicle is going too fast near the target, desired is small but velocity is big, so **desired − velocity points backward**: the vehicle brakes. Its "error" (I'm going too fast) becomes the force. A falling box doesn't know it's falling; a cheetah knows it's chasing. That awareness is what makes it look alive.

## Key idea

**Arrive = seek, but inside a radius the desired speed is mapped from the distance (0 at the target).** The steering force then brakes automatically.

## Things to try

- Make the radius 300, then 20.
- Try the book's simpler versions: `desired.mult(0.05)` (5% of the distance) instead of the `if`.
- Lower `maxforce` to 0.02. Can it still brake in time?

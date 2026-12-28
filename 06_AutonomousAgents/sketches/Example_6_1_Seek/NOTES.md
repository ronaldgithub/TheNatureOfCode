# Example 6.1: Seeking a target

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.1 to 6.3 (AutonomousAgents.pdf, pages 1-10).
Files: [Example_6_1_Seek.pde](Example_6_1_Seek.pde) (main), [Vehicle.pde](Vehicle.pde) (class).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_1_Seek
```

## What it does

A small gray triangle chases the mouse (the big circle). It speeds up toward it, **overshoots**, swings around and comes back, always pointing where it's going. Keep the mouse still and it orbits and loops around the target; move the mouse and it follows in smooth curves.

(The book shows the Vehicle class; the main tab follows the web version.)

## Autonomous agents: forces from within

Until now, objects were pushed around by forces from outside (gravity, wind, attractors). Now an object gets a **desire** of its own and steers itself. Three principles:

1. A **limited ability to perceive** its environment (it only "sees" a little).
2. It **processes that information and calculates an action**. For us, the action is a force.
3. **No leader.** Interesting group behavior comes from local interactions (later in this chapter).

## Vehicles (Craig Reynolds)

The Mover becomes a **Vehicle** (after Reynolds's 1999 paper and Braitenberg's thought-experiment *Vehicles*). Reynolds splits motion into three layers:

1. **Action selection**: what's my goal? (Seek a target, flee, follow a path, ...)
2. **Steering**: calculate the force to get there.
3. **Locomotion**: how it actually moves (legs, wheels). We mostly ignore this.

## The steering force

```
steering force = desired velocity - current velocity
```

- **Desired velocity**: where I *want* to go: from my location to the target, at **maximum speed**.
- **Current velocity**: where I'm *actually* going.
- The steering force is the **correction**.

```java
void seek(PVector target) {
  PVector desired = PVector.sub(target, location);
  desired.normalize();
  desired.mult(maxspeed);                          // at full speed

  PVector steer = PVector.sub(desired, velocity);  // Reynolds's formula
  steer.limit(maxforce);                           // how well can it steer?
  applyForce(steer);
}
```

**Why is this different from an attractor?** Gravity always pulls straight toward the target, whatever you're doing. The steering force takes your **own velocity** into account: if you're already heading the right way, it barely pushes; if you're flying past, it pushes sideways and back. The vehicle *perceives* how it moves.

## Two limits = character

- **maxspeed**: the fastest it can go.
- **maxforce**: how hard it can steer. Small = a heavy truck that needs a lot of room to turn. Large = a nimble race car.

Our goal is not to reach the target as fast as possible (then you'd just say `location = target`), but to move in a **lifelike, improvised** way.

## The rest

- `update()` and `applyForce()` are the Chapter 2 Mover (no mass here). `velocity.limit(maxspeed)` caps the speed.
- `display()` rotates a triangle with `velocity.heading() + PI/2` (the triangle is drawn pointing up, heading 0 points right). The book calls it `heading2D()`, the old name.

## Key idea

**Steering = desired − velocity, limited by maxforce.** Desired = toward the target at maxspeed.

## Things to try

- `maxforce = 0.5`, then `0.02`. Race car vs. truck.
- `maxspeed = 8`.
- Remove `steer.limit(maxforce)`.

## Related exercises (do them yourself!)

- **Exercise 6.1:** fleeing: the desired vector is the opposite of seek's.
- **Exercise 6.2:** pursuit: seek where a moving target *will be*, from its velocity.
- **Exercise 6.3:** let maxspeed and maxforce change with the environment.

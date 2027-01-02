# Example 9.3: Smart Rockets

Book: *The Nature of Code* (1st ed.), Chapter 9 The Evolution of Code, 9.11 (EvolutionOfCode.pdf, pages 38-42).
Files: [Example_9_3_SmartRockets.pde](Example_9_3_SmartRockets.pde) (main), [DNA.pde](DNA.pde), [Rocket.pde](Rocket.pde), [Population.pde](Population.pde), [Obstacle.pde](Obstacle.pde) (classes).

```powershell
Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_3_SmartRockets
```

## What it does

Like Example 9.2, but now a gray wall in the middle blocks the straight path to the target (the small square at the top). Rockets that hit the wall stop and turn red; rockets that reach the target stop and turn green. At first most rockets crash or wander. After some generations, they learn to curve **around** the wall and reach the target. Click to move the target, and watch the population adapt.

(The book shows the improvements as snippets; the full code follows the web version. The red/green colors are added.)

## Improvement 1: obstacles

```java
boolean contains(PVector v) {
  return v.x > location.x && v.x < location.x + w &&
         v.y > location.y && v.y < location.y + h;
}
```

An `Obstacle` is a rectangle (top-left corner plus width and height) that can tell if a point is inside it. Each frame, the rocket checks all obstacles; if it's inside one, `stopped = true`, and it stops moving. In the fitness function, a crash is punished:

```java
if (stopped) fitness *= 0.1;
```

The target is also an `Obstacle`, so `target.contains(location)` tells if a rocket made it.

## Improvement 2: reward reaching the target faster

In Example 9.2, only the distance at the **end** of the life counted. A rocket that flew right past the target could score worse than a slow one. Two fixes:

- **Record distance**: the closest the rocket ever got, checked every frame.
- **Finish time**: a counter that goes up every frame until the rocket reaches the target.

```java
fitness = 1/(finishTime * recordDist);
fitness = pow(fitness, 2);        // make it exponential
if (stopped)   fitness *= 0.1;    // crashed
if (hitTarget) fitness *= 2;      // made it
```

Close **and** fast is best. `checkTarget()` (called in `Population.live()` before `run()`) updates both.

### Small additions

- `if (recordDist < 1) recordDist = 1;` before computing fitness, so a rocket exactly on the target doesn't give a division by zero (the web version does this too).
- Rockets stop moving once they've reached the target (`!hitTarget` in `run()`), so their finish time stays fixed.

## Key idea

The fitness function decides what evolves. Adding penalties (crash) and rewards (fast, reached the target) to the fitness function changes the behavior the population evolves toward, without touching the GA code at all.

## Things to try

- Add a second wall, e.g. `new Obstacle(100, 100, 150, 10)`.
- Remove `if (stopped) fitness *= 0.1;`. Do they still learn to avoid the wall?
- Click to move the target after they've learned. How many generations to adapt?
- Change `lifetime` to 150. Is there enough time to get around the wall?

## Related exercises (hints only)

- **Exercise 9.8** (harder obstacle course): A maze of walls. If no rocket ever gets close, all fitness values are about equal and there's nothing to select. What could the fitness reward instead?
- **Exercise 9.9** (Jer Thorp's thrusters): DNA = five thrusters (a direction and strength each) plus a firing sequence (a list of thruster numbers). Add a fuel variable that runs out.
- **Exercise 9.10** (visualize differently): Store the path of each rocket in an ArrayList of PVectors and draw it as a line. Smoke: a particle system (Chapter 4) emitting opposite the force.
- **Exercise 9.11** (evolve a flow field): The genotype is a grid of PVectors (Example 6.4). Each frame, the rocket looks up the force at its location.
- **Exercise 9.12** (Karl Sims creatures): A creature is a few particles/bodies connected by springs or joints (Chapter 5). What would the genes describe?

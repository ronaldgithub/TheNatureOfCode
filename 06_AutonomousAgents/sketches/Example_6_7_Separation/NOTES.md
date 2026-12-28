# Example 6.7: Group behavior: Separation

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.10 Complex Systems and 6.11 Group Behaviors (AutonomousAgents.pdf, pages 39-46).
Files: [Example_6_7_Separation.pde](Example_6_7_Separation.pde) (main), [Vehicle.pde](Vehicle.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_7_Separation
```

## What it does

A hundred gray circles start at random places, many overlapping. They **push apart** until no two overlap, and then sit almost still, spread out. **Drag the mouse** to add circles: they squeeze in and the crowd shuffles to make room.

(The book shows `separate()` and a short main tab; dragging to add vehicles follows the web version.)

## Complex systems

The goal of the rest of the chapter: many simple agents together showing complex, "intelligent" behavior.

- **Simple units with short-range relationships.**
- **Simple units operating in parallel** (each frame, every vehicle decides).
- **Emergence**: the whole does things no single unit was programmed to do.

Often also: **non-linearity** (the butterfly effect), **competition and cooperation**, and **feedback**.

## A group behavior

New: a vehicle gets the **whole list** of vehicles, so it can look at the others:

```java
v.separate(vehicles);
```

## Separation: "steer to avoid crowding"

```java
float desiredseparation = r*2;
for (Vehicle other : vehicles) {
  float d = PVector.dist(location, other.location);
  if ((d > 0) && (d < desiredseparation)) {   // d > 0: not myself!
    PVector diff = PVector.sub(location, other.location);  // away from it
    diff.normalize();
    diff.div(d);           // closer = stronger
    sum.add(diff);
    count++;
  }
}
if (count > 0) {           // only if someone is too close
  sum.div(count);          // the average "away" direction
  sum.normalize();
  sum.mult(maxspeed);      // = desired velocity
  PVector steer = PVector.sub(sum, velocity);
  ...
}
```

- It's **flee**, averaged over all neighbors that are too close.
- `d > 0` skips yourself: you're in the list too!
- `diff.div(d)`: a vehicle 2 pixels away pushes harder than one 20 pixels away.
- `count > 0`: no one too close means no force (and no dividing by zero).

## Key idea

**A group behavior: pass the list of all vehicles, look only at the close ones, average their influence into one desired velocity.**

## Things to try

- `desiredseparation = r*4`.
- Remove `diff.div(d)`. Different?
- Make the vehicles different sizes.

## Related exercises (do them yourself!)

- **Exercise 6.12:** the opposite, "cohesion": steer toward vehicles that are beyond a certain distance.
- **Exercise 6.13:** add separation to path following: Reynolds's "crowd path following".

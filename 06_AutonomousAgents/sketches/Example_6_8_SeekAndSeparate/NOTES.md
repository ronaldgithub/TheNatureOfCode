# Example 6.8: Combining steering behaviors: Seek and separate

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.12 Combinations (AutonomousAgents.pdf, pages 47-49).
Files: [Example_6_8_SeekAndSeparate.pde](Example_6_8_SeekAndSeparate.pde) (main), [Vehicle.pde](Vehicle.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_8_SeekAndSeparate
```

## What it does

A hundred circles rush toward the mouse and **crowd around it** without overlapping, like a swarm of fans around a celebrity. Move the mouse and the crowd flows after it. **Drag** to add more.

## Two desires

1. **Seek** the mouse.
2. **Separate** from vehicles that are too close.

Chapter 2 already combined forces (wind + gravity). New here: we want to **weigh** them.

## Return instead of apply

Before, `seek()` and `separate()` applied their force themselves. Now they **return** it:

```java
PVector seek(PVector target) {
  ...
  steer.limit(maxforce);
  return steer;            // instead of applyForce(steer)
}
```

So one function can adjust them before applying:

```java
void applyBehaviors(ArrayList<Vehicle> vehicles) {
  PVector separateForce = separate(vehicles);
  PVector seekForce = seek(new PVector(mouseX, mouseY));
  separateForce.mult(1.5);
  seekForce.mult(0.5);
  applyForce(separateForce);
  applyForce(seekForce);
}
```

The weights can be anything: different per vehicle, changing over time, ... A small change in the code, with a big effect: all the "personality" is now in one place.

## Key idea

**Behaviors return their steering force; `applyBehaviors()` weighs them and applies them.** Mixing weighted behaviors is where interesting motion comes from.

## Things to try

- Swap the weights: separate 0.5, seek 1.5. Then separate 0.
- Make `r` bigger (24).
- Give each vehicle random weights in its constructor.

## Related exercise (do it yourself!)

- **Exercise 6.14:** weights that aren't constant: changing with a sine wave or Perlin noise, or different per vehicle. Add other behaviors too.

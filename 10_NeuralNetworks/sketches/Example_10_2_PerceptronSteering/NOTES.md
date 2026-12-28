# Example 10.2: Perceptron steering

Book: *The Nature of Code* (1st ed.), Chapter 10 Neural Networks, 10.5 (NeuralNetworks.pdf, pages 17-22).
Files: [Example_10_2_PerceptronSteering.pde](Example_10_2_PerceptronSteering.pde) (main), [Perceptron.pde](Perceptron.pde), [Vehicle.pde](Vehicle.pde) (classes).

```powershell
Invoke-Sketch 10_NeuralNetworks\sketches\Example_10_2_PerceptronSteering
```

## What it does

Eight crosses (targets) are scattered over the window, with a gray circle in the center. A small vehicle starts at a random spot. At first it steers toward a mix of targets. Within a few seconds, it learns to stay close to the center: it settles near the gray circle, wobbling around it. Click to scatter new targets; it adapts again.

(The book shows the Vehicle class and the perceptron functions; the main tab and drawing follow the web version.)

## A vehicle with a brain

In Chapter 6, a vehicle that seeks several targets adds up one steering force per target, maybe with weights you choose by hand. Now the vehicle gets a **brain** (a perceptron) that chooses the weights itself:

```java
PVector[] forces = new PVector[targets.size()];
for (int i = 0; i < forces.length; i++) {
  forces[i] = seek(targets.get(i));    // one input per target
}
PVector result = brain.feedforward(forces);
applyForce(result);
```

## Differences from the line perceptron

```java
PVector feedforward(PVector[] forces) {
  PVector sum = new PVector();
  for (int i = 0; i < weights.length; i++) {
    forces[i].mult(weights[i]);
    sum.add(forces[i]);
  }
  return sum;
}
```

1. **The inputs are PVectors**, so the weighted sum uses vector math (`mult`, `add`).
2. **No activation function**: we don't want +1/-1, we want the force itself.

## Reinforcement learning

The vehicle **observes** how well it's doing and learns from that. Here the goal is simple: stay near the center. The error is the vector from the vehicle to the center:

```java
PVector desired = new PVector(width/2, height/2);
PVector error = PVector.sub(desired, location);
brain.train(forces, error);
```

The longer the vector, the worse it's doing. Training uses the same rule as the line perceptron (weight += c × error × input), once for x and once for y:

```java
weights[i] += c*error.x*forces[i].x;
weights[i] += c*error.y*forces[i].y;
```

If the force toward target i points in the same direction as the error (toward the center), its weight goes up. If it points away, its weight goes down. So targets "on the way to the center" get followed more.

The learning constant is small (0.001), because the error is measured in pixels (up to a few hundred).

### Additions

- The weights are kept between 0 and 1 with `constrain()` (the web version does this too); otherwise they can grow without limit.
- The vehicle stays inside the window (`constrain()` on its location).

### A subtle detail

`feedforward()` multiplies the force vectors **in place** (`forces[i].mult(...)`), and then `train()` uses those already-weighted forces. That's how the book (and web version) does it. It still works, but the update for a small weight is smaller. Try using copies (`forces[i].copy().mult(...)`) and compare.

## Key idea

A perceptron can combine vectors instead of numbers: the vehicle's brain weights its steering forces. Reinforcement learning: the vehicle measures its own error from the environment (distance to where it wants to be) and adjusts the weights with the same rule as before.

## Things to try

- Change the learning constant to 0.01 or 0.0001.
- Change the goal: make `desired` the mouse location.
- Use 3 targets or 20 targets.
- Print or draw the weights (see Exercise 10.3). Which targets get high weights?

## Related exercises (hints only)

- **Exercise 10.3** (visualize the weights): In `draw()`, use `v.brain.weights[i]` as the brightness (or size) of target i.
- **Exercise 10.4** (other rules): Mark some targets as good and some as bad. What should the error be when the vehicle comes close to a bad one?

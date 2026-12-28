# Example 2.6: Attraction

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.9 Gravitational Attraction (Forces.pdf, pages 25-32).
Files: [Example_2_6_Attraction.pde](Example_2_6_Attraction.pde) (main), [Mover.pde](Mover.pde), [Attractor.pde](Attractor.pde) (classes).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_6_Attraction
```

## What it does

A big gray circle sits still in the center: the **Attractor**. A small ball (the Mover) is pulled toward it by gravity and **swings around it in a loop**, like a planet around a sun.

**My change:** the book says the Mover is unchanged from Example 2.1, which starts at rest. Then it would just fall straight in and swing back and forth on a line. I gave it a small sideways start velocity (1, 0) so it orbits. Set it to (0, 0) in the Mover tab to see the difference.

## The gravity formula

```
F = (G × m1 × m2) / r²  ×  r̂
```

- **G**: the gravitational constant (6.67 × 10⁻¹¹ in reality). Here: a knob to make gravity stronger or weaker. G = 0.4.
- **m1, m2**: the two masses. Bigger mass → stronger pull.
- **r̂**: the unit vector from one object to the other: the **direction**.
- **r²**: the distance squared. You **divide** by it: farther away → *much* weaker (twice as far → 4× weaker).

Every object with mass attracts every other. The apple pulls the earth too, but the earth is so big we only notice it one way.

## From formula to code

```java
PVector force = PVector.sub(location, m.location);  // arrow from mover to attractor
float distance = force.mag();                        // its length = the distance!
distance = constrain(distance, 5.0, 25.0);
force.normalize();                                   // direction r̂
float strength = (G * mass * m.mass) / (distance * distance);
force.mult(strength);                                // magnitude
return force;
```

1. Direction: `attractor − mover`, like "toward the mouse" in [Example 1.10](../../../01_Vectors/sketches/Example_1_10_AccelerateTowardsMouse/NOTES.md).
2. Smart trick: before normalizing, `mag()` of that same vector **is** the distance.
3. **`constrain(distance, 5, 25)`**: a practical cheat. Dividing by a tiny distance (0.0001) gives a gigantic force and the mover shoots off screen. Dividing by a huge one (500² = 250,000) makes the force almost nothing. So the distance used is never below 5 or above 25.

## How the objects talk to each other

The book lists options (`attraction(a, m)`, `a.attract(m)`, `m.attractedTo(a)`...) and picks:

```java
PVector force = a.attract(m);   // the Attractor computes the force...
m.applyForce(force);            // ...the Mover receives it like any other force
```

That keeps `applyForce()` as the one way forces enter a Mover.

## Key idea

**Gravitational attraction = direction (target − location, normalized) × strength (G·m1·m2 / d²)**, with the distance constrained so it stays well-behaved.

## Things to try

- Change G to 1 or 0.1.
- Remove the `constrain()` line. What happens when the Mover gets close?
- Give the Mover velocity (0, 0), or (2, 0).

# Example 2.3: Gravity scaled by mass

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.6 Gravity on Earth and Modeling a Force (Forces.pdf, pages 15-17).
Files: [Example_2_3_GravityScaledByMass.pde](Example_2_3_GravityScaledByMass.pde) (main), [Mover.pde](Mover.pde) (class, same as Example 2.2).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_3_GravityScaledByMass
```

## What it does

Same 100 balls as [Example 2.2](../Example_2_2_ForcesManyMovers/NOTES.md), but now **they all fall at the same rate** and hit the floor together, big and small. Only sideways they still spread out: small ones drift right faster.

(The book only shows the loop in `draw()`. Note the wind is 0.001 here, ten times weaker than in 2.2. That's the book's value.)

## Galileo's experiment

Example 2.2 had a mistake compared to the real world: small balls fell faster. But drop a heavy and a light ball from the Leaning Tower of Pisa (Galileo, 1589, according to legend) and they land **at the same time**.

Why? Gravity's **force** is bigger on a bigger mass: **F = m × g**. Then a = F / m = (m × g) / m = **g**. The mass cancels out! Every object gets the same acceleration from gravity.

## The code

```java
float m = movers[i].mass;
PVector gravity = new PVector(0, 0.1*m);   // force scaled by mass
```

Inside `applyForce()` it gets divided by mass again, so the acceleration is always (0, 0.1), whatever the mass.

The wind is **not** scaled by mass, so for wind a = 0.001 / m: small ones still get blown more. That's realistic too: a leaf blows away, a rock doesn't.

## Key idea

**Gravity (near the earth) gives every object the same acceleration**, because its force grows with mass. In code: multiply gravity by mass, and `applyForce()` cancels it out again.

## Things to try

- Scale the wind by mass too. What do you expect?
- Make one Mover much heavier (mass 20) and watch it fall next to a small one.

## The process for modeling a force

From here the book models real forces (friction, drag, gravity) the same way:
1. Understand the concept.
2. Split the formula into **direction** and **magnitude**.
3. Write code that builds that `PVector` and passes it to `applyForce()`.

Reading formulas: evaluate the right side and assign it to the left (like code); check what is a vector (arrow on top or a hat ^) and what is a scalar; symbols next to each other are multiplied.

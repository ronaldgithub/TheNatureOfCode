# Example 2.5: Fluid Resistance

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.8 Air and Fluid Resistance (Forces.pdf, pages 20-25).
Files: [Example_2_5_FluidResistance.pde](Example_2_5_FluidResistance.pde) (main), [Mover.pde](Mover.pde), [Liquid.pde](Liquid.pde) (classes).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_5_FluidResistance
```

## What it does

A tall window. Balls fall from the top through air (no drag) into water (the gray bottom half). When they hit the water they **slow down sharply**. Small balls slow down much more than big ones. Then they sink slowly and bounce gently on the bottom.

**My change:** the book creates every Mover at x = 0, which stacks all 100 on the left edge (half outside the window). I start them at a random x so you can see each one fall. Change `random(width)` back to `0` to see the book's version.

## The drag formula

```
Fd = -½ ρ v² A Cd v̂
```

Simplified for Processing:
- **−½**: a constant; the minus matters (opposite to velocity), the ½ doesn't.
- **ρ** (rho): density of the liquid → take 1.
- **v²**: speed squared. `speed = velocity.mag()`.
- **A**: frontal area → ignore (pretend everything is a sphere).
- **Cd**: coefficient of drag, like μ for friction. We choose it.
- **v̂**: velocity unit vector.

What's left:

```
drag = -1 * Cd * speed² * v̂
```

- **direction** = −1 × v̂ (opposite to motion, just like friction)
- **magnitude** = Cd × speed²

The big difference with friction: **drag depends on speed** (squared). Fast → huge drag. Standing still → no drag at all.

## The code step by step

**The Liquid class** is just a rectangle with a drag coefficient `c`, and a `display()`.

**Two new Mover functions:**

```java
boolean isInside(Liquid l) {
  if (location.x > l.x && location.x < l.x + l.w &&
      location.y > l.y && location.y < l.y + l.h) {
    return true;
  } ...
}
```

Is the location inside the rectangle? Four comparisons, all must be true (`&&`).

```java
void drag(Liquid l) {
  float speed = velocity.mag();
  float dragMagnitude = l.c * speed * speed;   // magnitude
  PVector drag = velocity.get();               // copy!
  drag.mult(-1);                               // direction
  drag.normalize();
  drag.mult(dragMagnitude);                    // together
  applyForce(drag);
}
```

**In `draw()`:** the main program connects the two objects: `if (movers[i].isInside(liquid)) movers[i].drag(liquid);`.

**Why do small balls slow down more?** a = F / m again. The "slowing down" is an acceleration; a smaller mass gets more of it.

## Key idea

**Drag = opposite to velocity, with strength Cd × speed².** Objects talk to each other by passing one into the other's function (`drag(liquid)`).

## Things to try

- Make `c` 0.5 (like syrup) or 0.01 (like air).
- Put the liquid in the middle third of the window instead of the bottom half.

## Related exercises (do them yourself!)

- **Exercise 2.5:** drop balls from different heights. How does that change the drag when they hit the water?
- **Exercise 2.6:** boxes falling into water, with drag depending on the width of the side that hits the water.
- **Exercise 2.7:** lift: drag that also works *perpendicular* to velocity, like an airplane wing.

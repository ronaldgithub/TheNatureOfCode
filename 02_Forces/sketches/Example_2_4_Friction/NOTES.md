# Example 2.4: Including friction

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.7 Friction (Forces.pdf, pages 17-20).
Files: [Example_2_4_Friction.pde](Example_2_4_Friction.pde) (main), [Mover.pde](Mover.pde) (class, same as Example 2.2).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_4_Friction
```

## What it does

The balls fall and bounce like before, but now friction keeps working against their motion. The bounces get lower, the sideways drift slows down, and they **don't reach the right side** of the window any more. Compare with [Example 2.2](../Example_2_2_ForcesManyMovers/NOTES.md), where they kept going.

(The book only shows `draw()`; `setup()` and the Mover are from Example 2.2.)

## The friction formula

```
Friction = -1 * μ * N * v̂
```

- **v̂**: the velocity unit vector (direction of motion, length 1).
- **-1**: friction points **opposite** to the motion.
- **μ** (mu): coefficient of friction: ice is low, sandpaper is high. We choose it.
- **N**: the normal force, the surface pushing back against the object (Newton's third law). Really it depends on gravity and the slope's angle (trigonometry, Chapter 3). For now: **N = 1**.

Split into the two parts:
- **direction** = −1 × v̂
- **magnitude** = μ × N

Friction is a **dissipative** force: it takes energy out of the system (motion → heat). That's why things stop.

## The code step by step

```java
float c = 0.01;                               // μ (and N = 1)
PVector friction = movers[i].velocity.get();  // COPY of velocity
friction.mult(-1);                            // opposite direction
friction.normalize();                         // length 1
friction.mult(c);                             // length c
movers[i].applyForce(friction);
```

- **`get()` makes a copy.** Without it, `mult(-1)` would reverse the Mover's real velocity! (Same reference trap as in Example 2.2.) Newer Processing calls this `copy()`; `get()` is the 1st-edition name and still works.
- **Normalize** because friction's strength doesn't depend on speed (in this simple model): fast or slow, the same push back.

## Key idea

**Friction = a small force opposite to velocity**: direction from `-velocity`, normalized, times μ. It always slows things down, never speeds them up.

## Things to try

- Make `c` 0.1. How fast do they stop now?
- Make `c` negative, e.g. −0.01. What happens? (Is that still friction?)

## Related exercise (do it yourself!)

- **Exercise 2.4:** pockets of friction: only certain areas have friction, each with its own strength. Some pockets could even *speed up* objects.

# Example 3.10: Swinging pendulum

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.9 Trigonometry and Forces: The Pendulum (Oscillation.pdf, pages 27-33).
Files: [Example_3_10_Pendulum.pde](Example_3_10_Pendulum.pde) (main), [Pendulum.pde](Pendulum.pde) (class).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_10_Pendulum
```

## What it does

A pendulum hangs from the top of the window. It starts at 45 degrees, swings back and forth, and each swing is a little smaller until it slowly comes to rest.

## The physics, with a trig twist

The bob would just fall straight down if there were no arm. The arm keeps it on a circle, so only **part** of gravity makes it swing: the part perpendicular to the arm.

Split the gravity force **Fg** into a right triangle. Gravity is the hypotenuse, and the part along the swing (**Fp**) is the side opposite the angle θ:

```
sin(θ) = Fp / Fg   →   Fp = Fg * sin(θ)
```

With F = M × A (and gravity as a made-up constant):

```
angular acceleration = -1 * gravity * sin(θ) / r
```

- **−1**: the acceleration always points back toward the rest position (θ = 0).
- **/ r**: a longer arm swings slower.
- At θ = 0, `sin(0) = 0`: no acceleration at the bottom. At 90°, the maximum.

## The code step by step

**update(): angular motion, as in section 3.2:**

```java
aAcceleration = (-1 * gravity / r) * sin(angle);
aVelocity += aAcceleration;
angle += aVelocity;
aVelocity *= damping;          // 0.995: lose 0.5% speed every frame
```

The **damping** is a trick: instead of modelling friction and air resistance (Chapter 2), just shrink the velocity a little each frame.

**display(): polar to Cartesian (section 3.5):**

```java
location.set(r*sin(angle), r*cos(angle), 0);
location.add(origin);
```

Note: **x uses sin and y uses cos**, the other way around from Example 3.4. That's because the angle is measured from **straight down**, not from the positive x-axis. Then add `origin`, because the location is relative to the pivot.

**`origin_.get()`** in the constructor makes a copy of the PVector, so the Pendulum has its own origin (the same reference trap as in Chapter 2).

## Key idea

**Pendulum = angular motion with `aAcceleration = -gravity/r * sin(angle)`**, drawn with polar → Cartesian from the pivot.

## Things to try

- Set `damping` to 1. Does it swing forever?
- Start at `angle = PI - 0.01` (almost upside down).
- Make the arm 50 instead of 125. Faster or slower?
- Make two pendulums with different lengths side by side and watch them drift out of step.

## Related exercises (do them yourself!)

- **Exercise 3.12:** chain pendulums: the end of one is the origin of the next. (Wildly wrong physically, but interesting.)
- **Exercise 3.13:** with trig, what is the magnitude of the normal force on a sled on an incline?
- **Exercise 3.14:** a box sliding down an incline with friction.

# Example 6.4: Flow field following

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.6 Flow Fields (AutonomousAgents.pdf, pages 17-23).
Files: [Example_6_4_FlowField.pde](Example_6_4_FlowField.pde) (main), [FlowField.pde](FlowField.pde), [Vehicle.pde](Vehicle.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_4_FlowField
```

## What it does

A grid of faint little arrows that swirl smoothly across the window (the **flow field**), and 120 small triangles drifting along them like leaves on a river, each at its own speed. **SPACE** hides or shows the arrows. **Click** for a completely new field.

(The book shows the FlowField class and `follow()`. The drawing of the field, the 120 vehicles with random speeds, and the keys follow the web version.)

## What is a flow field?

Think of the window as a grid. In every cell lives an arrow (a vector). A vehicle asks: **"Which arrow is beneath me? That's my desired velocity!"**

## The grid: a 2D array

```java
PVector[][] field;
cols = width/resolution;    // resolution 20: one arrow per 20x20 pixels
rows = height/resolution;
field = new PVector[cols][rows];
```

One arrow per pixel would be overkill. With a resolution of 20 the 640×360 window has 32×18 = 576 arrows.

## Filling it: however you like

All pointing right, random, ... or with **2D Perlin noise** mapped to an angle:

```java
float theta = map(noise(xoff, yoff), 0, 1, 0, TWO_PI);
field[i][j] = new PVector(cos(theta), sin(theta));    // polar → Cartesian, length 1
```

Neighbor cells get similar angles (that's what noise does), so the field flows smoothly. Clicking picks a new `noiseSeed()`: a new field.

## Looking it up

```java
PVector lookup(PVector lookup) {
  int column = int(constrain(lookup.x/resolution, 0, cols-1));
  int row = int(constrain(lookup.y/resolution, 0, rows-1));
  return field[column][row].get();      // a COPY
}
```

- Location ÷ resolution = which cell.
- `constrain()`: a vehicle just outside the window must not look outside the array.
- `get()`: otherwise `desired.mult(maxspeed)` would change the field's own arrow!

## Following it

```java
PVector desired = flow.lookup(location);
desired.mult(maxspeed);
PVector steer = PVector.sub(desired, velocity);
steer.limit(maxforce);
applyForce(steer);
```

The same old formula; only the desired velocity comes from somewhere else. (Reynolds looks up the arrow at the *predicted* location; this simpler version uses the current one.)

## Key idea

**A flow field = a 2D array of desired velocities. Look up your cell, steer toward that arrow.**

## Things to try

- Resolution 10 or 40.
- Change the `0.1` noise steps to `0.02` (smooth) or `0.5` (wild).
- Make every vector point to the right, or random.

## Related exercises (do them yourself!)

- **Exercise 6.6:** a field where every vector points toward the center of the window.
- **Exercise 6.7:** let the field change over time (hint: the third dimension of Perlin noise).
- **Exercise 6.8:** seed the field from an image, e.g. pointing from dark to light.

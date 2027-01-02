# Example 3.11: A Spring connection

Book: *The Nature of Code* (1st ed.), Chapter 3 Oscillation, 3.10 Spring Forces (Oscillation.pdf, pages 34-41).
Files: [Example_3_11_Spring.pde](Example_3_11_Spring.pde) (main), [Spring.pde](Spring.pde) (class), [Bob.pde](Bob.pde) (class).

```powershell
Invoke-Sketch 03_Oscillation\sketches\Example_3_11_Spring
```

## What it does

A ball (the **bob**) hangs from a small square (the **anchor**) on a spring. Gravity pulls it down, the spring pulls it back, and it bounces up and down until it settles. **Grab the bob with the mouse**, pull it sideways or down, and let go: it swings and bounces like a real weight on a rubber band.

(The book shows the Spring class and the main program. The Bob class and the dragging follow the book's web version. `constrainLength()` is left out on purpose: filling in its blanks is Exercise 3.15.)

## Hooke's law

"As the extension, so the force":

```
F_spring = -k * x
```

- **k**: the spring constant. Stiff spring = large k, stretchy spring = small k. Here 0.1.
- **x**: the displacement: current length − rest length.
- **−**: the force works *against* the stretch. Stretched → pulls back toward the anchor. Squashed → pushes away.

## The force as a vector

Like every force: a **direction** and a **magnitude**.

```java
PVector force = PVector.sub(b.location, anchor);  // anchor → bob
float d = force.mag();                            // current length
float stretch = d - len;                          // x in Hooke's law

force.normalize();                                // direction
force.mult(-1 * k * stretch);                     // magnitude (and sign)
b.applyForce(force);
```

One vector does double duty: its **length** is the spring's current length, and its **direction** (normalized) is the direction of the force. The same pattern as the gravitational attraction in Example 2.6.

## Design choice: connect() applies the force itself

With the Attractor we wrote:

```java
PVector force = a.attract(mover);
mover.applyForce(force);
```

Here `spring.connect(bob)` calls `applyForce()` **inside** the function. Both are fine. Showing every force in `draw()` made force accumulation clearer in Chapter 2. Now that's familiar, hiding the detail inside the object keeps `draw()` short.

## The Bob

It's the Mover from Chapter 2 with three extras:
- `velocity.mult(damping)` (0.98) in `update()`: a quick friction trick, as in the pendulum. Without it the bob would bounce forever.
- `mass = 24`, so with gravity (0, 2) it hangs noticeably below the rest length.
- Dragging: `clicked()` checks if the mouse is on the bob and remembers the offset; `drag()` puts the bob at the mouse while dragging; `stopDragging()` on release. The main tab calls them from `mousePressed()` and `mouseReleased()`.

**Book bug:** the book's `displayLine()` uses `stroke(255)`, white on a white background. I changed it to `stroke(0)`.

## Key idea

**Spring force = `-k * (currentLength - restLength)` along the line from anchor to bob.** Pull far → strong force; pull a little → weak force.

## Things to try

- Make `k` 0.01 (very stretchy) or 0.5 (very stiff).
- Set `damping` to 1.0. Then 0.9.
- Add a little wind: `bob.applyForce(new PVector(0.5, 0));`.
- Drag the bob above the anchor and let go.

## Related exercises (do them yourself!)

- **Exercise 3.15:** fill in the blanks of `constrainLength(Bob b, float minlen, float maxlen)`, so the spring can't get shorter than `minlen` or longer than `maxlen`.
- **Exercise 3.16:** a system of several bobs and springs. How would you connect a bob to another bob with no fixed anchor?

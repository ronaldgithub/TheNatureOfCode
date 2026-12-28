# Example 2.2: Forces acting on many objects

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.4 Dealing with Mass and 2.5 Creating Forces (Forces.pdf, pages 8-15).
Files: [Example_2_2_ForcesManyMovers.pde](Example_2_2_ForcesManyMovers.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_2_ForcesManyMovers
```

## What it does

100 balls of random sizes all start in the top-left corner (0, 0). They all get the **same** wind and gravity. The **small ones fly ahead**: they fall faster and drift right faster. The big ones lag behind.

That's Newton's second law: **a = F / m**. Same force, smaller mass → bigger acceleration.

(Window size 640 × 360 is my choice; the book doesn't give one.)

## A constructor with arguments

```java
Mover(float m, float x, float y) {
  mass = m;
  location = new PVector(x, y);
  ...
}
```

In Example 2.1 every Mover was the same (mass 1 at (30, 30)). Now you pass the mass and start location in, so each Mover can be different:

```java
movers[i] = new Mover(random(0.1, 5), 0, 0);
```

## The reference trap (2.4): why not `force.div(mass)`?

The obvious version of `applyForce()` has a nasty bug:

```java
void applyForce(PVector force) {
  force.div(mass);          // DANGER: changes the caller's vector!
  acceleration.add(force);
}
```

When you pass an object to a function, you pass a **reference** to it, not a copy. So `force.div(mass)` changes the *original* `wind` vector in `draw()`. Mover 1 divides wind (1, 0) by its mass 10 → wind is now (0.1, 0) for everyone. Mover 2 then gets the already-divided wind, and divides it again...

Fixes:
- make a copy first: `PVector f = force.get(); f.div(mass);`
- or use the **static** version (that's what this sketch does): `PVector f = PVector.div(force, mass);` makes a new vector and leaves `force` alone. (Static vs. non-static: see [Example 1.10](../../../01_Vectors/sketches/Example_1_10_AccelerateTowardsMouse/NOTES.md).)

## Where do forces come from? (2.5)

Two ways:
1. **Make one up.** You're the creator of this world. `new PVector(0.01, 0)` is a wind. Done.
2. **Model one.** Take a real physics formula and translate it to code (friction, drag, gravity: Examples 2.4-2.6).

## Key idea

**One class, many objects, each with its own mass**, all getting the same forces. Different masses → different motion, for free.

## Things to try

- Give them all the same mass (e.g. `new Mover(1, 0, 0)`). What changes?
- Start them at random x: `new Mover(random(0.1, 5), random(width), 0)`.

## Related exercises (do them yourself!)

- **Exercise 2.2:** rewrite `applyForce()` with the static `div()` instead of `get()`. (Look at this sketch's Mover tab only *after* trying it!)
- **Exercise 2.3:** instead of bouncing, an invisible force pushes objects back from the edges, stronger the closer they are.

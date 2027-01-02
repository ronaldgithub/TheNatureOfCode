# Example 6.9: Flocking

Book: *The Nature of Code* (1st ed.), Chapter 6 Autonomous Agents, 6.13 Flocking (AutonomousAgents.pdf, pages 49-55).
Files: [Example_6_9_Flocking.pde](Example_6_9_Flocking.pde) (main), [Flock.pde](Flock.pde), [Boid.pde](Boid.pde).

```powershell
Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_9_Flocking
```

## What it does

A hundred small triangles start in the middle, flying in random directions. Within seconds they **group into flocks** that swoop around the window together, split up, merge again, and wrap around the edges. Nobody leads. **Drag the mouse** to add boids.

(The book shows the rules, the Flock class and this main tab. The window is bigger than the book's 300×200; dragging follows the web version.)

## Reynolds's boids (1986)

"Boid" = a bird-like object. Three rules, each a steering force, all **local** (only neighbors within 50 pixels count):

1. **Separation** (avoidance): steer to avoid colliding with your neighbors. *(Example 6.7.)*
2. **Alignment** (copy): steer in the same direction as your neighbors. Desired = their **average velocity**.
3. **Cohesion** (center): steer toward the center of your neighbors. **Seek** their **average location**.

```java
void flock(ArrayList<Boid> boids) {
  PVector sep = separate(boids);
  PVector ali = align(boids);
  PVector coh = cohesion(boids);
  sep.mult(1.5);
  ali.mult(1.0);
  coh.mult(1.0);
  applyForce(sep);
  applyForce(ali);
  applyForce(coh);
}
```

Everything from this chapter comes together: steering forces, group behaviors, weighted combinations.

## Why "only neighbors"?

If alignment used the average of **all** boids, every boid would know what the whole flock does. That's not how birds or ants work: they only sense what's near. The fact that the flock still looks coordinated, from local rules only, is exactly what makes it a **complex system**: emergence.

**Cooperation** (alignment, cohesion) and **competition** (separation, for space) together. Take one away and the complexity disappears.

## The Flock

The ParticleSystem of Chapter 4, with one change: every boid gets the whole list:

```java
for (Boid b : boids) {
  b.run(boids);
}
```

## Key idea

**Flocking = separation + alignment + cohesion, each only over nearby neighbors, weighted and added.** Group behavior emerges; there's no leader.

## Things to try

- Set one of the weights to 0. Which rule does what?
- `neighbordist = 100`, or `20`.
- `maxforce = 0.2`: twitchier boids.

## Related exercises (do them yourself!)

- **Exercise 6.15:** boids that only see neighbors in their field of view (hint: the dot product).
- **Exercise 6.16:** combine flocking with other steering behaviors.
- **Exercise 6.17:** Gary Flake's fourth rule, "view": move sideways away from a boid that blocks your view.
- **Exercise 6.18:** let all the parameters change over time (Perlin noise or user input).
- **Exercise 6.19:** visualize the flock in a completely different way.

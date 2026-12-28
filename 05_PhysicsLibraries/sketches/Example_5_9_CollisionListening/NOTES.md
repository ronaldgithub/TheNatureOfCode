# Example 5.9: CollisionListening

Book: *The Nature of Code* (1st ed.), Chapter 5 Physics Libraries, 5.12 Bringing It All Back Home to Forces and 5.13 Collision Events (PhysicsLibraries.pdf, pages 45-51).
Files: [Example_5_9_CollisionListening.pde](Example_5_9_CollisionListening.pde) (main), [Particle.pde](Particle.pde), [Boundary.pde](Boundary.pde).

```powershell
Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_9_CollisionListening
```

## What it does

Small gray circles rain down onto a floor and pile up. **Whenever two circles touch, both turn red.** Circles that only touch the floor stay gray.

(The book shows the Particle constructor and `beginContact()`; the rest follows the web version.)

## First: forces in Box2D (5.12)

No example in the book for this section, but worth knowing. Global gravity: `box2d.setGravity(0, -20)`. Any other force: the body has an `applyForce()`, you don't need to write one:

```java
void applyForce(Vec2 force) {
  Vec2 pos = body.getWorldCenter();
  body.applyForce(force, pos);    // the force AND where on the body it pushes
}
```

Box2D lets you choose *where* the force acts; at the center it just pushes, off-center it also spins. The Chapter 2 attraction formula can be rewritten with Vec2 (`length()`, `mulLocal()`), entirely in world units.

## Collision events

How do you know *when* things collide? Not by checking distances yourself: that's re-implementing Box2D. Box2D tells you, with a **callback** function, just like Processing calls `mousePressed()`:

```java
box2d.listenForCollisions();    // in setup(): turn it on

void beginContact(Contact cp) { // called when two shapes start touching
  ...
}
void endContact(Contact cp) {   // called when they stop touching
}
```

(Also `preSolve()` and `postSolve()`, beyond the book.) Needs `import org.jbox2d.dynamics.contacts.*;`.

## Who collided? Three questions

```java
Fixture f1 = cp.getFixtureA();       // 1. Contact, which fixtures?
Fixture f2 = cp.getFixtureB();
Body b1 = f1.getBody();              // 2. Fixtures, which bodies?
Body b2 = f2.getBody();
Object o1 = b1.getUserData();        // 3. Bodies, which of OUR objects?
Object o2 = b2.getUserData();
```

Step 3 only works because every object told its body who it is, in its constructor:

```java
body.setUserData(this);    // "this" = this Particle
```

Box2D doesn't know about our classes, so `getUserData()` returns a plain `Object`. Two more steps:

- **Check the type**: it could be the Boundary! `if (o1.getClass() == Particle.class && ...)`.
- **Cast it**: `Particle p1 = (Particle) o1;`.

(I also gave the Boundary `setUserData(this)`. Otherwise `getUserData()` would be `null` for the floor, and `o1.getClass()` would crash.)

## Careful

You **can't create or destroy bodies inside** `beginContact()` (Box2D is in the middle of its step). Instead, set a flag like `markForDeletion = true` and handle it in `draw()`.

## Key idea

**`listenForCollisions()` + `beginContact(Contact cp)`. Contact → fixtures → bodies → `getUserData()` → your object (check its type, cast it).**

## Things to try

- Let the floor change color too when hit (give Boundary a `change()`).
- Use `endContact()` to turn them gray again when they separate.
- Print `println(frameCount)` in `beginContact()` to see how often it fires.

## Related exercises (do them yourself!)

- **Exercise 5.10:** take a force calculation from an earlier chapter (e.g. attraction) into Box2D.
- **Exercise 5.11:** use polymorphism (Chapter 4) so you don't have to test `getClass()`.
- **Exercise 5.12:** particles that disappear when they collide (remember the "can't destroy here" rule).

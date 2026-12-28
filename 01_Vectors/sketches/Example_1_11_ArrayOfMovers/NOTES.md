# Example 1.11: Array of movers accelerating towards the mouse

Book: *The Nature of Code* (1st ed.), Chapter 1 Vectors, 1.10 Interactivity with Acceleration (Vectors.pdf, pages 33-35).
Files: [Example_1_11_ArrayOfMovers.pde](Example_1_11_ArrayOfMovers.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 01_Vectors\sketches\Example_1_11_ArrayOfMovers
```

## What it does

Twenty balls start at random places and all chase the mouse, like a swarm. Each one overshoots and swings back on its own path, so they don't clump into one ball. (They do slowly bunch up over time, because they all follow the same rule.)

## What changed from Example 1.10

**The main tab:** one `Mover` became an **array** of 20.

```java
Mover[] movers = new Mover[20];      // room for 20 movers (still empty!)

for (int i = 0; i < movers.length; i++) {
  movers[i] = new Mover();           // create each one
}
```

Two steps: `new Mover[20]` makes the array with 20 empty slots (`null`); the loop fills each slot with a real object. Forget the loop and you get a `NullPointerException`.

```java
for (int i = 0; i < movers.length; i++) {
  movers[i].update();
  movers[i].checkEdges();
  movers[i].display();
}
```

In `draw()`: same three calls as before, now for every mover.

**The Mover class:** only the constructor changed.

```java
location = new PVector(random(width), random(height));   // random start
velocity = new PVector(0, 0);
topspeed = 4;
```

`update()` is the same 4-step algorithm as Example 1.10.

## Key idea

**Write the behavior once in a class, then make as many objects as you want.** The class doesn't care whether there's 1 or 1000. This is where `PVector` + classes start to pay off.

## Things to try

- Make it 200 movers. Does it still run smoothly?
- Give each mover its own random `topspeed` (e.g. `random(2, 6)`). Does the swarm look more alive?
- Give each one its own size or color as extra data in the class.

## The Ecosystem Project (step 1)

The book suggests building one project through the whole book: an ecosystem of creatures. Step 1: invent rules for a creature (nervous fly, swimming fish, hopping bunny...) and control its motion **only through acceleration**. Give it personality through how it moves, not how it looks.

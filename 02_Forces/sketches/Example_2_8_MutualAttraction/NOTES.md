# Example 2.8: Mutual attraction

Book: *The Nature of Code* (1st ed.), Chapter 2 Forces, 2.10 Everything Attracts (or Repels) Everything (Forces.pdf, pages 34-37).
Files: [Example_2_8_MutualAttraction.pde](Example_2_8_MutualAttraction.pde) (main), [Mover.pde](Mover.pde) (class).

```powershell
Invoke-Sketch 02_Forces\sketches\Example_2_8_MutualAttraction
```

## What it does

Twenty balls at random places, no Attractor. **Every ball attracts every other ball.** They start at rest, drift toward each other, form clusters, swing around and through each other, and the clusters pull toward each other too.

## What changed

**1. `attract()` moved into the Mover.** It's the same function as in the Attractor ([Example 2.6](../Example_2_6_Attraction/NOTES.md)). Now every Mover can attract another Mover.

**2. A nested loop in `draw()`:**

```java
for (int i = 0; i < movers.length; i++) {
  for (int j = 0; j < movers.length; j++) {
    if (i != j) {
      PVector force = movers[j].attract(movers[i]);
      movers[i].applyForce(force);
    }
  }
  movers[i].update();
  movers[i].display();
}
```

Read it as: "for every mover **i**, let every other mover **j** pull on it, then update and draw i." With 20 movers that's 20 × 19 = 380 force calculations per frame. (With 1000 movers it would be almost a million: this way of doing it gets slow fast.)

**3. `if (i != j)`: don't attract yourself!** Without it, a mover would pull on itself with distance 0. The direction would be (0, 0), so normalize gives nothing, but it's pointless and the book skips it on purpose.

**4. Newton's third law, for free.** When j pulls on i, later in the loop i pulls on j with the same strength in the opposite direction. The pairs of forces from 2.1 appear by themselves.

**About `G`:** the book's main tab says `float g = 0.4;` (lowercase) but `attract()` uses `G` (uppercase). Java is case-sensitive, so that doesn't compile as printed. Here it's `G` in both places.

## Key idea

**Everything attracts everything: give the attract function to every object and loop over all pairs (except yourself).**

## Things to try

- Make it 50 movers. Still smooth?
- Change `G` to 1 or 0.1.
- Make one mover very heavy (`movers[0].mass = 10;` in `setup()`). Does it become a "sun"?

## Related exercise (do it yourself!)

- **Exercise 2.10:** turn attraction into **repulsion**: movers attracted to the mouse but repelling each other. Hint: which single sign would make a force point the other way?

## The Ecosystem Project (step 2)

Add forces to your creature: food it's attracted to, a predator it flees from. Can you design forces from a creature's *desires*?

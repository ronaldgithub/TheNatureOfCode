# Example 9.5: Evolution ecosystem

Book: *The Nature of Code* (1st ed.), Chapter 9 The Evolution of Code, 9.13 (EvolutionOfCode.pdf, pages 46-54).
Files: [Example_9_5_EvolutionEcosystem.pde](Example_9_5_EvolutionEcosystem.pde) (main), [World.pde](World.pde), [Bloop.pde](Bloop.pde), [DNA.pde](DNA.pde), [Food.pde](Food.pde) (classes).

```powershell
Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_5_EvolutionEcosystem
```

## What it does

Black circles ("bloops") of different sizes wander around. Small ones zip around fast; big ones drift slowly. Gray squares are food. Bloops slowly fade (their health drops); when one dies, it disappears and leaves food behind. Bloops that touch food get darker again. Every now and then a bloop makes a copy of itself. Over time, the population tends toward **medium-sized** bloops. Click or drag to add new random bloops.

Before you run it, guess: what size will survive best?

(The book shows parts of the classes; the full code follows the web version.)

## Survival of the survivors

All the GAs so far were unnatural: the whole population is born at once, everyone reproduces at the same time, and someone calculates fitness for everyone. Real life is different: creatures are born and die at different times, and nobody hands out fitness scores. It's not "survival of the fittest" but "survival of the survivors": whoever lives longer has more chances to reproduce.

## The world

- **Bloop**: a circle that moves with Perlin noise (Introduction, I.6). It has a radius and a maximum speed.
- **World**: an ArrayList of bloops (it grows and shrinks, like a particle system in Chapter 4) plus the food.
- **Food**: an ArrayList of PVector locations. Now and then new food appears.

### Death is selection

```java
health -= 0.2;              // every frame
boolean dead() { return health < 0.0; }
```

If all bloops lost health at the same rate, they would all live equally long, and nothing could evolve. So there's **food**:

```java
if (d < r/2) {
  health += 100;
  food.remove(i);
}
```

Bloops that find more food live longer. There is no fitness function: dying **is** the selection.

## Genotype and phenotype

One gene does it all:

```java
maxspeed = map(dna.genes[0], 0, 1, 15, 0);
r        = map(dna.genes[0], 0, 1, 0, 50);
```

Gene 0 → tiny and fast (speed 15); gene 1 → big and still. Big bloops overlap food more easily; fast bloops cover more ground. You can't have both.

It's still an array, so it's easy to add genes later.

## Reproduction: asexual

```java
if (random(1) < 0.0005) {
  DNA childDNA = dna.copy();
  childDNA.mutate(0.01);
  return new Bloop(location, childDNA);
}
```

Each frame, a bloop has a 0.05% chance to make a **clone** (with 1% mutation). The longer it lives, the more likely it reproduces (like playing the lottery more often). `copy()` replaces `crossover()`: one parent, one child. It uses `arrayCopy()` to copy the genes into a new array.

That probability matters a lot: too high and the world overpopulates, too low and everything dies out.

### World.run()

Loops backward through the bloops (because some are removed and some added during the loop). A dead bloop is removed and turns into food; a living one may return a child, which is added.

### Differences from the book

- The book's constructor snippet is `Bloop(DNA dna_)`, but the rest of the code calls `new Bloop(location, dna)`. Here it's the two-argument version.
- The book's World uses `new Bloop(l, dna)` where the variable is called `location`. Fixed.
- `health -= 0.2` per frame instead of the book's illustration of 1 (that's what the web version uses).
- `arraycopy()` from the book is `arrayCopy()` in current Processing.

## The outcome

Medium-sized bloops with medium speed survive best. Big ones are too slow to find food; fast ones are too small to touch it. Sometimes you'll see anomalies: a group of big bloops dying in one place leaves lots of food for one big bloop that happens to be there.

## Key idea

Evolution doesn't need a fitness function or generations: if creatures die (selection), reproduce with heredity, and mutate (variation), the population adapts to its environment on its own.

## Things to try

- Change the reproduction chance to 0.001 or 0.0002. Overpopulation or extinction?
- Make food appear more often (`random(1) < 0.01` in Food).
- Draw the average gene value of all bloops in the corner. Does it settle near 0.5?
- Make health loss depend on size (big bloops need more energy): `health -= 0.1 + r/100;`. What evolves now?

## The Ecosystem Project (step 9, hints only)

- **Predators**: a second kind of creature that eats bloops. An "arms race" happens if both sides evolve.
- **Two parents**: when two bloops come close, make a child with `crossover()`.
- **Steering weights as DNA**: seek, separate and align weights (Chapter 6) as genes.
- **Balance**: most worlds explode or die out. What values could you evolve or tune to keep it stable?

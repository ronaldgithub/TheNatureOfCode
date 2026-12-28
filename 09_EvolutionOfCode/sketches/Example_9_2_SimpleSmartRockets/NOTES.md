# Example 9.2: Simple Smart Rockets

Book: *The Nature of Code* (1st ed.), Chapter 9 The Evolution of Code, 9.9 to 9.11 (EvolutionOfCode.pdf, pages 24-38).
Files: [Example_9_2_SimpleSmartRockets.pde](Example_9_2_SimpleSmartRockets.pde) (main), [DNA.pde](DNA.pde), [Rocket.pde](Rocket.pde), [Population.pde](Population.pde) (classes).

```powershell
Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_2_SimpleSmartRockets
```

## What it does

Fifty small rockets launch from the bottom of the window and wobble around in random directions. After 400 frames, a new generation starts. Generation after generation, more rockets fly up toward the black circle at the top. After a while, nearly all of them shoot straight up to it. The text shows the generation and how many frames are left.

(The book shows the main tab and parts of the classes; the rest follows the web version. Lifetime is 400 instead of 500, because the window is 640×360 instead of 640×480.)

## Make your own GA: the three keys (9.9)

The selection and reproduction code hardly changes from project to project. What you design each time:

1. **The variables**: population size and mutation rate. The book's tables show a bigger population needs fewer generations (but more time per generation). Mutation 0% can get stuck forever; 10% is almost random typing again.
2. **The fitness function**: the hardest part. How do you measure, as a number, how well an element is doing?
   - Linear vs. exponential: with 1000 characters, 800 correct (80%) and 801 correct (80.1%) are almost equal. Squaring the score (or `2^score`) makes each extra correct character count much more.
3. **Genotype and phenotype**: how do you encode your object as an array of numbers? A common solution: floats from 0 to 1, with `map()` to turn them into useful ranges, e.g. `size = map(dna.genes[2], 0, 1, 10, 72);`. The DNA class (genotype) and the object that uses it (phenotype) are separate classes.

## Smart Rockets (9.10)

Inspired by Jer Thorp's "Smart Rockets" (2009). Rockets start at the bottom and should reach a target at the top.

### Key 3: Genotype = one force per frame

```java
genes = new PVector[lifetime];
genes[i] = PVector.random2D();
genes[i].mult(random(0, maxforce));
```

The thruster fires a different force every frame. So the DNA is an array of `lifetime` PVectors.

- `PVector.random2D()` gives a vector of length 1 in a random direction. That's better than `new PVector(random(-1,1), random(-1,1))`, which fills a **square** and so favors diagonals (they're longer).
- `maxforce = 0.1` keeps the forces small, because forces add up into velocity every frame.

### The phenotype: a Rocket

The Rocket is the Mover from Chapter 2 (location, velocity, acceleration, `applyForce()`) plus a `DNA` and a gene counter:

```java
applyForce(dna.genes[geneCounter]);
geneCounter = (geneCounter + 1) % dna.genes.length;
```

Each frame, the next force from its DNA pushes it.

### Key 2: Fitness from distance

```java
float d = PVector.dist(location, target);
fitness = pow(1/d, 2);
```

Closer = fitter, so fitness is **1 / distance**. Squared, to make it exponential: at d = 100, fitness is 0.0001; at d = 5, 0.04.

### Key 1: Population size and mutation rate

50 rockets and 1%. Pick something reasonable first, tweak later.

## Putting it together (9.11)

### The Population class

The selection and reproduction code is the same as in the Shakespeare example, now in a `Population` class with `fitness()`, `selection()`, `reproduction()` and one new function, `live()`: run every rocket (like a particle system's `run()`).

### Live first, then evolve

A phrase could be scored right away. A rocket first needs **time to fly**. So the main loop is:

```java
if (lifeCounter < lifetime) {
  population.live();       // let them fly
  lifeCounter++;
} else {
  lifeCounter = 0;         // then evolve
  population.fitness();
  population.selection();
  population.reproduction();
}
```

### Scaling fitness for the mating pool

With 1/d², all fitness values are tiny (like 0.0001). `int(fitness * 100)` would be 0 for everyone, and the mating pool would be empty. So `selection()` first divides each fitness by the **maximum** fitness: the best rocket gets 1.0 (100 entries), the rest less. The book says these functions "haven't changed", but this scaling step is needed (the web version has it).

## Key idea

The GA code stays the same; you design the genotype (here: one force per frame), the phenotype (a Rocket using those forces) and the fitness function (1/distance²). For moving objects, the population must **live** for a while before it can be evaluated.

## Things to try

- Change the population to 10 or 200. How many generations until most rockets reach the target?
- Set `maxforce` to 0.5. What happens?
- Use `1/d` instead of `pow(1/d, 2)`. Is evolution slower?
- Move the target to a corner.
- The book notes this version isn't very interesting: the rockets just evolve "straight up". Example 9.3 adds an obstacle.

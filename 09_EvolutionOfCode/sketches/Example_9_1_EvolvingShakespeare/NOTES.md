# Example 9.1: Genetic algorithm: Evolving Shakespeare

Book: *The Nature of Code* (1st ed.), Chapter 9 The Evolution of Code, 9.1 to 9.8 (EvolutionOfCode.pdf, pages 1-23).
Files: [Example_9_1_EvolvingShakespeare.pde](Example_9_1_EvolvingShakespeare.pde) (main), [DNA.pde](DNA.pde) (class).

```powershell
Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_1_EvolvingShakespeare
```

## What it does

The window fills with 150 phrases of 18 random characters (`k#P!x...`). They change every frame. Within a few seconds, letters like `t`, `o` and spaces show up in the right places. Gradually the whole window fills with `to be or not to be` (plus the odd mutation). The book says it takes about 1000 generations on average with these settings.

(Showing the phrases follows the web version; the book's sketch draws nothing.)

## Why a genetic algorithm?

The **infinite monkey theorem**: a monkey hitting random keys will, in infinite time, type Shakespeare. But the odds are hopeless. With 27 keys, the chance of typing the 39-character phrase "to be or not to be that is the question" is (1/27)^39, about 1 in 6.6 × 10^55. Even at a million tries a second, that takes far longer than the age of the universe.

Brute force doesn't work. A **genetic algorithm** (GA, John Holland) also starts from random phrases, but uses evolution to get to the answer quickly. Of course this problem is silly (we already know the answer). That's the point: with a known answer, we can test that our GA works.

## Darwinian natural selection

Evolution needs three things:

1. **Heredity**: children get properties from their parents.
2. **Variation**: there must be variety in the population (and a way to add new variety).
3. **Selection**: some members get to be parents more than others ("survival of the fittest"). "Fit" means "well suited to its environment". For our monkeys: closest to "to be or not to be".

## The genetic algorithm

**Setup:**

1. **Create a population** of N elements, each with random DNA.

**Draw (repeat):**

2. **Selection**: compute the **fitness** of every element, and build a **mating pool**.
3. **Reproduction**, N times:
   - pick two parents, with a probability based on fitness,
   - **crossover**: combine their DNA into a child,
   - **mutation**: change the child's DNA a little, with a small probability,
   - add the child to the new population.
4. The new population replaces the old one. Go back to step 2.

## The code step by step

### Genotype: an array of characters

```java
char[] genes = new char[target.length()];
genes[i] = (char) random(32, 128);
```

The DNA is a `char[]`, not a String. An array works for any kind of DNA later (floats, PVectors). `(char) random(32, 128)` picks a random printable character from the ASCII table.

The **genotype** is the data (the char array). The **phenotype** is how it's expressed: here the text `getPhrase()` returns. In the rocket example, the genotype is an array of forces and the phenotype is how the rocket flies.

### Fitness

```java
fitness = float(score)/target.length();
```

The fraction of correct characters, from 0 to 1. `float(score)` matters: `score/18` with two ints would be 0.

### The mating pool: a bucket of wooden letters

```java
int n = int(population[i].fitness * 100);
for (int j = 0; j < n; j++) {
  matingPool.add(population[i]);
}
```

Every element goes into the pool `fitness × 100` times. A phrase with fitness 0.5 has 50 entries; one with 0.1 has 10. Picking a random entry is then like spinning a "wheel of fortune": fitter phrases are picked more often, but weak ones still have a chance. This is the custom probability distribution from the Introduction (I.3).

### Crossover: random midpoint

```java
int midpoint = int(random(genes.length));
if (i > midpoint) child.genes[i] = genes[i];
else              child.genes[i] = partner.genes[i];
```

The child gets the first part from one parent and the rest from the other. If one parent has "to be" right and the other "not to be", a child may have both.

### Mutation

```java
if (random(1) < mutationRate) genes[i] = (char) random(32, 128);
```

With a mutation rate of 1%, each character has a 1 in 100 chance of becoming random. This brings in **variation**: characters that no one in the population has can still appear.

### Difference from the book

The book's full listing of `crossover()` calls `new DNA(genes.length)`, but DNA only has a constructor without arguments. Here it's `new DNA()` (the earlier snippet in 9.7 also uses `new DNA()`).

## Key idea

A GA = a population + fitness + selection (fitness-weighted mating pool) + reproduction (crossover + mutation), repeated each generation. Random variation plus selection finds a solution in a tiny fraction of the time brute force would need.

## Things to try

- Change `totalPopulation` to 300, 1000 or 50. The book's table (9.9): 150 → about 1089 generations; 1000 → about 71.
- Set `mutationRate` to 0 and run it a few times. Sometimes it solves quickly, sometimes never. Why? Then try 0.1.
- Change the target to a longer phrase. Does it still work?
- Add `println(frameCount)` when one phrase equals the target, then `noLoop()`. (That's part of Exercise 9.6.)

## Related exercises (hints only)

- **Exercise 9.1** (random strings): How many random 3-letter strings until "cat"? Count tries in a loop. Roughly how many do you expect with 27 letters?
- **Exercise 9.2** (mating pool with Monte Carlo): No pool at all. Pick a random member and a random number; keep the member if the number is below its fitness, otherwise try again (Introduction, I.5).
- **Exercise 9.3** (rank instead of fitness): Sort the population by fitness. The worst gets 1 entry, the next 2, ..., the best gets N.
- **Exercise 9.4** (two different parents): Keep picking b until it is a different object than a. When could this loop forever?
- **Exercise 9.5** (coin-flip crossover): Instead of a midpoint, decide per gene with `random(1) < 0.5`.
- **Exercise 9.6** (report progress, stop when solved): Track the best phrase, the average fitness and the generation number. A `Population` class (like in the rocket examples) keeps `draw()` short.
- **Exercise 9.7** (exponential fitness): Try `score * score` or `pow(2, score)`, then divide by the maximum possible value to get back to 0-1.

# Example 9.4: Interactive selection

Book: *The Nature of Code* (1st ed.), Chapter 9 The Evolution of Code, 9.12 (EvolutionOfCode.pdf, pages 42-46).
Files: [Example_9_4_InteractiveSelection.pde](Example_9_4_InteractiveSelection.pde) (main), [DNA.pde](DNA.pde), [Face.pde](Face.pde), [Population.pde](Population.pde), [Button.pde](Button.pde) (classes).

```powershell
Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_4_InteractiveSelection
```

## What it does

A row of ten simple faces: a colored circle, two square eyes and a rectangular mouth, each in a box. They all look different. Hold the mouse over a face you like: its box is shaded and the number below it goes up. Click "evolve new generation": ten new faces appear, mostly like the ones you gave a high score. After a few generations, the faces start to look like your taste.

(The book shows the main tab and parts of DNA and Face; Population and Button follow the web version.)

## Interactive selection

Karl Sims's installation *Galapagos* (1997): twelve screens with evolving images. The fitness of an image was **how long visitors stood in front of it**. That's interactive selection: a GA where **people** assign the fitness instead of a formula.

## The code step by step

### Genotype: 20 floats from 0 to 1

```java
genes[i] = random(0, 1);
```

### Phenotype: a Face

The Face turns genes into a drawing with `map()`:

```java
float r     = map(g[0], 0, 1, 0, 70);    // head size
color c     = color(g[1], g[2], g[3]);   // head color
float eye_y = map(g[4], 0, 1, 0, 5);     // eye height
...
```

`colorMode(RGB, 1.0)` in `setup()` makes colors go from 0 to 1, so color genes can be used directly.

### Fitness from the mouse

```java
void rollover(int mx, int my) {
  if (mouse inside the box) {
    rolloverOn = true;
    fitness += 0.25;
  }
}
```

Each frame the mouse is over a face, its fitness goes up by 0.25 (15 points per second at 60 fps). Every face starts at 1, so even a face you never looked at has a small chance to be a parent. (That also means the maximum fitness is never 0, which would make the scaling in `selection()` divide by zero.)

### Evolution on a click

Selection and reproduction happen only when you click the button, not on a timer. The rest (mating pool scaled by the max fitness, midpoint crossover, mutation) is the same code as the rocket examples. The mutation rate is higher (5%), so you keep getting some new variety.

### Difference from the book

The book's `display()` uses `genes[5]` for eye x, eye size, mouth position, width and height (probably a copy-paste slip). Then all those features change together. Here every feature has its own gene (0 to 16), so 17 of the 20 genes are used.

## The problem: time

The book's point: this is a demonstration, not a great result. A computer GA can do 60 generations per second with any population size. With interactive selection, a person has to rate every member of every generation. That's slow and tiring, so populations and generation counts stay small. Solutions: hide the rating in normal behavior (like Galapagos), or let many people rate online.

## Key idea

The fitness function doesn't have to be a formula: a person can be the fitness function. Everything else in the GA stays the same. The challenge becomes interaction design: how do you get the ratings?

## Things to try

- Change `fitness += 0.25` to `fitness += 1` and see how quickly one face takes over.
- Set the mutation rate to 0 and to 0.2.
- Add a gene for something new: ear size, nose, or hair (use genes 17-19).
- Try to evolve a particular face, e.g. a big red head with a wide mouth. How many generations does it take?

## Related exercises (hints only)

- **Exercise 9.14** (your own interactive selection): Think of the genotype first. A short melody could be a few floats mapped to pitches (Processing's Sound library can play tones). Rating: what counts as "liking" it?

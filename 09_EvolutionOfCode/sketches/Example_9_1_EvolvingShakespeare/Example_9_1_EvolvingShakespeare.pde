// Example 9.1: Genetic algorithm: Evolving Shakespeare
// The Nature of Code (1st edition), Chapter 9 The Evolution of Code, section 9.8
//
// Run (from the repo root):
//   Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_1_EvolvingShakespeare
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="09_EvolutionOfCode\sketches\Example_9_1_EvolvingShakespeare" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A population of 150 random phrases evolves toward "to be or not to be".
// Every frame is one generation: score each phrase (fitness), build a
// mating pool, and make 150 children with crossover and mutation.
// All phrases are shown in the window, so you can watch them converge.
// (Showing the phrases is from the web version; the book's sketch draws
// nothing. The book's crossover() calls "new DNA(genes.length)", but DNA
// has no such constructor, so here it's "new DNA()".)

float mutationRate;          // mutation rate
int totalPopulation = 150;   // population total
DNA[] population;            // population array
ArrayList<DNA> matingPool;   // mating pool
String target;               // target phrase

PFont f;

void setup() {
  size(640, 360);
  f = createFont("Courier New", 12, true);

  // Initialize the target phrase and mutation rate
  target = "to be or not to be";
  mutationRate = 0.01;

  // Step 1: Initialize the population
  population = new DNA[totalPopulation];
  for (int i = 0; i < population.length; i++) {
    population[i] = new DNA();
  }
}

void draw() {
  // Step 2: Selection
  // Step 2a: Calculate fitness
  for (int i = 0; i < population.length; i++) {
    population[i].fitness();
  }

  // Step 2b: Build the mating pool
  matingPool = new ArrayList<DNA>();
  for (int i = 0; i < population.length; i++) {
    // Add each member n times according to its fitness score
    int n = int(population[i].fitness * 100);
    for (int j = 0; j < n; j++) {
      matingPool.add(population[i]);
    }
  }

  // Step 3: Reproduction
  for (int i = 0; i < population.length; i++) {
    int a = int(random(matingPool.size()));
    int b = int(random(matingPool.size()));
    DNA partnerA = matingPool.get(a);
    DNA partnerB = matingPool.get(b);
    // Step 3a: Crossover
    DNA child = partnerA.crossover(partnerB);
    // Step 3b: Mutation
    child.mutate(mutationRate);
    // Overwrite the population with the new children
    population[i] = child;
  }

  // Draw all the phrases of this generation
  background(255);
  String everything = "";
  for (int i = 0; i < population.length; i++) {
    everything += population[i].getPhrase() + "    ";
  }
  fill(0);
  textFont(f, 12);
  text(everything, 10, 10, width-20, height-20);
}

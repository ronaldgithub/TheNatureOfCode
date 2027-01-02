// Example 9.2: Simple Smart Rockets
// The Nature of Code (1st edition), Chapter 9 The Evolution of Code, section 9.11
//
// Run (from the repo root):
//   Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_2_SimpleSmartRockets
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="09_EvolutionOfCode\sketches\Example_9_2_SimpleSmartRockets" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A population of rockets launches from the bottom. Each rocket's DNA is a
// list of force vectors, one per frame. After 400 frames, the rockets that
// ended closest to the target (the circle) are most likely to be parents
// of the next generation. Over generations they learn to fly to the target.
// (The book shows the main tab and parts of the classes; the rest is from
// the web version. Lifetime 400 instead of 500 so the window is 640x360.)

int lifetime;          // how many frames a generation lives
int lifeCounter;       // which frame are we on?
Population population;
PVector target;

void setup() {
  size(640, 360);
  lifetime = 400;
  lifeCounter = 0;
  target = new PVector(width/2, 24);

  // Step 1: Create the population (mutation rate, population size)
  float mutationRate = 0.01;
  population = new Population(mutationRate, 50);
}

void draw() {
  background(255);

  // The target
  fill(0);
  ellipse(target.x, target.y, 24, 24);

  if (lifeCounter < lifetime) {
    // Step 2: The rockets live their life
    population.live();
    lifeCounter++;
  } else {
    // Lifetime is over: evolve the next generation
    lifeCounter = 0;
    population.fitness();
    population.selection();
    population.reproduction();
  }

  fill(0);
  text("Generation #: " + population.getGenerations(), 10, 18);
  text("Cycles left: " + (lifetime-lifeCounter), 10, 36);
}

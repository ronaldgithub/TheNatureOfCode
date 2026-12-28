// Example 9.3: Smart Rockets
// The Nature of Code (1st edition), Chapter 9 The Evolution of Code, section 9.11
//
// Run (from the repo root):
//   Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_3_SmartRockets
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="09_EvolutionOfCode\sketches\Example_9_3_SmartRockets" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Smart Rockets with two improvements: a wall in the way (rockets that hit
// it stop and get a much lower fitness), and fitness that rewards getting
// close to the target quickly (record distance and finish time).
// Click to move the target.
// (The book shows the main ideas as snippets; the full code follows the
// web version.)

int lifetime;          // how many frames a generation lives
int lifeCounter;       // which frame are we on?
Population population;

Obstacle target;                  // the target is a small square
ArrayList<Obstacle> obstacles;    // things in the way

void setup() {
  size(640, 360);
  lifetime = 300;
  lifeCounter = 0;

  target = new Obstacle(width/2-12, 24, 24, 24);

  // One wall in the middle of the window
  obstacles = new ArrayList<Obstacle>();
  obstacles.add(new Obstacle(width/2-100, height/2, 200, 10));

  float mutationRate = 0.01;
  population = new Population(mutationRate, 50);
}

void draw() {
  background(255);

  target.display();

  if (lifeCounter < lifetime) {
    population.live();
    lifeCounter++;
  } else {
    lifeCounter = 0;
    population.fitness();
    population.selection();
    population.reproduction();
  }

  for (Obstacle obs : obstacles) {
    obs.display();
  }

  fill(0);
  text("Generation #: " + population.getGenerations(), 10, 18);
  text("Cycles left: " + (lifetime-lifeCounter), 10, 36);
}

// Move the target to the mouse
void mousePressed() {
  target.location.x = mouseX - target.w/2;
  target.location.y = mouseY - target.h/2;
}

// Example 9.5: Evolution ecosystem
// The Nature of Code (1st edition), Chapter 9 The Evolution of Code, section 9.13
//
// Run (from the repo root):
//   Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_5_EvolutionEcosystem
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="09_EvolutionOfCode\sketches\Example_9_5_EvolutionEcosystem" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// "Bloops" wander around with Perlin noise. Each has one gene that sets
// both its size and its speed (big = slow, small = fast). Bloops lose
// health every frame and gain it by eating food (the small squares).
// At any moment a bloop has a tiny chance to clone itself (with mutation).
// No fitness function: the bloops that live longer simply have more
// children. Click or drag to add bloops.
// (The book shows parts of the classes; the full code follows the web
// version. Health drops 0.2 per frame instead of the book's example of 1.)

World world;

void setup() {
  size(600, 400);
  // setup() and draw() only create and run the World
  world = new World(20);
}

void draw() {
  background(255);
  world.run();
}

// Add a new bloop at the mouse
void mousePressed() {
  world.born(mouseX, mouseY);
}

void mouseDragged() {
  world.born(mouseX, mouseY);
}

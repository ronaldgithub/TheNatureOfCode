// Example 2.7: Attraction with many Movers
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.9
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_7_AttractionManyMovers
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_7_AttractionManyMovers" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 2.6 with 10 Movers of random mass at random locations, all pulled
// toward the same Attractor. They start at rest, so each one falls toward
// the center, shoots through, and swings back.

// Now we have 10 Movers!
Mover[] movers = new Mover[10];
Attractor a;

void setup() {
  size(400, 400);
  for (int i = 0; i < movers.length; i++) {
    // Each Mover is initialized randomly
    movers[i] = new Mover(random(0.1, 2), random(width), random(height));
  }
  a = new Attractor();
}

void draw() {
  background(255);

  a.display();

  for (int i = 0; i < movers.length; i++) {
    // We calculate an attraction force for each Mover object
    PVector force = a.attract(movers[i]);
    movers[i].applyForce(force);

    movers[i].update();
    movers[i].display();
  }
}

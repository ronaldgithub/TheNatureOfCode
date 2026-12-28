// Example 2.8: Mutual attraction
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.10
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_8_MutualAttraction
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_8_MutualAttraction" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// There is no separate Attractor any more: every Mover attracts every other
// Mover. They start at rest at random places and pull together into
// clusters. See attract() in the Mover tab.

Mover[] movers = new Mover[20];

// The universal gravitational constant. (The book writes "float g = 0.4;"
// here but uses "G" in attract(); Java is case-sensitive, so both are G here.)
float G = 0.4;

void setup() {
  size(400, 400);
  for (int i = 0; i < movers.length; i++) {
    movers[i] = new Mover(random(0.1, 2), random(width), random(height));
  }
}

void draw() {
  background(255);

  for (int i = 0; i < movers.length; i++) {
    // For every Mover, check every Mover!
    for (int j = 0; j < movers.length; j++) {
      // Don't attract yourself!
      if (i != j) {
        PVector force = movers[j].attract(movers[i]);
        movers[i].applyForce(force);
      }
    }

    movers[i].update();
    movers[i].display();
  }
}

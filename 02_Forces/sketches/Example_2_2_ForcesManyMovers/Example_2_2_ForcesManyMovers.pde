// Example 2.2: Forces acting on many objects
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.5
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_2_ForcesManyMovers
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_2_ForcesManyMovers" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// 100 Movers with random masses all start at (0, 0) and feel the same wind
// and gravity. Small ones accelerate faster (a = F / m), so they move ahead.
// (The window size is not in the book; 640 x 360 is my choice.)

Mover[] movers = new Mover[100];

void setup() {
  size(640, 360);
  for (int i = 0; i < movers.length; i++) {
    // Many Mover objects, all with random mass (and all starting at 0,0)
    movers[i] = new Mover(random(0.1, 5), 0, 0);
  }
}

void draw() {
  background(255);

  // Make up two forces
  PVector wind = new PVector(0.01, 0);
  PVector gravity = new PVector(0, 0.1);

  // Loop through all objects and apply both forces to each object
  for (int i = 0; i < movers.length; i++) {
    movers[i].applyForce(wind);
    movers[i].applyForce(gravity);

    movers[i].update();
    movers[i].display();
    movers[i].checkEdges();
  }
}

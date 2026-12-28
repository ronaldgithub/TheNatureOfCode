// Example 2.1: Forces
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.5
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_1_Forces
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_1_Forces" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// One Mover feels two made-up forces: a weak wind to the right and a
// stronger gravity downward. It bounces off the edges.
// (The book only shows the two forces; the rest of this tab and the window
//  size are filled in from the Mover class in section 2.5.)

Mover m;

void setup() {
  size(640, 360);
  m = new Mover();
}

void draw() {
  background(255);

  // Make up two forces
  PVector wind = new PVector(0.01, 0);
  PVector gravity = new PVector(0, 0.1);

  // Apply both forces to the Mover (they add up in acceleration)
  m.applyForce(wind);
  m.applyForce(gravity);

  m.update();
  m.display();
  m.checkEdges();
}

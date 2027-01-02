// Example 2.6: Attraction
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.9
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_6_Attraction
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_6_Attraction" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A Mover is pulled toward a fixed Attractor in the center by a
// gravitational force (G * m1 * m2 / distance^2). With a little sideways
// starting velocity it swings around the Attractor like a planet.
// See attract() in the Attractor tab.

// A Mover and an Attractor
Mover m;
Attractor a;

void setup() {
  size(200, 200);
  m = new Mover();
  a = new Attractor();
}

void draw() {
  background(255);

  // Apply the attraction force from the Attractor on the Mover
  PVector force = a.attract(m);
  m.applyForce(force);
  m.update();

  a.display();
  m.display();
}

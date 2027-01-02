// Example 3.2: Forces with (arbitrary) angular motion
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.2
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_2_ForcesAngularMotion
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_2_ForcesAngularMotion" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 2.7 (many Movers around an Attractor), but the Movers are now
// squares that spin. The spin comes from the horizontal part of their
// acceleration: a quick and dirty trick, not real physics.
// (The book only shows update() and display(); the rest is from Example 2.7.
// The Attractor tab is unchanged.)

Mover[] movers = new Mover[20];
Attractor a;

void setup() {
  size(640, 360);
  for (int i = 0; i < movers.length; i++) {
    movers[i] = new Mover(random(0.1, 2), random(width), random(height));
  }
  a = new Attractor();
}

void draw() {
  background(255);

  a.display();

  for (int i = 0; i < movers.length; i++) {
    PVector force = a.attract(movers[i]);
    movers[i].applyForce(force);

    movers[i].update();
    movers[i].display();
  }
}

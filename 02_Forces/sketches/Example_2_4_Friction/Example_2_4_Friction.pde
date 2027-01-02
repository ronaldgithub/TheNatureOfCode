// Example 2.4: Including friction
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.7
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_4_Friction
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_4_Friction" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Wind and gravity as before, plus friction: a force opposite to the
// velocity that keeps slowing the Movers down. They no longer reach the
// right side of the window.
// (The book only shows draw(); setup() and the Mover tab are from Example 2.2.)

Mover[] movers = new Mover[100];

void setup() {
  size(640, 360);
  for (int i = 0; i < movers.length; i++) {
    movers[i] = new Mover(random(0.1, 5), 0, 0);
  }
}

void draw() {
  background(255);

  PVector wind = new PVector(0.001, 0);
  // We could scale gravity by mass to be more accurate (see Example 2.3)
  PVector gravity = new PVector(0, 0.1);

  for (int i = 0; i < movers.length; i++) {

    // Friction = -1 * mu * N * (velocity unit vector)
    float c = 0.01;                               // coefficient of friction (mu); N is taken as 1
    PVector friction = movers[i].velocity.get();  // a COPY of velocity, so we don't change it
    friction.mult(-1);                            // direction: opposite to velocity
    friction.normalize();                         // length 1...
    friction.mult(c);                             // ...times the magnitude

    // Apply the friction force vector to the object
    movers[i].applyForce(friction);
    movers[i].applyForce(wind);
    movers[i].applyForce(gravity);

    movers[i].update();
    movers[i].display();
    movers[i].checkEdges();
  }
}

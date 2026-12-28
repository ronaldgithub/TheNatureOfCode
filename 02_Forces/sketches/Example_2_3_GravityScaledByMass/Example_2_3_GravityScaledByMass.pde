// Example 2.3: Gravity scaled by mass
// The Nature of Code (1st edition), Chapter 2 Forces, section 2.6
//
// Run (from the repo root):
//   Invoke-Sketch 02_Forces\sketches\Example_2_3_GravityScaledByMass
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="02_Forces\sketches\Example_2_3_GravityScaledByMass" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Like Example 2.2, but gravity is multiplied by each Mover's mass. Now all
// Movers fall at the same rate (like Galileo's balls from the tower of Pisa).
// The wind is NOT scaled by mass, so small ones still drift right faster.
// (The book only shows the loop in draw(); the rest is from Example 2.2.)

Mover[] movers = new Mover[100];

void setup() {
  size(640, 360);
  for (int i = 0; i < movers.length; i++) {
    movers[i] = new Mover(random(0.1, 5), 0, 0);
  }
}

void draw() {
  background(255);

  for (int i = 0; i < movers.length; i++) {
    PVector wind = new PVector(0.001, 0);
    float m = movers[i].mass;
    // Scaling gravity by mass to be more accurate
    PVector gravity = new PVector(0, 0.1*m);

    movers[i].applyForce(wind);
    movers[i].applyForce(gravity);

    movers[i].update();
    movers[i].display();
    movers[i].checkEdges();
  }
}

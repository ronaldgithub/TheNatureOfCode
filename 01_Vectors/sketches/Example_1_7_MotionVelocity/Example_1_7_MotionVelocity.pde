// Example 1.7: Motion 101 (velocity)
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.7
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_7_MotionVelocity
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_7_MotionVelocity" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A Mover starts at a random location with a random velocity, moves in a
// straight line and wraps around the edges. All the motion logic now lives
// in the Mover class (see the Mover tab).

// Declare Mover object
Mover mover;

void setup() {
  size(200, 200);
  smooth();
  // Create Mover object
  mover = new Mover();
}

void draw() {
  background(255);

  // Call functions on Mover object
  mover.update();
  mover.checkEdges();
  mover.display();
}

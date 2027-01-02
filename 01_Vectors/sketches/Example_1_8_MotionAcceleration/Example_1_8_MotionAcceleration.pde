// Example 1.8: Motion 101 (velocity and constant acceleration)
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.8
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_8_MotionAcceleration
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_8_MotionAcceleration" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The Mover starts at rest in the center. A small constant acceleration
// (a bit left, more down) makes it speed up more and more, until the
// velocity reaches topspeed. See update() in the Mover tab.

Mover mover;

void setup() {
  size(200, 200);
  smooth();
  mover = new Mover();
}

void draw() {
  background(255);

  mover.update();
  mover.checkEdges();
  mover.display();
}

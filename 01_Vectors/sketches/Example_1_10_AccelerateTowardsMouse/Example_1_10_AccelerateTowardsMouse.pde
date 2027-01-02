// Example 1.10: Accelerating towards the mouse
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.10
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_10_AccelerateTowardsMouse
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_10_AccelerateTowardsMouse" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every frame the Mover computes an acceleration that points toward the
// mouse. It speeds toward the mouse, overshoots, turns around, and so on.
// See update() in the Mover tab.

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

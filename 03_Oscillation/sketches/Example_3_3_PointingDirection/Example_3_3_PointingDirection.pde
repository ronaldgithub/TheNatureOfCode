// Example 3.3: Pointing in the direction of motion
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.4
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_3_PointingDirection
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_3_PointingDirection" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 1.10 (accelerating towards the mouse), but the Mover is now a
// rectangle that always points where it is going. The angle comes from the
// velocity with atan2(). See display() in the Mover tab.
// (The book only shows display(); the rest is from Example 1.10.)

Mover mover;

void setup() {
  size(640, 360);
  mover = new Mover();
}

void draw() {
  background(255);

  mover.update();
  mover.checkEdges();
  mover.display();
}

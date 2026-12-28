// Example 1.5: Vector magnitude
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.5
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_5_VectorMagnitude
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_5_VectorMagnitude" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Draws the vector from the center to the mouse, plus a black bar at the top
// whose width is the length (magnitude) of that vector.

void setup() {
  size(200, 200);
  smooth();
}

void draw() {
  background(255);

  PVector mouse  = new PVector(mouseX, mouseY);
  PVector center = new PVector(width/2, height/2);
  mouse.sub(center);

  // The magnitude (length) of a vector: sqrt(x*x + y*y).
  // Used here as the width of a rectangle at the top of the window.
  float m = mouse.mag();
  fill(0);
  rect(0, 0, m, 10);

  translate(width/2, height/2);
  line(0, 0, mouse.x, mouse.y);
}

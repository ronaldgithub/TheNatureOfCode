// Example 1.3: Vector subtraction
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.4
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_3_VectorSubtraction
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_3_VectorSubtraction" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Draws the vector from the center of the window to the mouse:
// mouse - center.

void setup() {
  size(200, 200);
}

void draw() {
  background(255);

  // Two PVectors, one for the mouse location and one for the center of the window
  PVector mouse  = new PVector(mouseX, mouseY);
  PVector center = new PVector(width/2, height/2);

  // PVector subtraction! mouse now points from the center to the mouse
  mouse.sub(center);

  // Draw a line to represent the vector, starting at the center
  translate(width/2, height/2);
  line(0, 0, mouse.x, mouse.y);
}

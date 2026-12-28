// Example 1.4: Multiplying a vector
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.4
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_4_VectorMultiplication
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_4_VectorMultiplication" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Same as Example 1.3, but the vector is scaled to half its length before
// it is drawn. The line points at the mouse but only reaches halfway.

void setup() {
  size(200, 200);
  smooth();
}

void draw() {
  background(255);

  PVector mouse  = new PVector(mouseX, mouseY);
  PVector center = new PVector(width/2, height/2);
  mouse.sub(center);

  // Multiplying a vector! The vector is now half its original size
  mouse.mult(0.5);

  translate(width/2, height/2);
  line(0, 0, mouse.x, mouse.y);
}

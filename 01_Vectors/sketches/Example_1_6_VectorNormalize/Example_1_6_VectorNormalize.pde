// Example 1.6: Normalizing a vector
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.6
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_6_VectorNormalize
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_6_VectorNormalize" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The line always points toward the mouse, but always has length 50:
// the vector is normalized (length 1) and then multiplied by 50.
// (The book only shows draw(); setup() is the same as in Example 1.5.)

void setup() {
  size(200, 200);
  smooth();
}

void draw() {
  background(255);

  PVector mouse  = new PVector(mouseX, mouseY);
  PVector center = new PVector(width/2, height/2);
  mouse.sub(center);

  // Normalize: same direction, length 1. Then multiply by 50 so it's visible.
  // No matter where the mouse is, the line has the same length (50).
  mouse.normalize();
  mouse.mult(50);

  translate(width/2, height/2);
  line(0, 0, mouse.x, mouse.y);
}

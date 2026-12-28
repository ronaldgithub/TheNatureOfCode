// Example 8.2: Recursion twice
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.2
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_2_RecursionTwice
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_2_RecursionTwice" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every circle draws two circles of half its size, one on its left and one
// on its right. Calling itself twice makes the function branch.

void setup() {
  size(400, 400);
  smooth();
}

void draw() {
  background(255);
  drawCircle(width/2, height/2, 200);
}

void drawCircle(float x, float y, float radius) {
  stroke(0);
  noFill();
  ellipse(x, y, radius, radius);
  if (radius > 2) {
    // Two recursive calls: a smaller circle to the right and to the left
    drawCircle(x + radius/2, y, radius/2);
    drawCircle(x - radius/2, y, radius/2);
  }
}

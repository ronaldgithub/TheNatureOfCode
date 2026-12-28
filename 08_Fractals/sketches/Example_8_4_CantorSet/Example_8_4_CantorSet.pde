// Example 8.4: Cantor set
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.3
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_4_CantorSet
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_4_CantorSet" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The Cantor set: draw a line, then below it draw the first third and the
// last third, and do the same for each of those, until a line is shorter
// than 1 pixel. (setup() and draw() added; the book shows cantor().)

void setup() {
  size(640, 160);
}

void draw() {
  background(255);
  stroke(0);
  cantor(10, 20, width-20);
  noLoop();
}

void cantor(float x, float y, float len) {
  // Stop at 1 pixel!
  if (len >= 1) {
    line(x, y, x+len, y);
    y += 20;
    // From the start to 1/3
    cantor(x, y, len/3);
    // From 2/3 to the end
    cantor(x+len*2/3, y, len/3);
  }
}

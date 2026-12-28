// Example 8.3: Recursion four times
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.2
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_3_RecursionFourTimes
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_3_RecursionFourTimes" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every circle draws four circles of half its size: right, left, below and
// above. Try writing this with loops instead of recursion!
// (The book shows drawCircle(); setup() and draw() follow Example 8.2.)

void setup() {
  size(640, 360);
}

void draw() {
  background(255);
  stroke(0);
  noFill();
  drawCircle(width/2, height/2, 320);
}

void drawCircle(float x, float y, float radius) {
  ellipse(x, y, radius, radius);
  if (radius > 8) {
    drawCircle(x + radius/2, y, radius/2);
    drawCircle(x - radius/2, y, radius/2);
    drawCircle(x, y + radius/2, radius/2);
    drawCircle(x, y - radius/2, radius/2);
  }
}

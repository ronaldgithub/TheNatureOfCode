// Example 8.1: Recursive Circles I
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.2
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_1_RecursiveCircles
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_1_RecursiveCircles" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// drawCircle() draws a circle and then calls itself with a smaller size,
// so you get circles inside circles until the size is 2 pixels or less.
// (The book shows drawCircle(); setup() and draw() are from the web version.)

void setup() {
  size(640, 360);
}

void draw() {
  background(255);
  drawCircle(width/2, height/2, width);
  noLoop();  // the picture never changes, so draw it once
}

void drawCircle(int x, int y, float radius) {
  stroke(0);
  noFill();
  // (ellipse() takes a width and height, so "radius" is really a diameter)
  ellipse(x, y, radius, radius);
  // The exit condition: stop when the circle is tiny
  if (radius > 2) {
    radius *= 0.75f;
    // drawCircle() calls itself
    drawCircle(x, y, radius);
  }
}

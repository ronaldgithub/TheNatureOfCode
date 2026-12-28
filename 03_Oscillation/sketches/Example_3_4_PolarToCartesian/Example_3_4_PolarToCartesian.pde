// Example 3.4: Polar to Cartesian
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.5
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_4_PolarToCartesian
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_4_PolarToCartesian" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A dot moves along a circle. We think in polar coordinates (radius r and
// angle theta) and convert to Cartesian (x, y) to draw. There is no
// background() in draw(), so the dot leaves a trail.

float r = 75;
float theta = 0;

void setup() {
  size(200, 200);
  background(255);
  smooth();
}

void draw() {
  // Polar coordinates (r, theta) converted to Cartesian (x, y)
  // for use in the ellipse() function
  float x = r * cos(theta);
  float y = r * sin(theta);

  noStroke();
  fill(0);
  ellipse(x+width/2, y+height/2, 16, 16);   // + width/2, height/2: around the center

  theta += 0.01;
}

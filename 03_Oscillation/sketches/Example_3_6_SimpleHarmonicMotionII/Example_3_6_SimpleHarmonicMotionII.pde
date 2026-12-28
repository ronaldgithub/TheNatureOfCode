// Example 3.6: Simple Harmonic Motion II
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.7
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_6_SimpleHarmonicMotionII
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_6_SimpleHarmonicMotionII" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Looks the same as Example 3.5, but written with an angle and an angular
// velocity instead of frameCount and a period.

float angle = 0;
float aVelocity = 0.05;

void setup() {
  size(200, 200);
}

void draw() {
  background(255);

  float amplitude = 100;
  float x = amplitude * cos(angle);
  // Angular velocity increments the angle
  angle += aVelocity;

  ellipseMode(CENTER);
  stroke(0);
  fill(175);
  translate(width/2, height/2);
  line(0, 0, x, 0);
  ellipse(x, 0, 20, 20);
}

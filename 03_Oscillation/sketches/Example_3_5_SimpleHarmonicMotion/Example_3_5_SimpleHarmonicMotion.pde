// Example 3.5: Simple Harmonic Motion
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.6
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_5_SimpleHarmonicMotion
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_5_SimpleHarmonicMotion" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A circle swings left and right around the center: amplitude 100 pixels,
// period 120 frames. Its x location is a cosine of time (frameCount).

void setup() {
  size(200, 200);
}

void draw() {
  background(255);

  float period = 120;      // measured in frames (our unit of time)
  float amplitude = 100;   // measured in pixels

  // Horizontal location according to the formula for simple harmonic motion
  float x = amplitude * cos(TWO_PI * frameCount / period);

  stroke(0);
  fill(175);
  translate(width/2, height/2);
  line(0, 0, x, 0);
  ellipse(x, 0, 20, 20);
}

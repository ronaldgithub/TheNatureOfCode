// Example I.4: Gaussian distribution
// The Nature of Code (1st edition), Introduction, section I.4
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_4_Gaussian
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_4_Gaussian" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Each frame draws one almost transparent circle at a Gaussian (normally
// distributed) x-position. Where many circles overlap it gets brighter, so the
// picture slowly builds up the shape of the bell curve.

import java.util.Random;

// "generator": think of it as a random number generator
Random generator;

void setup() {
  size(640, 360);
  generator = new Random();
}

void draw() {
  // A Gaussian random number with mean 0 and standard deviation 1.
  // nextGaussian() returns a double, so it must be converted to float.
  float num = (float) generator.nextGaussian();
  float sd = 60;      // standard deviation (sigma), in pixels
  float mean = 320;   // mean (mu): the horizontal center of the window

  // Scale by the standard deviation and shift by the mean
  float x = sd * num + mean;

  noStroke();
  fill(255, 10);      // white, very transparent (alpha 10 of 255)
  ellipse(x, 180, 16, 16);
}

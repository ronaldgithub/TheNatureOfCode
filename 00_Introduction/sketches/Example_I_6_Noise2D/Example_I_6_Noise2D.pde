// Example I.6: 2D Perlin noise
// The Nature of Code (1st edition), Introduction, section I.6
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_6_Noise2D
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_6_Noise2D" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every pixel gets a brightness from 2D Perlin noise. Neighbouring pixels get
// similar values, so the window fills with a cloud-like texture.

void setup() {
  size(640, 360);
  // On a high-DPI (scaled) screen Processing 4 uses pixel density 2, so the
  // pixels array would be 1280 x 720 and x + y * width would point to the
  // wrong pixels. Density 1 makes the array exactly width x height again.
  pixelDensity(1);

  loadPixels();

  float xoff = 0.0;                      // start xoff at 0
  for (int x = 0; x < width; x++) {
    float yoff = 0.0;                    // for every xoff, start yoff at 0
    for (int y = 0; y < height; y++) {
      // A Perlin noise brightness: use xoff and yoff for noise()...
      float bright = map(noise(xoff, yoff), 0, 1, 0, 255);
      // ...and x and y for the pixel location
      pixels[x + y * width] = color(bright);
      yoff += 0.01;                      // one small step down in noise space
    }
    xoff += 0.01;                        // one small step right in noise space
  }

  updatePixels();
}

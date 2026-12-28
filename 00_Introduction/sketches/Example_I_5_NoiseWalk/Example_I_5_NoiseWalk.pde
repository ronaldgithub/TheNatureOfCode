// Example I.5: Perlin noise walker
// The Nature of Code (1st edition), Introduction, section I.6
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_5_NoiseWalk
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_5_NoiseWalk" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The walker's x and y are not random steps any more: each frame they are read
// from Perlin noise, which changes smoothly. The result is a calm, organic
// wandering instead of the jittery random walk of Example I.1.
// See step() in the Walker tab.

Walker walker;

void setup() {
  size(640, 360);
  walker = new Walker();
}

void draw() {
  background(255);
  walker.step();
  walker.show();
}

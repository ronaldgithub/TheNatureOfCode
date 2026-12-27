// Example I.1: Traditional random walk
// The Nature of Code (1st edition), Introduction, section I.1-I.2
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_1_RandomWalk
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_1_RandomWalk" --run
//   or press Ctrl+Shift+B in VS Code with this file open

// A Walker object
 Walker walker;

void setup() {
  size(640, 480);
  walker = new Walker();
  background(255);
}

void draw() {
  walker.step();
  walker.show();
}

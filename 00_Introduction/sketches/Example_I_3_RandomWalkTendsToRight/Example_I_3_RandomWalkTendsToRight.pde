// Example I.3: Walker that tends to move to the right
// The Nature of Code (1st edition), Introduction, section I.3
//
// Run (from the repo root):
//   Invoke-Sketch 00_Introduction\sketches\Example_I_3_RandomWalkTendsToRight
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="00_Introduction\sketches\Example_I_3_RandomWalkTendsToRight" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Same walker as Example I.1, but the four directions are no longer equally
// likely: right 40%, left 20%, down 20%, up 20%. See step() in the Walker tab.

Walker walker;

void setup() {
  size(640, 240);
  walker = new Walker();
  background(255);
}

void draw() {
  walker.step();
  walker.show();
}

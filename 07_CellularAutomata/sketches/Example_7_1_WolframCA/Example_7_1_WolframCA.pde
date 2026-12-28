// Example 7.1: Wolfram elementary cellular automata
// The Nature of Code (1st edition), Chapter 7 Cellular Automata, section 7.4
//
// Run (from the repo root):
//   Invoke-Sketch 07_CellularAutomata\sketches\Example_7_1_WolframCA
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="07_CellularAutomata\sketches\Example_7_1_WolframCA" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A one-dimensional row of cells (0 or 1). Each frame computes the next
// generation from the rule set and draws it one row lower, so the history
// stacks up into a picture. Rule 90 from a single black cell gives the
// Sierpinski triangle. It stops when it reaches the bottom of the window.
// (The book shows the CA class; this main tab is from the web version.
// The book's "ruleset = {0,1,...};" is not valid Java, so here the array
// is created with "new int[] {...}".)

CA ca;

void setup() {
  size(640, 360);
  background(255);
  ca = new CA();
}

void draw() {
  // No background() here: earlier generations stay on screen.
  ca.display();
  if (ca.generation < height/ca.w) {
    ca.generate();
  }
}

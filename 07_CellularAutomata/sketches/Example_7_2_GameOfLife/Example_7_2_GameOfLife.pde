// Example 7.2: Game of Life
// The Nature of Code (1st edition), Chapter 7 Cellular Automata, section 7.7
//
// Run (from the repo root):
//   Invoke-Sketch 07_CellularAutomata\sketches\Example_7_2_GameOfLife
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="07_CellularAutomata\sketches\Example_7_2_GameOfLife" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Conway's Game of Life on a 2D grid of cells that start at random.
// Each frame: count the 8 neighbors of every cell and apply the rules
// (loneliness, overpopulation, birth, stasis). Click to start over.
// (The book shows the generate and draw code; the GOL class and this
// main tab are from the web version.)

GOL gol;

void setup() {
  size(640, 360);
  gol = new GOL();
}

void draw() {
  background(255);
  gol.generate();
  gol.display();
}

// Click to reset the board with new random states
void mousePressed() {
  gol.init();
}

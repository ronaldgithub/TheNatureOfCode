// Example 7.3: Game of Life OOP
// The Nature of Code (1st edition), Chapter 7 Cellular Automata, section 7.8
//
// Run (from the repo root):
//   Invoke-Sketch 07_CellularAutomata\sketches\Example_7_3_GameOfLifeOOP
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="07_CellularAutomata\sketches\Example_7_3_GameOfLifeOOP" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The same Game of Life, but every cell is now a Cell object that
// remembers its current and its previous state. That lets us color
// changes: blue = just born, red = just died, black = alive, white = dead.
// Click to start over.
// (The book shows the Cell display() and the generate loop; the rest is
// from the web version.)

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

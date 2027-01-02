// Example 9.4: Interactive selection
// The Nature of Code (1st edition), Chapter 9 The Evolution of Code, section 9.12
//
// Run (from the repo root):
//   Invoke-Sketch 09_EvolutionOfCode\sketches\Example_9_4_InteractiveSelection
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="09_EvolutionOfCode\sketches\Example_9_4_InteractiveSelection" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Ten faces, each drawn from 20 random genes. YOU are the fitness function:
// hold the mouse over a face you like to raise its fitness (the number
// below it). Then click the button to breed the next generation.
// (The book shows this main tab and parts of DNA and Face; Population and
// Button are from the web version. The book's Face uses genes[5] for
// almost everything; here every feature has its own gene.)

Population population;
Button button;

void setup() {
  size(780, 200);
  colorMode(RGB, 1.0);   // colors from 0 to 1, just like the genes
  float mutationRate = 0.05;
  population = new Population(mutationRate, 10);
  button = new Button(15, 150, 160, 20, "evolve new generation");
}

void draw() {
  background(1.0);
  population.display();
  // The mouse location is passed to the population, which scores each
  // face according to how long the mouse stays over it
  population.rollover(mouseX, mouseY);

  textAlign(LEFT);
  fill(0);
  text("Generation #: " + population.getGenerations(), 15, 190);

  button.rollover(mouseX, mouseY);
  button.display();
}

void mousePressed() {
  // When the button is pressed, a new generation is made
  if (button.clicked(mouseX, mouseY)) {
    population.selection();
    population.reproduction();
  }
}

void mouseReleased() {
  button.released();
}

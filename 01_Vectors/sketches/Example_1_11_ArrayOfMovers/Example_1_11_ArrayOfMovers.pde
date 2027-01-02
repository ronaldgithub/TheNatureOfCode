// Example 1.11: Array of movers accelerating towards the mouse
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.10
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_11_ArrayOfMovers
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_11_ArrayOfMovers" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Example 1.10 with 20 movers instead of one. Each starts at a random
// location and accelerates toward the mouse on its own.

// An array of objects
Mover[] movers = new Mover[20];

void setup() {
  size(200, 200);
  smooth();
  background(255);
  for (int i = 0; i < movers.length; i++) {
    // Initialize each object in the array
    movers[i] = new Mover();
  }
}

void draw() {
  background(255);
  for (int i = 0; i < movers.length; i++) {
    // Calling functions on all the objects in the array
    movers[i].update();
    movers[i].checkEdges();
    movers[i].display();
  }
}

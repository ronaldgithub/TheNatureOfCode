// Example 5.1: A comfortable and cozy Processing sketch that needs a little Box2D
// The Nature of Code (1st edition), Chapter 5 Physics Libraries, section 5.7
//
// Run (from the repo root):
//   Invoke-Sketch 05_PhysicsLibraries\sketches\Example_5_1_BoxesNoPhysics
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="05_PhysicsLibraries\sketches\Example_5_1_BoxesNoPhysics" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// NO physics yet. Hold the mouse button down and drag: a trail of small
// boxes appears and they just stay where they were made. This is the
// starting point; Example 5.2 hands these boxes over to Box2D.

// A list to store all Box objects
ArrayList<Box> boxes;

void setup() {
  size(400, 300);
  boxes = new ArrayList<Box>();
}

void draw() {
  background(255);

  // When the mouse is pressed, add a new Box object
  if (mousePressed) {
    Box p = new Box(mouseX, mouseY);
    boxes.add(p);
  }

  // Display all the Box objects
  for (Box b : boxes) {
    b.display();
  }
}

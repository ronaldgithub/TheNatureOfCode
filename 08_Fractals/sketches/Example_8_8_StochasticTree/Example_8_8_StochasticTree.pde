// Example 8.8: Stochastic tree
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.5
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_8_StochasticTree
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_8_StochasticTree" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A tree with randomness: every branch splits into 1 to 3 branches, each
// with its own random angle. Click for a new tree.
// (The book's code calls branch(h) but its variable is len, and leaves out
// the "len *= 0.66" line. Both are fixed here. setup(), newTree() and
// mousePressed() are from the web version.)

void setup() {
  size(640, 360);
  newTree();
}

void draw() {
  // Nothing: a new tree is drawn only when the mouse is clicked
}

void mousePressed() {
  newTree();
}

void newTree() {
  background(255);
  fill(0);
  text("Click mouse to generate a new tree", 10, height-10);
  stroke(0);
  pushMatrix();
  translate(width/2, height);
  branch(100);
  popMatrix();
}

void branch(float len) {
  line(0, 0, 0, -len);
  translate(0, -len);
  len *= 0.66;

  if (len > 2) {
    // Call branch() a random number of times (1, 2 or 3)
    int n = int(random(1, 4));
    for (int i = 0; i < n; i++) {
      // Each branch gets its own random angle
      float theta = random(-PI/2, PI/2);
      pushMatrix();
      rotate(theta);
      branch(len);
      popMatrix();
    }
  }
}

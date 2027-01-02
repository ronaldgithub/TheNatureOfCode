// Example 8.6: Recursive tree
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.5
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_6_RecursiveTree
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_6_RecursiveTree" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A branch is a line with two smaller branches at its end, one rotated
// right and one rotated left. pushMatrix()/popMatrix() let every branch
// remember where it is.
// The book's branch() in Example 8.6 has no exit condition (the book says
// so: it would never stop). Here a "levels" counter is added so it stops
// after 6 levels. Example 8.7 shows the book's own fix (shrinking length).

void setup() {
  size(640, 360);
}

void draw() {
  background(255);
  stroke(0);
  // The root starts at the bottom middle of the window
  translate(width/2, height);
  branch(6);
  noLoop();
}

void branch(int levels) {
  // Draw the branch itself
  line(0, 0, 0, -60);
  // Translate to its end
  translate(0, -60);

  // Exit condition (not in the book): stop after a number of levels
  if (levels > 1) {
    // Rotate to the right and branch again
    pushMatrix();
    rotate(PI/6);
    branch(levels-1);
    popMatrix();

    // Rotate to the left and branch again
    pushMatrix();
    rotate(-PI/6);
    branch(levels-1);
    popMatrix();
  }
}

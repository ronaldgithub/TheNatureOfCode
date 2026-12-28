// Example 8.7: Recursive tree
// The Nature of Code (1st edition), Chapter 8 Fractals, section 8.5
//
// Run (from the repo root):
//   Invoke-Sketch 08_Fractals\sketches\Example_8_7_RecursiveTreeAngle
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="08_Fractals\sketches\Example_8_7_RecursiveTreeAngle" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The recursive tree again, now every branch is 2/3 the length of its
// parent and the recursion stops when a branch is 2 pixels or shorter.
// Move the mouse left and right to change the branching angle.

float theta;

void setup() {
  size(300, 200);
}

void draw() {
  background(255);
  // Pick an angle according to the mouse location
  theta = map(mouseX, 0, width, 0, PI/2);

  // The first branch starts at the bottom of the window
  translate(width/2, height);
  stroke(0);
  branch(60);
}

// Each branch receives its length as an argument
void branch(float len) {
  line(0, 0, 0, -len);
  translate(0, -len);

  // Each branch's length shrinks by two thirds
  len *= 0.66;

  // Exit condition
  if (len > 2) {
    pushMatrix();
    rotate(theta);
    branch(len);
    popMatrix();

    pushMatrix();
    rotate(-theta);
    branch(len);
    popMatrix();
  }
}

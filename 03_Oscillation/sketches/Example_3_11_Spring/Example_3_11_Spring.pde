// Example 3.11: A Spring connection
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.10
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_11_Spring
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_11_Spring" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A bob hangs from an anchor on a spring. Gravity pulls it down, the spring
// (Hooke's law) pulls it back, and it bounces up and down until it comes to
// rest. Grab the bob with the mouse, drag it and let go.
// (The book shows the Spring class and this main program. The Bob class and
// the mouse dragging follow the book's web version. constrainLength() is
// left out on purpose: that's Exercise 3.15.)

Bob bob;
Spring spring;

void setup() {
  size(640, 360);
  // The spring's anchor at (width/2, 10), rest length 100
  spring = new Spring(width/2, 10, 100);
  bob = new Bob(width/2, 100);
}

void draw() {
  background(255);

  // Our Chapter 2 "make-up-a-gravity force"
  PVector gravity = new PVector(0, 2);
  bob.applyForce(gravity);

  // Computes the spring force AND applies it to the bob
  spring.connect(bob);

  bob.update();
  bob.drag(mouseX, mouseY);

  spring.displayLine(bob);
  bob.display();
  spring.display();
}

void mousePressed() {
  bob.clicked(mouseX, mouseY);
}

void mouseReleased() {
  bob.stopDragging();
}

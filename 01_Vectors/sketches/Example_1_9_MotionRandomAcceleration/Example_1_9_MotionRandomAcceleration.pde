// Example 1.9: Motion 101 (velocity and random acceleration)
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.8
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_9_MotionRandomAcceleration
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_9_MotionRandomAcceleration" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Every frame the Mover gets a new acceleration in a random direction.
// It wanders, but much more fluidly than the random walker of the
// Introduction, because the randomness changes velocity, not location.
// See update() in the Mover tab.

Mover mover;

void setup() {
  size(200, 200);
  smooth();
  mover = new Mover();
}

void draw() {
  background(255);

  mover.update();
  mover.checkEdges();
  mover.display();
}

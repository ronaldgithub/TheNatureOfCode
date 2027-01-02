// Example 1.2: Bouncing ball with PVectors!
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.3
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_2_BouncingBallVectors
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_2_BouncingBallVectors" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// The same bouncing ball as Example 1.1, but location and velocity are now
// PVector objects instead of four separate floats.

// Instead of a bunch of floats, we now just have two PVector variables
PVector location;
PVector velocity;

void setup() {
  size(200, 200);
  smooth();
  location = new PVector(100, 100);
  velocity = new PVector(2.5, 5);
}

void draw() {
  background(255);

  // Add the current velocity to the location (location = location + velocity)
  location.add(velocity);

  // We still sometimes need the individual components: location.x, velocity.y, etc.
  if ((location.x > width) || (location.x < 0)) {
    velocity.x = velocity.x * -1;
  }
  if ((location.y > height) || (location.y < 0)) {
    velocity.y = velocity.y * -1;
  }

  // ellipse() can't take a PVector, so we pass x and y separately
  stroke(0);
  fill(175);
  ellipse(location.x, location.y, 16, 16);
}

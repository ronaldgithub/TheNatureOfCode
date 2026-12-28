// Example 1.1: Bouncing ball with no vectors
// The Nature of Code (1st edition), Chapter 1 Vectors, section 1.1
//
// Run (from the repo root):
//   Invoke-Sketch 01_Vectors\sketches\Example_1_1_BouncingBallNoVectors
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="01_Vectors\sketches\Example_1_1_BouncingBallNoVectors" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A ball moves at a constant speed and bounces off the edges. Location and
// speed are stored as separate x and y floats: two variables per concept.
// Example 1.2 rewrites this with PVector.

// Variables for location and speed of ball
float x = 100;
float y = 100;
float xspeed = 1;
float yspeed = 3.3;

// setup() runs once when the sketch starts; draw() loops forever
void setup() {
  size(200, 200);
  smooth();
  background(255);
}

void draw() {
  background(255);

  // Move the ball according to its speed
  x = x + xspeed;
  y = y + yspeed;

  // Check for bouncing: past an edge? Reverse that direction.
  if ((x > width) || (x < 0)) {
    xspeed = xspeed * -1;
  }
  if ((y > height) || (y < 0)) {
    yspeed = yspeed * -1;
  }

  // Display the ball at the location (x, y)
  stroke(0);
  fill(175);
  ellipse(x, y, 16, 16);
}

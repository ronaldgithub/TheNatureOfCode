// Example 3.1: Angular motion using rotate()
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.2
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_1_AngularMotion
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_1_AngularMotion" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A baton (a line with a circle at each end) that starts without rotation
// and spins faster and faster. Same motion rules as Chapter 1, but for an
// angle (a single number) instead of a location (a vector).

float angle = 0;            // "location"
float aVelocity = 0;        // "velocity"
float aAcceleration = 0.001; // "acceleration"

void setup() {
  size(200, 200);
}

void draw() {
  background(255);

  fill(175);
  stroke(0);
  rectMode(CENTER);
  translate(width/2, height/2);   // move the origin to the center...
  rotate(angle);                  // ...and rotate the whole coordinate system around it
  line(-50, 0, 50, 0);
  ellipse(50, 0, 8, 8);
  ellipse(-50, 0, 8, 8);

  // Angular equivalent of velocity.add(acceleration);
  aVelocity += aAcceleration;
  // Angular equivalent of location.add(velocity);
  angle += aVelocity;
}

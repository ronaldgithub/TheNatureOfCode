// Example 3.10: Swinging pendulum
// The Nature of Code (1st edition), Chapter 3 Oscillation, section 3.9
//
// Run (from the repo root):
//   Invoke-Sketch 03_Oscillation\sketches\Example_3_10_Pendulum
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="03_Oscillation\sketches\Example_3_10_Pendulum" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A pendulum that starts at 45 degrees and swings, a little less far each
// time (damping). Angular acceleration = -gravity/r * sin(angle).
// See the Pendulum tab.

Pendulum p;

void setup() {
  size(200, 200);
  // A new Pendulum with an origin location and an arm length
  p = new Pendulum(new PVector(width/2, 10), 125);
}

void draw() {
  background(255);
  p.go();
}

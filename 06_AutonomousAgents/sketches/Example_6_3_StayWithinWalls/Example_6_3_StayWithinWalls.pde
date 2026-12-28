// Example 6.3: "Stay within walls" steering behavior
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.5
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_3_StayWithinWalls
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_3_StayWithinWalls" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A vehicle starts moving diagonally. Whenever it comes within 25 pixels of
// an edge (the gray rectangle), it desires to move at full speed away from
// that wall, so it curves back inside, like a fish in a tank.
// (The book shows only the left wall, and with ">" where it should be "<".
// I wrote all four walls; the rest follows the web version.)

Vehicle v;
float d = 25;   // how close to a wall is "too close"

void setup() {
  size(640, 360);
  v = new Vehicle(width/2, height/2);
  // Start with some velocity so it has somewhere to go
  v.velocity = new PVector(3, -2);
}

void draw() {
  background(255);

  // Show the "wall" margin
  stroke(175);
  noFill();
  rectMode(CORNER);
  rect(d, d, width-d*2, height-d*2);

  v.boundaries();
  v.update();
  v.display();
}

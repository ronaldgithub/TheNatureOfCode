// Example 6.1: Seeking a target
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.3
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_1_Seek
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_1_Seek" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A small triangle (a "vehicle") steers toward the mouse. It accelerates,
// overshoots, turns around and comes back, always pointing where it's going.
// Steering force = desired velocity - current velocity.
// (The book shows the Vehicle class; this main tab is from the web version.)

Vehicle v;

void setup() {
  size(640, 360);
  v = new Vehicle(width/2, height/2);
}

void draw() {
  background(255);

  PVector mouse = new PVector(mouseX, mouseY);

  // Draw an ellipse at the mouse location: the target
  fill(200);
  stroke(0);
  strokeWeight(2);
  ellipse(mouse.x, mouse.y, 48, 48);
  strokeWeight(1);

  // Call the appropriate steering behaviors for our agent
  v.seek(mouse);
  v.update();
  v.display();
}

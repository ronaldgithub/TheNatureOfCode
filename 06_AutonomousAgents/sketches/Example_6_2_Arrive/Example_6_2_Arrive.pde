// Example 6.2: Arrive steering behavior
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.4
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_2_Arrive
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_2_Arrive" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Like Example 6.1, but the vehicle slows down as it gets close to the
// mouse and stops on it, instead of flying past. Inside a radius of 100
// pixels, its desired speed shrinks with the distance.
// (The book shows arrive(); the rest is Example 6.1.)

Vehicle v;

void setup() {
  size(640, 360);
  v = new Vehicle(width/2, height/2);
}

void draw() {
  background(255);

  PVector mouse = new PVector(mouseX, mouseY);

  fill(200);
  stroke(0);
  strokeWeight(2);
  ellipse(mouse.x, mouse.y, 48, 48);
  strokeWeight(1);

  v.arrive(mouse);
  v.update();
  v.display();
}

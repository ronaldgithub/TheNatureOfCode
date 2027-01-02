// Example 6.8: Combining steering behaviors: Seek and separate
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.12
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_8_SeekAndSeparate
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_8_SeekAndSeparate" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// 100 circles all want two things: go to the mouse (seek) and don't get too
// close to each other (separate). They swarm around the mouse in a crowd
// that doesn't overlap. Separation weighs 1.5, seeking 0.5.
// Drag the mouse to add more circles.
// (The book shows applyBehaviors(); the rest follows Example 6.7.)

ArrayList<Vehicle> vehicles;

void setup() {
  size(640, 360);
  vehicles = new ArrayList<Vehicle>();
  for (int i = 0; i < 100; i++) {
    vehicles.add(new Vehicle(random(width), random(height)));
  }
}

void draw() {
  background(255);
  for (Vehicle v : vehicles) {
    v.applyBehaviors(vehicles);
    v.update();
    v.display();
  }
}

void mouseDragged() {
  vehicles.add(new Vehicle(mouseX, mouseY));
}

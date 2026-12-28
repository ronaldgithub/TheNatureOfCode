// Example 6.7: Group behavior: Separation
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.10 and 6.11
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_7_Separation
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_7_Separation" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// 100 circles start at random places. Each one steers away from every
// neighbor that is too close, so they spread out until no two overlap.
// Drag the mouse to add more circles and watch them push their way in.
// (The book shows separate() and a short main tab; dragging to add
// vehicles follows the web version.)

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
    // The only new thing: a vehicle looks at ALL the other vehicles
    // while it calculates its separation force
    v.separate(vehicles);
    v.update();
    v.borders();
    v.display();
  }
}

void mouseDragged() {
  vehicles.add(new Vehicle(mouseX, mouseY));
}

// Example 6.4: Flow field following
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.6
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_4_FlowField
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_4_FlowField" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A grid of arrows made with Perlin noise (the flow field), and 120
// vehicles of different speeds that each look at the arrow beneath them and
// steer that way. They drift along like leaves on a river.
// Press SPACE to show/hide the field. Click for a new field.
// (The book shows the FlowField class and follow(); the rest follows the
// web version.)

FlowField flowfield;
ArrayList<Vehicle> vehicles;
boolean debug = true;   // show the flow field?

void setup() {
  size(640, 360);
  // Resolution of 20: one arrow every 20 pixels
  flowfield = new FlowField(20);
  vehicles = new ArrayList<Vehicle>();
  // Make a whole bunch of vehicles with random maxspeed and maxforce values
  for (int i = 0; i < 120; i++) {
    vehicles.add(new Vehicle(random(width), random(height), random(2, 5), random(0.1, 0.5)));
  }
}

void draw() {
  background(255);
  if (debug) {
    flowfield.display();
  }
  for (Vehicle v : vehicles) {
    v.follow(flowfield);
    v.run();
  }
}

void keyPressed() {
  if (key == ' ') {
    debug = !debug;
  }
}

void mousePressed() {
  // A new noise seed gives a whole new field
  noiseSeed((int) random(10000));
  flowfield.init();
}

// Example 6.5: Simple path following
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.7 and 6.8
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_5_SimplePathFollowing
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_5_SimplePathFollowing" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// A "road" (a wide gray band) slanting across the window, and two vehicles
// that drive along it from left to right. Whenever a vehicle's predicted
// future location is off the road, it steers back toward a point a bit
// further along the road.
// (The book shows the Path class and follow(). The two cars, the debug
// drawing and the wraparound follow the web version.)

// Press SPACE to show/hide the "thinking" (predicted location, normal point
// and target). Click to make a new path.

Path path;
Vehicle car1;
Vehicle car2;
boolean debug = true;

void setup() {
  size(640, 360);
  newPath();
  // Each vehicle has different maxspeed and maxforce for demo purposes
  car1 = new Vehicle(0, height/2, 2, 0.02);
  car2 = new Vehicle(0, height/2, 3, 0.05);
}

void draw() {
  background(255);
  path.display();

  car1.follow(path);
  car2.follow(path);
  car1.run();
  car2.run();
  car1.borders(path);
  car2.borders(path);
}

void keyPressed() {
  if (key == ' ') {
    debug = !debug;
  }
}

void mousePressed() {
  newPath();
}

void newPath() {
  // A path is just two points: start and end
  path = new Path(new PVector(0, random(height)), new PVector(width, random(height)));
}

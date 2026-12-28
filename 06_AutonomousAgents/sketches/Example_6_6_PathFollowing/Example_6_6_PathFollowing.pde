// Example 6.6: Path following
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.9
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_6_PathFollowing
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_6_PathFollowing" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// Like Example 6.5, but the road is a zigzag of several segments. For each
// segment the vehicle finds the normal point, keeps only the ones that lie
// on the segment, and uses the closest one.
// (The book shows the Path class and the loop over the segments. The rest
// follows Example 6.5 and the web version.)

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
  // A path is a series of connected points, from left to right
  path = new Path();
  path.addPoint(-20, height/2);
  path.addPoint(random(0, width/2), random(0, height));
  path.addPoint(random(width/2, width), random(0, height));
  path.addPoint(width+20, height/2);
}

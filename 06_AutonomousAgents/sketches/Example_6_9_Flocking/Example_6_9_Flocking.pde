// Example 6.9: Flocking
// The Nature of Code (1st edition), Chapter 6 Autonomous Agents, section 6.13
//
// Run (from the repo root):
//   Invoke-Sketch 06_AutonomousAgents\sketches\Example_6_9_Flocking
//   & "C:\Program Files\Processing\Processing.exe" cli --sketch="06_AutonomousAgents\sketches\Example_6_9_Flocking" --run
//   or press Ctrl+Shift+B in VS Code with this file open
//
// 100 boids start in the center, flying in random directions. With only
// three local rules (separation, alignment, cohesion) they form flocks that
// swoop around the window together. There is no leader.
// Drag the mouse to add more boids.
// (The book shows the Boid's rules, the Flock class and this main tab.
// The window is bigger than the book's 300 x 200; dragging to add boids
// follows the web version.)

// A Flock object manages the entire group
Flock flock;

void setup() {
  size(640, 360);
  flock = new Flock();
  // The Flock starts out with 100 Boids
  for (int i = 0; i < 100; i++) {
    Boid b = new Boid(width/2, height/2);
    flock.addBoid(b);
  }
}

void draw() {
  background(255);
  flock.run();
}

void mouseDragged() {
  flock.addBoid(new Boid(mouseX, mouseY));
}

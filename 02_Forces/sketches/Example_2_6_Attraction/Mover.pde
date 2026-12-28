class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float mass;

  // The book says the Mover "hasn't changed" since Example 2.1. That one
  // starts at rest, so it would just fall straight into the Attractor and
  // swing back and forth on a line. A small sideways start velocity (my
  // choice) makes it orbit instead. Try (0, 0) to see the difference.
  Mover() {
    mass = 1;
    location = new PVector(30, 30);
    velocity = new PVector(1, 0);
    acceleration = new PVector(0, 0);
  }

  void applyForce(PVector force) {
    PVector f = PVector.div(force, mass);
    acceleration.add(f);
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    acceleration.mult(0);
  }

  void display() {
    stroke(0);
    fill(175);
    ellipse(location.x, location.y, mass*16, mass*16);
  }
}

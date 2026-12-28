class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  // The object now has mass!
  float mass;

  Mover() {
    // For now, we'll just set the mass equal to 1 for simplicity
    mass = 1;
    location = new PVector(30, 30);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  // Newton's second law: receive a force, divide by mass, add to acceleration
  void applyForce(PVector force) {
    PVector f = PVector.div(force, mass);   // static div(): force itself is not changed
    acceleration.add(f);
  }

  void update() {
    // Motion 101 from Chapter 1
    velocity.add(acceleration);
    location.add(velocity);
    // Clear the acceleration each time! Forces are added up again next frame.
    acceleration.mult(0);
  }

  void display() {
    stroke(0);
    fill(175);
    // Scaling the size according to mass
    ellipse(location.x, location.y, mass*16, mass*16);
  }

  // Somewhat arbitrarily, an object bounces when it hits the edges.
  // (We said we shouldn't touch location and velocity directly, but this is
  //  a quick and easy exception to reverse direction at an edge.)
  void checkEdges() {
    if (location.x > width) {
      location.x = width;
      velocity.x *= -1;
    } else if (location.x < 0) {
      velocity.x *= -1;
      location.x = 0;
    }

    if (location.y > height) {
      velocity.y *= -1;
      location.y = height;
    }
  }
}

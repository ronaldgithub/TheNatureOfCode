class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float mass;

  Mover(float m, float x, float y) {
    mass = m;
    location = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  void applyForce(PVector force) {
    PVector f = PVector.div(force, mass);
    acceleration.add(f);
  }

  // Is the location inside the rectangle of the Liquid?
  boolean isInside(Liquid l) {
    if (location.x > l.x && location.x < l.x + l.w && location.y > l.y && location.y < l.y + l.h) {
      return true;
    } else {
      return false;
    }
  }

  // Drag = -1 * Cd * speed^2 * (velocity unit vector)  (simplified formula)
  void drag(Liquid l) {
    float speed = velocity.mag();
    // The force's magnitude: Cd * v^2
    float dragMagnitude = l.c * speed * speed;

    PVector drag = velocity.get();   // copy of velocity
    // The force's direction: -1 * velocity
    drag.mult(-1);
    drag.normalize();

    // Finalize the force: magnitude and direction together
    drag.mult(dragMagnitude);

    // Apply the force
    applyForce(drag);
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

class Attractor {

  // Our Attractor is a simple object that doesn't move.
  // We just need a mass and a location (and G, the gravitational constant).
  float mass;
  PVector location;
  float G;

  Attractor() {
    location = new PVector(width/2, height/2);
    mass = 20;
    G = 0.4;
  }

  // Calculates the gravitational force on Mover m and returns it
  PVector attract(Mover m) {
    // What's the force's direction? From the mover to the attractor.
    PVector force = PVector.sub(location, m.location);
    float distance = force.mag();
    // Constrain the distance so that our circle doesn't spin out of control
    // (too close: huge force; too far: almost no force)
    distance = constrain(distance, 5.0, 25.0);
    force.normalize();

    // What's the force's magnitude?
    float strength = (G * mass * m.mass) / (distance * distance);
    force.mult(strength);

    // Return the force so that it can be applied!
    return force;
  }

  void display() {
    stroke(0);
    fill(175, 200);
    ellipse(location.x, location.y, mass*2, mass*2);
  }
}

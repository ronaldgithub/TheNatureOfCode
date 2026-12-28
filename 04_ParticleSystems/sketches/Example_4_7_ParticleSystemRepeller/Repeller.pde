class Repeller {

  // How strong is the repeller?
  float strength = 100;
  // A Repeller doesn't move, so it only needs a location
  PVector location;
  float r = 10;

  Repeller(float x, float y) {
    location = new PVector(x, y);
  }

  void display() {
    stroke(255);
    fill(255);
    ellipse(location.x, location.y, r*2, r*2);
  }

  // The same algorithm as attract() in Chapter 2 (gravitational attraction),
  // only pointing the other way
  PVector repel(Particle p) {
    // 1) Force direction: from the particle to the repeller
    PVector dir = PVector.sub(location, p.location);
    // 2) Distance (constrained, so the force never gets crazy)
    float d = dir.mag();
    dir.normalize();
    d = constrain(d, 5, 100);
    // 3) Magnitude: -1 makes it push instead of pull
    float force = -1 * strength / (d * d);
    // 4) Direction times magnitude
    dir.mult(force);
    return dir;
  }
}

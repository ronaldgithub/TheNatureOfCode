class Spring {

  // The spring's anchor location
  PVector anchor;

  // Rest length and spring constant
  float len;
  float k = 0.1;

  // The constructor sets the anchor point and the rest length
  Spring(float x, float y, int l) {
    anchor = new PVector(x, y);
    len = l;
  }

  // Calculate the spring force: our implementation of Hooke's law
  void connect(Bob b) {
    // A vector pointing from the anchor to the bob
    PVector force = PVector.sub(b.location, anchor);
    float d = force.mag();
    // The displacement: how far is the spring stretched beyond its rest length?
    float stretch = d - len;

    // Direction and magnitude together!
    force.normalize();
    force.mult(-1 * k * stretch);

    // Call applyForce() right here!
    b.applyForce(force);
  }

  // Draw the anchor
  void display() {
    stroke(0);
    fill(100);
    rectMode(CENTER);
    rect(anchor.x, anchor.y, 10, 10);
  }

  // Draw the spring between the bob and the anchor.
  // (The book has stroke(255): white on our white background, so I use black.)
  void displayLine(Bob b) {
    stroke(0);
    line(b.location.x, b.location.y, anchor.x, anchor.y);
  }
}

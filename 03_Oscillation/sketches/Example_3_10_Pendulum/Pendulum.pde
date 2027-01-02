class Pendulum {

  // Many, many variables to keep track of the Pendulum's properties
  PVector location;     // location of the bob
  PVector origin;       // location of the arm's origin (the pivot)
  float r;              // length of the arm
  float angle;          // pendulum arm angle
  float aVelocity;      // angular velocity
  float aAcceleration;  // angular acceleration
  float damping;        // arbitrary damping amount

  Pendulum(PVector origin_, float r_) {
    origin = origin_.get();   // a copy, not the same object
    location = new PVector();
    r = r_;
    angle = PI/4;             // start at 45 degrees
    aVelocity = 0.0;
    aAcceleration = 0.0;
    // An arbitrary damping so that the Pendulum slows over time
    damping = 0.995;
  }

  void go() {
    update();
    display();
  }

  void update() {
    float gravity = 0.4;     // arbitrary constant
    // The formula we worked out for angular acceleration
    aAcceleration = (-1 * gravity / r) * sin(angle);

    // Standard angular motion algorithm
    aVelocity += aAcceleration;
    angle += aVelocity;

    // Apply some damping
    aVelocity *= damping;
  }

  void display() {
    // Where is the bob relative to the origin?
    // Polar to Cartesian coordinates will tell us!
    // (sin for x and cos for y, because the angle is measured from straight down)
    location.set(r*sin(angle), r*cos(angle), 0);
    location.add(origin);

    stroke(0);
    // The arm
    line(origin.x, origin.y, location.x, location.y);
    fill(175);
    // The bob
    ellipse(location.x, location.y, 16, 16);
  }
}

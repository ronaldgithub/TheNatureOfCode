class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float mass;

  // New: angular motion (plain floats, not vectors)
  float angle = 0;
  float aVelocity = 0;
  float aAcceleration = 0;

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

  void update() {
    // Regular old-fashioned motion
    velocity.add(acceleration);
    location.add(velocity);

    // Newfangled angular motion.
    // Angular acceleration from the acceleration's horizontal direction and
    // size: accelerating right spins clockwise, left spins counterclockwise.
    aAcceleration = acceleration.x / 10.0;
    aVelocity += aAcceleration;
    // constrain() keeps the spinning from getting out of control
    aVelocity = constrain(aVelocity, -0.1, 0.1);
    angle += aVelocity;

    acceleration.mult(0);
  }

  void display() {
    stroke(0);
    fill(175, 200);
    rectMode(CENTER);
    // pushMatrix() and popMatrix() keep this rotation from
    // affecting the rest of the world (the other Movers)
    pushMatrix();
    translate(location.x, location.y);  // origin at the shape's location
    rotate(angle);                      // rotate by the angle
    rect(0, 0, mass*16, mass*16);
    popMatrix();
  }
}

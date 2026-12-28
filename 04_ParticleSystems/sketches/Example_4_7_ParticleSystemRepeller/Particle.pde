class Particle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float lifespan;

  // We could vary mass for more interesting results
  float mass = 1;

  Particle(PVector l) {
    // We now start with an acceleration of 0: forces will do the work
    acceleration = new PVector(0, 0);
    velocity = new PVector(random(-1, 1), random(-2, 0));
    location = l.get();
    lifespan = 255.0;
  }

  void run() {
    update();
    display();
  }

  // Newton's second law & force accumulation (Chapter 2)
  void applyForce(PVector force) {
    PVector f = force.get();   // a copy, so we don't change the original force
    f.div(mass);
    acceleration.add(f);
  }

  // Standard update
  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    acceleration.mult(0);      // there it is: clear the acceleration
    lifespan -= 2.0;
  }

  // Our Particle is a white circle (on a gray background)
  void display() {
    stroke(255, lifespan);
    fill(255, lifespan);
    ellipse(location.x, location.y, 8, 8);
  }

  // Should the Particle be deleted?
  boolean isDead() {
    if (lifespan < 0.0) {
      return true;
    } else {
      return false;
    }
  }
}

class Particle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float lifespan;   // how long the particle is "alive": 255 counting down to 0

  Particle(PVector l) {
    // For demonstration purposes: a random initial velocity
    // and a constant downward acceleration (gravity)
    acceleration = new PVector(0, 0.05);
    velocity = new PVector(random(-1, 1), random(-2, 0));
    location = l.get();   // a COPY of l, so particles do not share one location
    lifespan = 255.0;
  }

  // Sometimes it is convenient to have a "run" function
  // that calls all the other functions we need
  void run() {
    update();
    display();
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    lifespan -= 2.0;
  }

  void display() {
    // lifespan runs from 255 to 0, so we can use it as alpha:
    // the particle fades out as it dies
    stroke(0, lifespan);
    fill(0, lifespan);
    ellipse(location.x, location.y, 8, 8);
  }

  // Is the particle alive or dead?
  boolean isDead() {
    if (lifespan < 0.0) {
      return true;
    } else {
      return false;
    }
  }
}

class Particle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float lifespan;
  PImage img;   // a reference to the texture (loaded once, in setup())

  Particle(PVector l, PImage img_) {
    acceleration = new PVector(0, 0);
    // Gaussian velocities: most particles go roughly straight up,
    // a few stray further. Looks more like smoke than random() would.
    float vx = (float) generator.nextGaussian()*0.3;
    float vy = (float) generator.nextGaussian()*0.3 - 1.0;
    velocity = new PVector(vx, vy);
    location = l.get();
    lifespan = 100.0;
    img = img_;
  }

  void run() {
    update();
    render();
  }

  void applyForce(PVector f) {
    acceleration.add(f);   // no mass here (mass = 1)
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    acceleration.mult(0);
    lifespan -= 2.5;
  }

  // Draw the image instead of an ellipse
  void render() {
    imageMode(CENTER);
    // tint() is the image equivalent of fill(): here white with alpha
    tint(255, lifespan);
    image(img, location.x, location.y);
  }

  boolean isDead() {
    if (lifespan <= 0.0) {
      return true;
    } else {
      return false;
    }
  }
}

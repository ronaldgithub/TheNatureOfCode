class Attractor extends VerletParticle2D {

  float r;

  Attractor(Vec2D loc) {
    super(loc);
    r = 24;
    // The behavior's range equals the width, so it covers the whole window
    physics.addBehavior(new AttractionBehavior2D(this, width, 0.1));
  }

  void display() {
    fill(0);
    noStroke();
    ellipse(x, y, r*2, r*2);
  }
}

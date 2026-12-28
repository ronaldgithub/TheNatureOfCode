class Particle extends VerletParticle2D {

  // We've added a radius to every Particle
  float r;

  Particle(Vec2D loc) {
    super(loc);
    r = 4;
    // Every Particle gets its own AttractionBehavior2D, added to the world.
    // Range r*4 pixels; NEGATIVE strength = a repulsive force!
    // (The book writes AttractionBehavior; the 2D version ends in 2D.)
    physics.addBehavior(new AttractionBehavior2D(this, r*4, -1));
  }

  void display() {
    fill(175);
    stroke(0);
    ellipse(x, y, r*2, r*2);
  }
}

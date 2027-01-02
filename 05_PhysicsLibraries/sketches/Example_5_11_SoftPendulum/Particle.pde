// How cute is our simple Particle class?!
// It IS a VerletParticle2D (inheritance), with a display() added.
class Particle extends VerletParticle2D {

  Particle(Vec2D loc) {
    // Call super() so the VerletParticle2D is set up properly
    super(loc);
  }

  void display() {
    fill(175);
    stroke(0);
    // We've inherited x and y from VerletParticle2D!
    ellipse(x, y, 16, 16);
  }
}

// Confetti IS a Particle: it inherits all variables (location, velocity,
// acceleration, lifespan) and all functions (run, update, isDead).
class Confetti extends Particle {

  // We could add variables only for Confetti here

  Confetti(PVector l) {
    super(l);   // run the Particle constructor
  }

  // No update() here: we inherit it from Particle.

  // Override display(): Confetti draws itself differently
  void display() {
    // Quick and dirty rotation: map x (0..width) to an angle (0..2 turns)
    float theta = map(location.x, 0, width, 0, TWO_PI*2);

    rectMode(CENTER);
    fill(0, lifespan);
    stroke(0, lifespan);
    pushMatrix();
    translate(location.x, location.y);
    rotate(theta);
    rect(0, 0, 8, 8);
    popMatrix();
  }
}

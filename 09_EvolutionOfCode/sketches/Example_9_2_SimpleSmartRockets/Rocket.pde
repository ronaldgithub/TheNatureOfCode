class Rocket {
  // Physics, like the Mover from Chapter 2
  PVector location;
  PVector velocity;
  PVector acceleration;
  float r = 4;

  DNA dna;           // a Rocket has DNA (genotype)...
  float fitness;     // ...and a fitness
  int geneCounter = 0;

  Rocket(PVector l, DNA dna_) {
    location = l.copy();
    velocity = new PVector();
    acceleration = new PVector();
    dna = dna_;
  }

  // Fitness: the closer to the target at the end, the better
  void fitness() {
    float d = PVector.dist(location, target);
    fitness = pow(1/d, 2);   // squared: exponentially better when closer
  }

  void run() {
    // Apply the force for this frame from the genes, then go to the next
    applyForce(dna.genes[geneCounter]);
    geneCounter = (geneCounter + 1) % dna.genes.length;
    update();
    display();
  }

  void applyForce(PVector f) {
    acceleration.add(f);
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    acceleration.mult(0);
  }

  // A triangle pointing in the direction of motion
  void display() {
    float theta = velocity.heading() + PI/2;
    fill(175);
    stroke(0);
    pushMatrix();
    translate(location.x, location.y);
    rotate(theta);
    beginShape();
    vertex(0, -r*2);
    vertex(-r, r*2);
    vertex(r, r*2);
    endShape(CLOSE);
    popMatrix();
  }

  float getFitness() {
    return fitness;
  }

  DNA getDNA() {
    return dna;
  }
}

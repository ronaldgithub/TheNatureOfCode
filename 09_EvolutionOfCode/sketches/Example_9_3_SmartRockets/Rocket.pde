class Rocket {
  PVector location;
  PVector velocity;
  PVector acceleration;
  float r = 4;

  DNA dna;
  float fitness;
  int geneCounter = 0;

  boolean stopped = false;     // did it hit an obstacle?
  boolean hitTarget = false;   // did it reach the target?
  float recordDist = 10000;    // the closest it ever got to the target
  int finishTime = 0;          // frames it needed to reach the target

  Rocket(PVector l, DNA dna_) {
    location = l.copy();
    velocity = new PVector();
    acceleration = new PVector();
    dna = dna_;
  }

  // Fitness: close (record distance) AND fast (finish time)
  void fitness() {
    // Not in the book: avoid dividing by (almost) zero
    if (recordDist < 1) recordDist = 1;

    fitness = 1/(finishTime*recordDist);
    // Make it exponential
    fitness = pow(fitness, 2);
    // Fitness goes way down if you hit an obstacle
    if (stopped) fitness *= 0.1;
    // You are rewarded for reaching the target
    if (hitTarget) fitness *= 2;
  }

  void run() {
    // Only move while it hasn't hit anything (or reached the target)
    if (!stopped && !hitTarget) {
      applyForce(dna.genes[geneCounter]);
      geneCounter = (geneCounter + 1) % dna.genes.length;
      update();
      obstacles();
    }
    display();
  }

  // Track the record distance and the finish time
  void checkTarget() {
    float d = dist(location.x, location.y, target.location.x + target.w/2, target.location.y + target.h/2);
    // Closer than ever before? New record
    if (d < recordDist) recordDist = d;

    if (target.contains(location)) {
      hitTarget = true;
    } else if (!hitTarget) {
      // As long as it hasn't reached the target, keep counting
      finishTime++;
    }
  }

  // Did it hit an obstacle?
  void obstacles() {
    for (Obstacle obs : obstacles) {
      if (obs.contains(location)) {
        stopped = true;
      }
    }
  }

  void applyForce(PVector f) {
    acceleration.add(f);
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
    acceleration.mult(0);
  }

  void display() {
    float theta = velocity.heading() + PI/2;
    if (stopped)        fill(255, 0, 0);    // crashed: red
    else if (hitTarget) fill(0, 200, 0);    // made it: green
    else                fill(175);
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

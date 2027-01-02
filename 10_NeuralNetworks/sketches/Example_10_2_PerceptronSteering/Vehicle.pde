class Vehicle {
  // The Vehicle now has a brain
  Perceptron brain;

  // Same old variables for physics
  PVector location;
  PVector velocity;
  PVector acceleration;
  float r;
  float maxforce;
  float maxspeed;

  // A perceptron with n inputs and a learning constant
  Vehicle(int n, float x, float y) {
    brain = new Perceptron(n, 0.001);
    acceleration = new PVector(0, 0);
    velocity = new PVector(0, 0);
    location = new PVector(x, y);
    r = 3;
    maxspeed = 4;
    maxforce = 0.1;
  }

  // Same old update()
  void update() {
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    location.add(velocity);
    acceleration.mult(0);
    // (Added: stay inside the window)
    location.x = constrain(location.x, 0, width);
    location.y = constrain(location.y, 0, height);
  }

  // Same old applyForce()
  void applyForce(PVector force) {
    acceleration.add(force);
  }

  void steer(ArrayList<PVector> targets) {
    // All the steering forces are inputs
    PVector[] forces = new PVector[targets.size()];
    for (int i = 0; i < forces.length; i++) {
      forces[i] = seek(targets.get(i));
    }

    // The brain combines them into one force, which is applied
    PVector result = brain.feedforward(forces);
    applyForce(result);

    // Train the brain: the error is the vector from here to the center
    PVector desired = new PVector(width/2, height/2);
    PVector error = PVector.sub(desired, location);
    brain.train(forces, error);
  }

  // Same old seek()
  PVector seek(PVector target) {
    PVector desired = PVector.sub(target, location);
    desired.normalize();
    desired.mult(maxspeed);
    PVector steer = PVector.sub(desired, velocity);
    steer.limit(maxforce);
    return steer;
  }

  void display() {
    float theta = velocity.heading() + PI/2;
    fill(175);
    stroke(0);
    strokeWeight(1);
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
}

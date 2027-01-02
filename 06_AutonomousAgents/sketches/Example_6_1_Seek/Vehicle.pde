class Vehicle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  // Additional variable for size
  float r;
  float maxforce;   // how well it can steer
  float maxspeed;   // the fastest it can go

  Vehicle(float x, float y) {
    acceleration = new PVector(0, 0);
    velocity = new PVector(0, 0);
    location = new PVector(x, y);
    r = 6;
    // Arbitrary values for maxspeed and maxforce; try varying these!
    maxspeed = 4;
    maxforce = 0.1;
  }

  // Our standard "Euler integration" motion model
  void update() {
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    location.add(velocity);
    acceleration.mult(0);
  }

  // Newton's second law; we could divide by mass if we wanted
  void applyForce(PVector force) {
    acceleration.add(force);
  }

  // Our seek steering force algorithm
  void seek(PVector target) {
    // The desired velocity: from us to the target, at maximum speed
    PVector desired = PVector.sub(target, location);
    desired.normalize();
    desired.mult(maxspeed);
    // Reynolds's formula for steering force
    PVector steer = PVector.sub(desired, velocity);
    // Limit the magnitude of the steering force
    steer.limit(maxforce);
    applyForce(steer);
  }

  void display() {
    // The vehicle is a triangle pointing in the direction of velocity.
    // It is drawn pointing up, so we rotate it an extra 90 degrees.
    // (The book uses heading2D(), the old name of heading().)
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
}

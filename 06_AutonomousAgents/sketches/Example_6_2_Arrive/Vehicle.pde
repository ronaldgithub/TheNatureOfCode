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

  // Like seek(), but slow down when close to the target
  void arrive(PVector target) {
    PVector desired = PVector.sub(target, location);

    // The distance is the magnitude of the vector
    // pointing from location to target
    float d = desired.mag();
    desired.normalize();
    // If we are closer than 100 pixels...
    if (d < 100) {
      // ...set the magnitude according to how close we are
      float m = map(d, 0, 100, 0, maxspeed);
      desired.mult(m);
    } else {
      // Otherwise, proceed at maximum speed
      desired.mult(maxspeed);
    }

    // The usual steering = desired - velocity
    PVector steer = PVector.sub(desired, velocity);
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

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
    maxspeed = 3;
    maxforce = 0.15;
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

  // Our own steering behavior: "stay within walls".
  // Within d pixels of a wall: desire to move at maxspeed away from it,
  // keeping the other part of the velocity as it is.
  void boundaries() {
    PVector desired = null;

    if (location.x < d) {
      desired = new PVector(maxspeed, velocity.y);           // away from the left wall
    } else if (location.x > width - d) {
      desired = new PVector(-maxspeed, velocity.y);          // away from the right wall
    }

    if (location.y < d) {
      desired = new PVector(velocity.x, maxspeed);           // away from the top
    } else if (location.y > height - d) {
      desired = new PVector(velocity.x, -maxspeed);          // away from the bottom
    }

    // Only steer if we are near a wall
    if (desired != null) {
      desired.normalize();
      desired.mult(maxspeed);
      PVector steer = PVector.sub(desired, velocity);
      steer.limit(maxforce);
      applyForce(steer);
    }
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

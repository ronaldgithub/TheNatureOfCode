class Vehicle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  // Additional variable for size
  float r;
  float maxforce;   // how well it can steer
  float maxspeed;   // the fastest it can go

  // Every vehicle gets its own maxspeed and maxforce
  Vehicle(float x, float y, float ms, float mf) {
    acceleration = new PVector(0, 0);
    velocity = new PVector(0, 0);
    location = new PVector(x, y);
    r = 4;
    maxspeed = ms;
    maxforce = mf;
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

  void run() {
    update();
    borders();
    display();
  }

  // Flow field following
  void follow(FlowField flow) {
    // What is the vector at that spot in the flow field?
    PVector desired = flow.lookup(location);
    // It has length 1, so scale it to our maximum speed
    desired.mult(maxspeed);
    // Steering is desired minus velocity
    PVector steer = PVector.sub(desired, velocity);
    steer.limit(maxforce);
    applyForce(steer);
  }

  // Wraparound: leave on one side, come back on the other
  void borders() {
    if (location.x < -r) location.x = width+r;
    if (location.y < -r) location.y = height+r;
    if (location.x > width+r) location.x = -r;
    if (location.y > height+r) location.y = -r;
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

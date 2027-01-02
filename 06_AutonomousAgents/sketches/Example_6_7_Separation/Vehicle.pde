class Vehicle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float r;
  float maxforce;
  float maxspeed;

  Vehicle(float x, float y) {
    location = new PVector(x, y);
    r = 12;
    maxspeed = 3;
    maxforce = 0.2;
    acceleration = new PVector(0, 0);
    velocity = new PVector(0, 0);
  }

  void applyForce(PVector force) {
    acceleration.add(force);
  }

  // Separation: steer away from vehicles that are too close
  void separate(ArrayList<Vehicle> vehicles) {
    // How close is too close? Based on the vehicle's size
    float desiredseparation = r*2;
    PVector sum = new PVector();
    // We have to keep track of how many vehicles are too close
    int count = 0;
    for (Vehicle other : vehicles) {
      // What is the distance between me and another vehicle?
      float d = PVector.dist(location, other.location);
      // d > 0: don't separate from yourself!
      if ((d > 0) && (d < desiredseparation)) {
        // A vector pointing away from the other's location
        PVector diff = PVector.sub(location, other.location);
        diff.normalize();
        // The closer it is, the more we should flee: divide by the distance
        diff.div(d);
        sum.add(diff);
        count++;
      }
    }
    // Only if at least one vehicle is too close (and no dividing by zero!)
    if (count > 0) {
      sum.div(count);
      // The average, at maximum speed, becomes our desired velocity
      sum.normalize();
      sum.mult(maxspeed);
      // Reynolds's steering formula
      PVector steer = PVector.sub(sum, velocity);
      steer.limit(maxforce);
      applyForce(steer);
    }
  }

  void update() {
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    location.add(velocity);
    acceleration.mult(0);
  }

  // A circle this time (with diameter r)
  void display() {
    fill(175);
    stroke(0);
    pushMatrix();
    translate(location.x, location.y);
    ellipse(0, 0, r, r);
    popMatrix();
  }

  // Wraparound
  void borders() {
    if (location.x < -r) location.x = width+r;
    if (location.y < -r) location.y = height+r;
    if (location.x > width+r) location.x = -r;
    if (location.y > height+r) location.y = -r;
  }
}

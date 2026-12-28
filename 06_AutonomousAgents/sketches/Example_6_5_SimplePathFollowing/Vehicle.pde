class Vehicle {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float r;
  float maxforce;
  float maxspeed;

  Vehicle(float x, float y, float ms, float mf) {
    location = new PVector(x, y);
    acceleration = new PVector(0, 0);
    r = 4;
    maxspeed = ms;
    maxforce = mf;
    // Start moving to the right at full speed
    velocity = new PVector(maxspeed, 0);
  }

  void run() {
    update();
    display();
  }

  // Path following, for a path of one line segment
  void follow(Path p) {
    // Step 1: Predict the vehicle's future location (25 pixels ahead)
    PVector predict = velocity.get();
    predict.normalize();
    predict.mult(25);
    PVector predictLoc = PVector.add(location, predict);

    // Step 2: Find the normal point along the path
    PVector a = p.start;
    PVector b = p.end;
    PVector normalPoint = getNormalPoint(predictLoc, a, b);

    // Step 3: Move a little further along the path and set a target
    PVector dir = PVector.sub(b, a);
    dir.normalize();
    dir.mult(10);
    PVector target = PVector.add(normalPoint, dir);

    // Step 4: If we are off the path, seek that target to get back on it
    float distance = PVector.dist(normalPoint, predictLoc);
    if (distance > p.radius) {
      seek(target);
    }

    // Draw what the vehicle is "thinking" (not in the book)
    if (debug) {
      stroke(0);
      fill(0);
      line(location.x, location.y, predictLoc.x, predictLoc.y);
      ellipse(predictLoc.x, predictLoc.y, 4, 4);
      line(predictLoc.x, predictLoc.y, normalPoint.x, normalPoint.y);
      ellipse(normalPoint.x, normalPoint.y, 4, 4);
      // The target turns red when the vehicle is steering
      if (distance > p.radius) fill(255, 0, 0);
      noStroke();
      ellipse(target.x, target.y, 8, 8);
    }
  }

  // Find the point on the line through a and b that is closest to p
  // (the "normal point"), using the dot product
  PVector getNormalPoint(PVector p, PVector a, PVector b) {
    // PVector that points from a to p
    PVector ap = PVector.sub(p, a);
    // PVector that points from a to b
    PVector ab = PVector.sub(b, a);
    // Using the dot product for scalar projection
    ab.normalize();
    ab.mult(ap.dot(ab));
    // Finding the normal point along the line segment
    PVector normalPoint = PVector.add(a, ab);
    return normalPoint;
  }

  void applyForce(PVector force) {
    acceleration.add(force);
  }

  // Seek, from Example 6.1
  void seek(PVector target) {
    PVector desired = PVector.sub(target, location);
    if (desired.mag() == 0) return;   // already there
    desired.normalize();
    desired.mult(maxspeed);
    PVector steer = PVector.sub(desired, velocity);
    steer.limit(maxforce);
    applyForce(steer);
  }

  void update() {
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    location.add(velocity);
    acceleration.mult(0);
  }

  // When we leave on the right, come back on the left
  // at the same height relative to the path
  void borders(Path p) {
    if (location.x > p.getEnd().x + r) {
      location.x = p.getStart().x - r;
      location.y = p.getStart().y + (location.y - p.getEnd().y);
    }
  }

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
}

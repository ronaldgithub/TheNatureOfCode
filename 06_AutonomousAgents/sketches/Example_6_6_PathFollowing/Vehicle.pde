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

  // Path following, for a path of many line segments
  void follow(Path p) {
    // Predict the location 25 pixels ahead
    PVector predict = velocity.get();
    predict.normalize();
    predict.mult(25);
    PVector predictLoc = PVector.add(location, predict);

    PVector normal = null;
    PVector target = null;
    // Start with a very high record that can easily be beaten
    float worldRecord = 1000000;

    // Find the normal for each line segment
    for (int i = 0; i < p.points.size()-1; i++) {
      PVector a = p.points.get(i);
      PVector b = p.points.get(i+1);
      PVector normalPoint = getNormalPoint(predictLoc, a, b);

      // Is the normal point really on this segment? (Our path goes from
      // left to right, so it's enough to check x.) If not, pretend the
      // segment's end point is the normal.
      if (normalPoint.x < a.x || normalPoint.x > b.x) {
        normalPoint = b.get();
      }

      float distance = PVector.dist(predictLoc, normalPoint);
      // If we beat the record, then this should be our target!
      if (distance < worldRecord) {
        worldRecord = distance;
        normal = normalPoint;
        // Look a little ahead along this segment (as in Example 6.5)
        PVector dir = PVector.sub(b, a);
        dir.normalize();
        dir.mult(10);
        target = PVector.add(normalPoint, dir);
      }
    }

    // Only steer if we are off the path
    if (worldRecord > p.radius) {
      seek(target);
    }

    // Draw what the vehicle is "thinking" (not in the book)
    if (debug) {
      stroke(0);
      fill(0);
      line(location.x, location.y, predictLoc.x, predictLoc.y);
      ellipse(predictLoc.x, predictLoc.y, 4, 4);
      line(predictLoc.x, predictLoc.y, normal.x, normal.y);
      ellipse(normal.x, normal.y, 4, 4);
      if (worldRecord > p.radius) fill(255, 0, 0);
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

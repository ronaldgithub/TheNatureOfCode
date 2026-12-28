// A "boid" (Reynolds's word for a bird-like object) is our Vehicle again
class Boid {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float r;
  float maxforce;   // maximum steering force
  float maxspeed;   // maximum speed

  Boid(float x, float y) {
    acceleration = new PVector(0, 0);
    // Start in a random direction
    velocity = new PVector(random(-1, 1), random(-1, 1));
    location = new PVector(x, y);
    r = 3.0;
    maxspeed = 3;
    maxforce = 0.05;
  }

  void run(ArrayList<Boid> boids) {
    flock(boids);
    update();
    borders();
    render();
  }

  void applyForce(PVector force) {
    acceleration.add(force);
  }

  // The three flocking rules, each weighted
  void flock(ArrayList<Boid> boids) {
    PVector sep = separate(boids);   // separation
    PVector ali = align(boids);      // alignment
    PVector coh = cohesion(boids);   // cohesion
    // Arbitrary weights for these forces (try different ones!)
    sep.mult(1.5);
    ali.mult(1.0);
    coh.mult(1.0);
    // Applying all the forces
    applyForce(sep);
    applyForce(ali);
    applyForce(coh);
  }

  void update() {
    velocity.add(acceleration);
    velocity.limit(maxspeed);
    location.add(velocity);
    acceleration.mult(0);
  }

  // Seek (returns the force), used by cohesion
  PVector seek(PVector target) {
    PVector desired = PVector.sub(target, location);
    desired.normalize();
    desired.mult(maxspeed);
    PVector steer = PVector.sub(desired, velocity);
    steer.limit(maxforce);
    return steer;
  }

  // 1. Separation: steer to avoid colliding with your neighbors
  PVector separate(ArrayList<Boid> boids) {
    float desiredseparation = 25.0;
    PVector sum = new PVector(0, 0);
    int count = 0;
    for (Boid other : boids) {
      float d = PVector.dist(location, other.location);
      if ((d > 0) && (d < desiredseparation)) {
        PVector diff = PVector.sub(location, other.location);
        diff.normalize();
        diff.div(d);   // weight by distance
        sum.add(diff);
        count++;
      }
    }
    if (count > 0) {
      sum.div(count);
      sum.normalize();
      sum.mult(maxspeed);
      PVector steer = PVector.sub(sum, velocity);
      steer.limit(maxforce);
      return steer;
    }
    return new PVector(0, 0);
  }

  // 2. Alignment: steer in the same direction as your neighbors.
  // Desired velocity = the average velocity of the boids nearby.
  PVector align(ArrayList<Boid> boids) {
    // Only neighbors within this distance count (could vary per boid)
    float neighbordist = 50;
    PVector sum = new PVector(0, 0);
    int count = 0;
    for (Boid other : boids) {
      float d = PVector.dist(location, other.location);
      if ((d > 0) && (d < neighbordist)) {
        sum.add(other.velocity);
        count++;
      }
    }
    if (count > 0) {
      sum.div(count);
      sum.normalize();
      sum.mult(maxspeed);
      PVector steer = PVector.sub(sum, velocity);
      steer.limit(maxforce);
      return steer;
    }
    // If we don't find any close boids, the steering force is zero
    return new PVector(0, 0);
  }

  // 3. Cohesion: steer towards the center of your neighbors.
  // Seek the average location of the boids nearby.
  PVector cohesion(ArrayList<Boid> boids) {
    float neighbordist = 50;
    PVector sum = new PVector(0, 0);
    int count = 0;
    for (Boid other : boids) {
      float d = PVector.dist(location, other.location);
      if ((d > 0) && (d < neighbordist)) {
        // Adding up all the others' locations
        sum.add(other.location);
        count++;
      }
    }
    if (count > 0) {
      sum.div(count);
      return seek(sum);
    }
    return new PVector(0, 0);
  }

  // A triangle pointing in the direction of velocity
  void render() {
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

  // Wraparound
  void borders() {
    if (location.x < -r) location.x = width+r;
    if (location.y < -r) location.y = height+r;
    if (location.x > width+r) location.x = -r;
    if (location.y > height+r) location.y = -r;
  }
}

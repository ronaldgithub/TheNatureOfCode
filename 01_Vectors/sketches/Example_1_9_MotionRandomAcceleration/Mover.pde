class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float topspeed;

  // The book doesn't show the constructor for this example; it's the one
  // from Example 1.8, except that acceleration is now set in update().
  Mover() {
    location = new PVector(width/2, height/2);
    velocity = new PVector(0, 0);
    topspeed = 10;
  }

  void update() {
    // A new acceleration every frame: random2D() gives a PVector of
    // length 1 pointing in a random direction
    acceleration = PVector.random2D();

    // Because it has length 1, we can scale it. The book's two options
    // (uncomment one at a time and compare):
    // acceleration.mult(0.5);          // (a) scale to a constant value
    // acceleration.mult(random(2));    // (b) scale to a random value

    velocity.add(acceleration);
    velocity.limit(topspeed);
    location.add(velocity);
  }

  void display() {
    stroke(0);
    fill(175);
    ellipse(location.x, location.y, 16, 16);
  }

  void checkEdges() {
    if (location.x > width) {
      location.x = 0;
    } else if (location.x < 0) {
      location.x = width;
    }

    if (location.y > height) {
      location.y = 0;
    } else if (location.y < 0) {
      location.y = height;
    }
  }
}

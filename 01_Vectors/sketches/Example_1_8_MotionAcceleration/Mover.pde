class Mover {

  PVector location;
  PVector velocity;
  // Acceleration is the key!
  PVector acceleration;
  // The variable topspeed will limit the magnitude of velocity
  float topspeed;

  Mover() {
    location = new PVector(width/2, height/2);   // start in the middle...
    velocity = new PVector(0, 0);                // ...at rest
    acceleration = new PVector(-0.001, 0.01);    // small: it adds up every frame
    topspeed = 10;
  }

  void update() {
    // Velocity changes by acceleration and is limited by topspeed
    velocity.add(acceleration);
    velocity.limit(topspeed);
    // Location changes by velocity
    location.add(velocity);
  }

  // display() is the same as in Example 1.7
  void display() {
    stroke(0);
    fill(175);
    ellipse(location.x, location.y, 16, 16);
  }

  // checkEdges() is the same as in Example 1.7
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

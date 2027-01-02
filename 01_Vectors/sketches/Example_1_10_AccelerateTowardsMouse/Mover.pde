class Mover {

  PVector location;
  PVector velocity;
  PVector acceleration;
  float topspeed;

  // The book only shows update() for this example. This constructor follows
  // Example 1.8 (start at rest in the middle); topspeed 5 is my own choice.
  Mover() {
    location = new PVector(width/2, height/2);
    velocity = new PVector(0, 0);
    topspeed = 5;
  }

  void update() {
    PVector mouse = new PVector(mouseX, mouseY);

    // Step 1: Compute direction. The static PVector.sub() makes a NEW vector
    // pointing from location to mouse (location itself is not changed).
    PVector dir = PVector.sub(mouse, location);

    // Step 2: Normalize (length 1, only the direction is left)
    dir.normalize();

    // Step 3: Scale (choose the strength of the acceleration)
    dir.mult(0.5);

    // Step 4: Accelerate
    acceleration = dir;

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

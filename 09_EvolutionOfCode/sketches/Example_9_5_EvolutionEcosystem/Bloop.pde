class Bloop {
  PVector location;
  DNA dna;
  float health;     // when it drops below 0, the bloop dies
  float xoff, yoff; // Perlin noise offsets

  // The phenotype: set by the single gene
  float r;
  float maxspeed;

  Bloop(PVector l, DNA dna_) {
    location = l.copy();
    health = 200;
    xoff = random(1000);
    yoff = random(1000);
    dna = dna_;
    // Gene 0 -> fast and tiny, gene 1 -> slow and big
    maxspeed = map(dna.genes[0], 0, 1, 15, 0);
    r        = map(dna.genes[0], 0, 1, 0, 50);
  }

  void run() {
    update();
    borders();
    display();
  }

  // Eat any food that is close enough
  void eat(Food f) {
    ArrayList<PVector> food = f.getFood();
    for (int i = food.size()-1; i >= 0; i--) {
      PVector foodLocation = food.get(i);
      float d = PVector.dist(location, foodLocation);
      if (d < r/2) {
        health += 100;
        food.remove(i);   // gone for the other bloops
      }
    }
  }

  // Asexual reproduction: a tiny chance each frame to make a clone
  Bloop reproduce() {
    if (random(1) < 0.0005) {
      DNA childDNA = dna.copy();
      childDNA.mutate(0.01);
      return new Bloop(location, childDNA);
    } else {
      return null;
    }
  }

  void update() {
    // Velocity from Perlin noise (Introduction, I.6)
    float vx = map(noise(xoff), 0, 1, -maxspeed, maxspeed);
    float vy = map(noise(yoff), 0, 1, -maxspeed, maxspeed);
    PVector velocity = new PVector(vx, vy);
    xoff += 0.01;
    yoff += 0.01;
    location.add(velocity);

    // Death is always looming
    health -= 0.2;
  }

  // Wrap around the edges
  void borders() {
    if (location.x < -r) location.x = width+r;
    if (location.y < -r) location.y = height+r;
    if (location.x > width+r) location.x = -r;
    if (location.y > height+r) location.y = -r;
  }

  // Fades out as its health drops
  void display() {
    ellipseMode(CENTER);
    stroke(0, health);
    fill(0, health);
    ellipse(location.x, location.y, r, r);
  }

  boolean dead() {
    if (health < 0.0) {
      return true;
    } else {
      return false;
    }
  }
}

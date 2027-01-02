// Food is a list of locations
class Food {
  ArrayList<PVector> food;

  Food(int num) {
    food = new ArrayList<PVector>();
    for (int i = 0; i < num; i++) {
      food.add(new PVector(random(width), random(height)));
    }
  }

  // Add food at a location (where a bloop died)
  void add(PVector l) {
    food.add(l.copy());
  }

  void run() {
    // Draw the food
    for (PVector f : food) {
      rectMode(CENTER);
      stroke(0);
      fill(175);
      rect(f.x, f.y, 8, 8);
    }
    // Now and then, new food appears somewhere
    if (random(1) < 0.001) {
      food.add(new PVector(random(width), random(height)));
    }
  }

  ArrayList<PVector> getFood() {
    return food;
  }
}

// The World keeps track of the bloops and the food
class World {
  ArrayList<Bloop> bloops;
  Food food;

  World(int num) {
    food = new Food(num);
    bloops = new ArrayList<Bloop>();
    // The first population: random locations and random DNA
    for (int i = 0; i < num; i++) {
      PVector location = new PVector(random(width), random(height));
      DNA dna = new DNA();
      bloops.add(new Bloop(location, dna));
    }
  }

  // Make a new bloop with random DNA
  void born(float x, float y) {
    PVector location = new PVector(x, y);
    DNA dna = new DNA();
    bloops.add(new Bloop(location, dna));
  }

  void run() {
    food.run();

    // Backward, because bloops are removed and added in the loop
    for (int i = bloops.size()-1; i >= 0; i--) {
      // The bloops live their life
      Bloop b = bloops.get(i);
      b.run();
      b.eat(food);

      // A dead bloop is removed, and becomes food
      if (b.dead()) {
        bloops.remove(i);
        food.add(b.location);
      }

      // Every bloop has a chance to reproduce
      Bloop child = b.reproduce();
      if (child != null) bloops.add(child);
    }
  }
}

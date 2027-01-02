class Population {
  float mutationRate;
  Rocket[] population;
  ArrayList<Rocket> matingPool;
  int generations;

  Population(float m, int num) {
    mutationRate = m;
    population = new Rocket[num];
    matingPool = new ArrayList<Rocket>();
    generations = 0;
    // Every rocket starts at the bottom middle with random DNA
    for (int i = 0; i < population.length; i++) {
      PVector start = new PVector(width/2, height-20);
      population[i] = new Rocket(start, new DNA());
    }
  }

  // Run the physics for every rocket
  void live() {
    for (int i = 0; i < population.length; i++) {
      // Check the distance to the target (record distance, finish time)
      population[i].checkTarget();
      population[i].run();
    }
  }

  void fitness() {
    for (int i = 0; i < population.length; i++) {
      population[i].fitness();
    }
  }

  // Build the mating pool
  void selection() {
    matingPool.clear();

    // Fitness values like these are tiny, so first scale them so the
    // best rocket gets 1.0 (and is added to the pool 100 times)
    float maxFitness = 0;
    for (int i = 0; i < population.length; i++) {
      maxFitness = max(maxFitness, population[i].getFitness());
    }

    for (int i = 0; i < population.length; i++) {
      float fitnessNormal = population[i].getFitness() / maxFitness;
      int n = int(fitnessNormal * 100);
      for (int j = 0; j < n; j++) {
        matingPool.add(population[i]);
      }
    }
  }

  // Make a new generation of rockets
  void reproduction() {
    for (int i = 0; i < population.length; i++) {
      int a = int(random(matingPool.size()));
      int b = int(random(matingPool.size()));
      DNA momgenes = matingPool.get(a).getDNA();
      DNA dadgenes = matingPool.get(b).getDNA();
      DNA child = momgenes.crossover(dadgenes);
      child.mutate(mutationRate);
      PVector start = new PVector(width/2, height-20);
      population[i] = new Rocket(start, child);
    }
    generations++;
  }

  int getGenerations() {
    return generations;
  }
}

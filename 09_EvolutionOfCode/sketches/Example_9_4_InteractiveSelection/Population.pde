class Population {
  float mutationRate;
  Face[] population;
  ArrayList<Face> matingPool;
  int generations;

  Population(float m, int num) {
    mutationRate = m;
    population = new Face[num];
    matingPool = new ArrayList<Face>();
    generations = 0;
    for (int i = 0; i < population.length; i++) {
      population[i] = new Face(new DNA(), 50 + i*75, 60);
    }
  }

  void display() {
    for (int i = 0; i < population.length; i++) {
      population[i].display();
    }
  }

  void rollover(int mx, int my) {
    for (int i = 0; i < population.length; i++) {
      population[i].rollover(mx, my);
    }
  }

  // Build the mating pool from the fitness the user gave
  void selection() {
    matingPool.clear();

    float maxFitness = 0;
    for (int i = 0; i < population.length; i++) {
      maxFitness = max(maxFitness, population[i].getFitness());
    }

    for (int i = 0; i < population.length; i++) {
      // Scale so the favorite face gets 1.0 (100 entries)
      float fitnessNormal = population[i].getFitness() / maxFitness;
      int n = int(fitnessNormal * 100);
      for (int j = 0; j < n; j++) {
        matingPool.add(population[i]);
      }
    }
  }

  void reproduction() {
    for (int i = 0; i < population.length; i++) {
      int a = int(random(matingPool.size()));
      int b = int(random(matingPool.size()));
      DNA momgenes = matingPool.get(a).getDNA();
      DNA dadgenes = matingPool.get(b).getDNA();
      DNA child = momgenes.crossover(dadgenes);
      child.mutate(mutationRate);
      population[i] = new Face(child, 50 + i*75, 60);
    }
    generations++;
  }

  int getGenerations() {
    return generations;
  }
}

class DNA {
  float[] genes;
  int len = 20;   // 20 numbers to draw the face (17 are used)

  // Random DNA: every gene is a float from 0 to 1
  DNA() {
    genes = new float[len];
    for (int i = 0; i < genes.length; i++) {
      genes[i] = random(0, 1);
    }
  }

  DNA(float[] newgenes) {
    genes = newgenes;
  }

  // Crossover: random midpoint
  DNA crossover(DNA partner) {
    float[] child = new float[genes.length];
    int midpoint = int(random(genes.length));
    for (int i = 0; i < genes.length; i++) {
      if (i > midpoint) child[i] = genes[i];
      else              child[i] = partner.genes[i];
    }
    return new DNA(child);
  }

  // Mutation: a gene gets a new random value
  void mutate(float m) {
    for (int i = 0; i < genes.length; i++) {
      if (random(1) < m) {
        genes[i] = random(0, 1);
      }
    }
  }
}

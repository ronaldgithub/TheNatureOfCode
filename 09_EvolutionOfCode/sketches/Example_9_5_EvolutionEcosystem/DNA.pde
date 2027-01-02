class DNA {
  float[] genes;

  // Random DNA. An array with only one gene, so it's easy to add more later
  DNA() {
    genes = new float[1];
    for (int i = 0; i < genes.length; i++) {
      genes[i] = random(0, 1);
    }
  }

  DNA(float[] newgenes) {
    genes = newgenes;
  }

  // copy() replaces crossover(): one parent, one child
  DNA copy() {
    float[] newgenes = new float[genes.length];
    arrayCopy(genes, newgenes);
    return new DNA(newgenes);
  }

  void mutate(float m) {
    for (int i = 0; i < genes.length; i++) {
      if (random(1) < m) {
        genes[i] = random(0, 1);
      }
    }
  }
}
